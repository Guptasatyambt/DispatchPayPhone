import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/import_view.dart';
import '../../../core/api/generated/models/import_view_status.dart';
import '../../../core/api/generated/models/row_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../data/import_repository.dart';
import '../data/import_types.dart';
import 'import_texts.dart';
import 'new_import_screen.dart';

/// How often an import the backend is still working on is checked again.
const importPollInterval = Duration(seconds: 2);

/// One import: its status while the backend checks or saves it, a preview of
/// its rows with their errors, and the actions that fit its status (import
/// the rows, download the error report, start again).
class ImportDetailScreen extends ConsumerStatefulWidget {
  const ImportDetailScreen({super.key, required this.importId, this.type, this.restart, this.committed});

  final String importId;

  /// Known when opened from this phone; otherwise read from the import.
  final ImportType? type;

  /// The screen that starts a new import of this kind; the general import
  /// screen when null.
  final Widget Function()? restart;

  /// Shown under the outcome once the rows are saved.
  final Widget Function(ImportView view)? committed;

  @override
  ConsumerState<ImportDetailScreen> createState() => _ImportDetailScreenState();
}

class _ImportDetailScreenState extends ConsumerState<ImportDetailScreen> {
  ImportView? _view;
  final List<RowView> _rows = [];
  int _page = 0;
  bool _errorsOnly = false;
  Object? _loadError;
  bool _loadingMore = false;
  bool _busy = false;
  Timer? _poll;
  final _commitKey = CommandKey();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  /// Reloads the import with the first page of rows, and keeps checking while
  /// the backend is still working on it.
  Future<void> _load() async {
    _poll?.cancel();
    try {
      final view = await ref.read(importRepositoryProvider).get(widget.importId, errorsOnly: _errorsOnly);
      if (!mounted) return;
      setState(() {
        _loadError = null;
        _show(view, replaceRows: true);
      });
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _loadError = error);
    }
  }

  void _show(ImportView view, {required bool replaceRows}) {
    _view = view;
    if (replaceRows) {
      _rows
        ..clear()
        ..addAll(view.rows?.items ?? const []);
      _page = 0;
    }
    if (view.status?.inProgress ?? false) _poll = Timer(importPollInterval, _load);
  }

  Future<void> _loadMore() async {
    setState(() => _loadingMore = true);
    try {
      final view = await ref
          .read(importRepositoryProvider)
          .get(widget.importId, errorsOnly: _errorsOnly, page: _page + 1);
      if (!mounted) return;
      setState(() {
        _page++;
        _rows.addAll(view.rows?.items ?? const []);
      });
    } on Object catch (error) {
      if (mounted) showFailureSnackBar(context, error);
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  void _setErrorsOnly(bool value) {
    setState(() => _errorsOnly = value);
    _load();
  }

  Future<void> _commit(ImportView view) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.importCommitTitle),
        content: Text(l10n.importCommitConfirm(view.totalRows ?? 0, _typeOf(view)?.label(l10n) ?? '')),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.importCommit)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(importRepositoryProvider).commit(widget.importId, _commitKey);
      _commitKey.reset();
      await _load();
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _commitKey.reset();
      if (mounted) showFailureSnackBar(context, error);
      await _load(); // the import may have moved on (e.g. already committing)
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _downloadErrors() async {
    setState(() => _busy = true);
    try {
      final report = await ref.read(importRepositoryProvider).errorReport(widget.importId);
      final opened = await ref.read(linkOpenerProvider)(Uri.parse(report.url!));
      if (!opened && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.importCannotOpenLink)));
      }
    } on Object catch (error) {
      if (mounted) showFailureSnackBar(context, error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _startAgain() => Navigator.of(
    context,
  ).pushReplacement(MaterialPageRoute<void>(builder: (_) => widget.restart?.call() ?? const NewImportScreen()));

  ImportType? _typeOf(ImportView view) => widget.type ?? ImportType.fromWire(view.type?.json);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final view = _view;
    return Scaffold(
      appBar: AppBar(
        title: Text(view?.fileName ?? l10n.importTitle),
        actions: [IconButton(icon: const Icon(Icons.refresh), tooltip: l10n.importRefresh, onPressed: _load)],
      ),
      body: view == null
          ? (_loadError == null ? const LoadingView() : ErrorView(error: _loadError!, onRetry: _load))
          : RefreshIndicator(onRefresh: _load, child: _body(view)),
    );
  }

  Widget _body(ImportView view) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final status = view.status ?? ImportViewStatus.$unknown;
    final type = _typeOf(view);
    final total = view.totalRows ?? 0;
    final errors = view.errorRows ?? 0;
    final totalPages = view.rows?.totalPages ?? 0;
    final errorStyle = TextStyle(color: theme.colorScheme.error);
    final counted = status != ImportViewStatus.awaitingUpload && !status.inProgress;
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: toneAccent(status.tone),
          icon: type?.icon ?? Icons.upload_file,
          title: type?.label(l10n) ?? '',
          meta: view.fileName,
          status: StatusChip(label: status.label(l10n), tone: status.tone),
          footer: status.inProgress
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const LinearProgressIndicator(),
                    const SizedBox(height: 8),
                    Text(status == ImportViewStatus.validating ? l10n.importChecking : l10n.importSaving),
                  ],
                )
              : null,
        ),
        if (_loadError != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(l10n.importCheckFailed, style: errorStyle),
          ),
        if (counted) ...[
          const SizedBox(height: 12),
          TwoColumnGrid(
            children: [
              CountCard(accent: BrandAccent.blue, icon: Icons.table_rows, title: l10n.importTotalRows, count: total),
              CountCard(
                accent: errors > 0 ? BrandAccent.red : BrandAccent.green,
                icon: errors > 0 ? Icons.error : Icons.check_circle,
                title: l10n.importErrorRows,
                count: errors,
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        SurfacePanel(padding: const EdgeInsets.all(14), child: _outcome(view, status)),
        if (_rows.isNotEmpty || _errorsOnly)
          DetailSection(
            title: l10n.importRows,
            trailing: errors > 0
                ? AccentFilterPill(
                    label: l10n.importOnlyErrors,
                    accent: BrandAccent.red,
                    icon: Icons.error_outline,
                    selected: _errorsOnly,
                    onTap: () => _setErrorsOnly(!_errorsOnly),
                  )
                : null,
            children: [
              for (final row in _rows) _RowTile(row: row, columns: view.columns ?? const []),
              if (_page + 1 < totalPages)
                Center(
                  child: TextButton(onPressed: _loadingMore ? null : _loadMore, child: Text(l10n.importLoadMore)),
                ),
            ],
          ),
      ],
    );
  }

  /// What happened and what the user can do next.
  Widget _outcome(ImportView view, ImportViewStatus status) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final total = view.totalRows ?? 0;
    final failure = view.failure;
    final failureText = failure == null ? null : importFailureText(l10n, failure.code, failure.message);
    final downloadErrors = (view.errorRows ?? 0) > 0
        ? OutlinedButton.icon(
            onPressed: _busy ? null : _downloadErrors,
            icon: const Icon(Icons.download),
            label: Text(l10n.importDownloadErrors),
          )
        : null;
    final startAgain = TextButton.icon(
      onPressed: _busy ? null : _startAgain,
      icon: const Icon(Icons.restart_alt),
      label: Text(l10n.importStartAgain),
    );
    final children = switch (status) {
      ImportViewStatus.awaitingUpload => [Text(l10n.importNotUploaded), startAgain],
      ImportViewStatus.validated => [
        Text(l10n.importReady(total)),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _busy || view.commitAvailable != true ? null : () => _commit(view),
          icon: const Icon(Icons.check),
          label: Text(l10n.importCommitRows(total)),
        ),
      ],
      ImportViewStatus.invalid || ImportViewStatus.failed => [
        if (failureText != null) Text(failureText, style: TextStyle(color: theme.colorScheme.error)),
        const SizedBox(height: 4),
        Text(l10n.importFixAndRetry),
        const SizedBox(height: 8),
        ?downloadErrors,
        startAgain,
      ],
      ImportViewStatus.committed => [
        Row(
          children: [
            Icon(Icons.check_circle, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Expanded(child: Text(l10n.importDone(total))),
          ],
        ),
        if (widget.committed case final committed?) committed(view),
      ],
      _ => const <Widget>[],
    };
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
  }
}

class _RowTile extends StatelessWidget {
  const _RowTile({required this.row, required this.columns});

  final RowView row;
  final List<String> columns;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final values = row.values ?? const {};
    final keys = columns.isEmpty ? values.keys : columns;
    final summary = keys.map((c) => values[c] ?? '').where((v) => v.isNotEmpty).take(4).join(' · ');
    final errors = row.errors ?? const [];
    return ListTile(
      leading: Icon(
        errors.isEmpty ? Icons.check_circle_outline : Icons.error_outline,
        color: errors.isEmpty ? theme.colorScheme.primary : theme.colorScheme.error,
      ),
      title: Text(l10n.importRowNumber(row.rowNumber ?? 0)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(summary, maxLines: 2, overflow: TextOverflow.ellipsis),
          for (final error in errors) Text(rowErrorText(l10n, error), style: TextStyle(color: theme.colorScheme.error)),
        ],
      ),
    );
  }
}
