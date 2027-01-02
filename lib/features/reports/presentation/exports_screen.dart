import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/export_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../imports/data/import_repository.dart' show linkOpenerProvider;
import '../../master_data/presentation/common.dart';
import '../../orders/presentation/product_lines.dart' show DateField;
import '../data/reports_repository.dart';
import 'report_texts.dart';

/// Queues a CSV export of [report] as of [asOf] and remembers it on this phone.
Future<ExportView> startExport(WidgetRef ref, ReportKind report, LocalDate? asOf, CommandKey key) async {
  final created = await ref.read(reportsRepositoryProvider).createExport(report, asOf, key);
  key.reset();
  await ref.read(exportHistoryProvider.notifier).add(created, report);
  return created;
}

/// CSV exports of the reports: pick a report and a date to start one, and
/// reopen the exports started on this phone. Opened from the menu when
/// [embedded], or from a report with that report and date chosen.
class ExportsScreen extends ConsumerStatefulWidget {
  const ExportsScreen({super.key, this.embedded = false, this.report = ReportKind.summary, this.asOf});

  final bool embedded;
  final ReportKind report;
  final LocalDate? asOf;

  @override
  ConsumerState<ExportsScreen> createState() => _ExportsScreenState();
}

class _ExportsScreenState extends ConsumerState<ExportsScreen> {
  late ReportKind _report = widget.report;
  late LocalDate? _asOf = widget.asOf;
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  Future<void> _pickDate() async {
    final today = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
    final current = _asOf ?? today;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(today.year, today.month, today.day),
    );
    if (picked == null || !mounted) return;
    final date = LocalDate.fromDateTime(picked);
    setState(() => _asOf = date == today ? null : date);
  }

  Future<void> _create() async {
    final l10n = context.l10n;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final created = await startExport(ref, _report, _asOf, _key);
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.exportsStarted)));
      await pushPage<void>(context, ExportDetailScreen(exportId: created.id!));
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (mounted) {
        setState(() {
          _busy = false;
          _error = errorText(l10n, error);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final history = ref.watch(exportHistoryProvider);
    final body = ListView(
      padding: designListPadding,
      children: [
        ListPageHeader(
          title: widget.embedded ? l10n.featureExports : null,
          showPeriod: false,
          summary: [
            CountCard(
              accent: BrandAccent.green,
              icon: Icons.file_download_outlined,
              title: l10n.exportsCardOnPhone,
              count: history.length,
            ),
          ],
        ),
        const SizedBox(height: 12),
        _Caption(l10n.exportsHelp),
        const SizedBox(height: 16),
        FormSection(
          title: l10n.exportsNewTitle,
          children: [
            DropdownButtonFormField<ReportKind>(
              initialValue: _report,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.exportsReport),
              items: [for (final r in ReportKind.values) DropdownMenuItem(value: r, child: Text(reportLabel(l10n, r)))],
              onChanged: _busy ? null : (r) => setState(() => _report = r ?? _report),
            ),
            if (_report == ReportKind.nearExpiry) _Caption(l10n.exportsNearExpiryHelp),
            DateField(
              label: l10n.reportsAsOfLabel,
              value: _asOf == null ? l10n.reportsToday : _asOf!.format(locale),
              onTap: _busy ? null : _pickDate,
              onClear: _asOf == null || _busy ? null : () => setState(() => _asOf = null),
            ),
            if (_error != null) FormErrorBanner(_error!, top: 0),
            BusyButton(busy: _busy, onPressed: _create, label: l10n.exportsCreate),
          ],
        ),
        const SizedBox(height: 20),
        DashboardSectionTitle(l10n.exportsRecent),
        const SizedBox(height: 8),
        if (history.isEmpty) _Caption(l10n.exportsEmpty),
        for (final record in history)
          _ExportTile(
            record: record,
            onTap: () async {
              await pushPage<void>(context, ExportDetailScreen(exportId: record.id));
              ref.invalidate(exportProvider(record.id));
            },
          ),
      ],
    );
    return DesignScaffold(title: widget.embedded ? null : l10n.featureExports, body: body);
  }
}

/// A muted note line.
class _Caption extends StatelessWidget {
  const _Caption(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
    child: Text(
      text,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
    ),
  );
}

class _ExportTile extends ConsumerWidget {
  const _ExportTile({required this.record, required this.onTap});

  final ExportRecord record;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = ref.watch(exportProvider(record.id)).value?.status?.json;
    final (label, tone) = exportState(l10n, status);
    return DashboardRow(
      icon: Icons.description_outlined,
      accent: status == null ? BrandAccent.navy : toneAccent(tone),
      title: reportLabel(l10n, record.report),
      subtitle: record.asOf == null ? l10n.reportsAsOfToday : l10n.reportsAsOf(record.asOf!.format(locale)),
      badge: status == null ? null : StatusChip(label: label, tone: tone),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

/// How long to wait before checking an export that is still being made:
/// 2 s, then twice as long each time, at most 30 s.
Duration exportPollDelay(int attempt) => Duration(seconds: (2 << attempt.clamp(0, 4)).clamp(2, 30));

/// One export: its status, checked again while it is being made, and the
/// download once ready. A failed or expired one can be exported again.
class ExportDetailScreen extends ConsumerStatefulWidget {
  const ExportDetailScreen({super.key, required this.exportId});

  final String exportId;

  @override
  ConsumerState<ExportDetailScreen> createState() => _ExportDetailScreenState();
}

class _ExportDetailScreenState extends ConsumerState<ExportDetailScreen> {
  ExportView? _view;
  Object? _loadError;
  Timer? _poll;
  int _attempt = 0;
  bool _busy = false;
  final _againKey = CommandKey();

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

  Future<void> _load() async {
    _poll?.cancel();
    try {
      final view = await ref.read(reportsRepositoryProvider).export(widget.exportId);
      if (!mounted) return;
      setState(() {
        _view = view;
        _loadError = null;
      });
      if (ExportStatus.isWorking(view.status?.json)) {
        _poll = Timer(exportPollDelay(_attempt++), _load);
      }
    } on Object catch (error) {
      if (mounted) setState(() => _loadError = error);
    }
  }

  /// Opens the file through a fresh link: a link lasts only 5 minutes.
  Future<void> _download() async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      final view = await ref.read(reportsRepositoryProvider).export(widget.exportId);
      if (!mounted) return;
      setState(() => _view = view);
      final url = view.downloadUrl;
      final opened = url != null && await ref.read(linkOpenerProvider)(Uri.parse(url));
      if (!opened && mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.exportOpenFailed)));
      }
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(failureMessage(l10n, AppFailure.from(error)))));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportAgain(ExportView view) async {
    final l10n = context.l10n;
    final report = ReportKind.fromWire(view.report?.json) ?? ReportKind.summary;
    setState(() => _busy = true);
    try {
      final created = await startExport(ref, report, LocalDate.tryParse(view.asOf), _againKey);
      if (!mounted) return;
      await Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute<void>(builder: (_) => ExportDetailScreen(exportId: created.id!)));
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _againKey.reset();
      if (mounted) {
        setState(() => _busy = false);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(failureMessage(l10n, AppFailure.from(error)))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final view = _view;
    return Scaffold(
      appBar: AppBar(title: Text(view == null ? '' : view.fileName ?? l10n.featureExports)),
      body: switch ((view, _loadError)) {
        (final ExportView view, _) => RefreshIndicator(
          onRefresh: _load,
          child: _ExportBody(
            view: view,
            busy: _busy,
            onDownload: _download,
            onExportAgain: holds(ref, 'EXPORT_CREATE') ? () => _exportAgain(view) : null,
          ),
        ),
        (null, final Object error) => ErrorView(error: error, onRetry: _load),
        _ => const LoadingView(),
      },
    );
  }
}

class _ExportBody extends StatelessWidget {
  const _ExportBody({required this.view, required this.busy, required this.onDownload, this.onExportAgain});

  final ExportView view;
  final bool busy;
  final VoidCallback onDownload;
  final VoidCallback? onExportAgain;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = view.status?.json;
    final (label, tone) = exportState(l10n, status);
    final report = ReportKind.fromWire(view.report?.json);
    final asOf = LocalDate.tryParse(view.asOf);
    final expires = view.expiresAt;
    final help = switch (status) {
      ExportStatus.queued || ExportStatus.running => l10n.exportWorking,
      ExportStatus.expired => l10n.exportExpiredHelp,
      ExportStatus.failed when view.errorCode == ErrorCodes.accessDenied => l10n.exportFailedAccess,
      ExportStatus.failed => view.errorMessage ?? l10n.exportFailedHelp,
      _ => null,
    };
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: toneAccent(tone),
          icon: Icons.description_outlined,
          title: report == null ? '' : reportLabel(l10n, report),
          meta: asOf == null ? l10n.reportsAsOfToday : l10n.reportsAsOf(asOf.format(locale)),
          status: StatusChip(label: label, tone: tone),
          footer: ExportStatus.isWorking(status) || help != null
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (ExportStatus.isWorking(status)) ...[const LinearProgressIndicator(), const SizedBox(height: 8)],
                    if (help != null) Text(help, style: theme.textTheme.bodyMedium),
                  ],
                )
              : null,
        ),
        if (status == ExportStatus.ready) ...[
          const SizedBox(height: 16),
          DetailSection(
            title: l10n.importFileTitle,
            children: [
              DetailRow(
                l10n.exportFile,
                Text([?view.fileName, if (view.rowCount != null) l10n.exportRows(view.rowCount!)].join(' · ')),
              ),
              if (expires != null)
                DetailRow(l10n.exportKept, Text(LocalDate.fromDateTime(expires.toLocal()).format(locale))),
            ],
          ),
          const SizedBox(height: 16),
          BusyButton(busy: busy, onPressed: onDownload, label: l10n.exportDownload),
        ],
        if ((status == ExportStatus.failed || status == ExportStatus.expired) && onExportAgain != null) ...[
          const SizedBox(height: 16),
          BusyButton(busy: busy, onPressed: onExportAgain!, label: l10n.exportAgain),
        ],
      ],
    );
  }
}
