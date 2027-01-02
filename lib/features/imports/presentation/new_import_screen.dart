import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/created_import.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../master_data/presentation/common.dart';
import '../data/import_repository.dart';
import '../data/import_types.dart';
import 'import_detail_screen.dart';
import 'import_texts.dart';

enum _Step { creating, uploading, validating }

/// Starts an import: pick what it creates and a CSV file, then the app
/// registers it, uploads the file and asks the backend to check it. Nothing
/// is saved until the user commits the checked rows.
class NewImportScreen extends ConsumerStatefulWidget {
  const NewImportScreen({super.key});

  @override
  ConsumerState<NewImportScreen> createState() => _NewImportScreenState();
}

class _NewImportScreenState extends ConsumerState<NewImportScreen> {
  ImportType? _type;
  PickedCsv? _file;
  String? _fileError;
  _Step? _step;
  String? _error;

  // Progress kept across a retry, so a lost answer never starts a second import.
  CommandKey _createKey = CommandKey();
  CommandKey _validateKey = CommandKey();
  CreatedImport? _created;
  bool _uploaded = false;

  bool get _busy => _step != null;

  /// A different type or file is a new import.
  void _restart() {
    _createKey = CommandKey();
    _validateKey = CommandKey();
    _created = null;
    _uploaded = false;
    _error = null;
  }

  void _chooseType(ImportType type) => setState(() {
    _type = type;
    _restart();
  });

  Future<void> _pickFile() async {
    final l10n = context.l10n;
    final picked = await ref.read(csvPickerProvider)();
    if (picked == null || !mounted) return;
    setState(() {
      _restart();
      _file = null;
      if (!picked.name.toLowerCase().endsWith('.csv')) {
        _fileError = l10n.importFileNotCsv;
      } else if (picked.bytes.isEmpty) {
        _fileError = l10n.importFileEmpty;
      } else if (picked.bytes.length > ImportLimits.maxBytes) {
        _fileError = l10n.importFileTooLarge;
      } else {
        _fileError = null;
        _file = picked;
      }
    });
  }

  Future<void> _start() async {
    final type = _type;
    final file = _file;
    if (type == null || file == null) return;
    final repository = ref.read(importRepositoryProvider);
    setState(() => _error = null);
    try {
      // An upload link only lives a few minutes: past it, register again.
      final expiresAt = _created?.upload?.expiresAt;
      if (!_uploaded && expiresAt != null && !expiresAt.isAfter(ref.read(clockProvider)())) {
        _restart();
      }
      if (_created == null) {
        setState(() => _step = _Step.creating);
        _created = await repository.create(type, file, _createKey);
        await ref.read(importHistoryProvider.notifier).add(_created!, type);
      }
      if (!_uploaded) {
        setState(() => _step = _Step.uploading);
        await repository.upload(_created!.upload!, file.bytes);
        _uploaded = true;
      }
      setState(() => _step = _Step.validating);
      await repository.validate(_created!.id!, _validateKey);
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => ImportDetailScreen(importId: _created!.id!, type: type),
        ),
      );
    } on Object catch (error) {
      if (!outcomeUnknown(error)) {
        // A definite answer: the next try of the failed step is a new request.
        if (_created == null) _createKey.reset();
        if (_uploaded) _validateKey.reset();
      }
      if (mounted) setState(() => _error = errorText(context.l10n, error));
    } finally {
      if (mounted) setState(() => _step = null);
    }
  }

  String _size(int bytes) {
    final l10n = context.l10n;
    return bytes < 1024 ? l10n.importBytes(bytes) : l10n.importKilobytes((bytes / 1024).toStringAsFixed(1));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final canImport = holds(ref, 'IMPORT_MANAGE');
    final type = _type;
    final file = _file;
    final step = _step;
    return FormPage(
      title: l10n.importNew,
      error: _error,
      submit: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BusyButton(
            busy: _busy,
            onPressed: type == null || file == null ? null : _start,
            label: _error == null ? l10n.importUploadAndCheck : l10n.importTryAgain,
          ),
          const SizedBox(height: 6),
          Text(l10n.importNothingSavedYet, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
        ],
      ),
      children: [
        DashboardSectionTitle(l10n.importChooseType),
        for (final t in ImportType.values.where((t) => t.startable))
          Builder(
            builder: (context) {
              final allowed = canImport && holds(ref, t.permission);
              final selected = t == type;
              return DashboardRow(
                icon: t.icon,
                accent: selected ? BrandAccent.green : (allowed ? BrandAccent.blue : BrandAccent.navy),
                solidBadge: selected,
                title: t.label(l10n),
                subtitle: allowed ? t.description(l10n) : l10n.importTypeNotAllowed,
                trailing: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Icon(
                    selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                    color: selected ? BrandAccent.green.of(context) : theme.colorScheme.outline,
                  ),
                ),
                onTap: allowed && !_busy ? () => _chooseType(t) : null,
              );
            },
          ),
        if (type != null) ...[
          const SizedBox(height: 8),
          _Template(type: type, seesCost: holds(ref, 'PRODUCT_COST_READ')),
          FormSection(
            title: l10n.importFileTitle,
            children: [
              FileChooser(
                name: file?.name,
                detail: file == null ? null : _size(file.bytes.length),
                error: _fileError,
                label: file == null ? l10n.importChooseFile : l10n.importChangeFile,
                onPressed: _busy ? null : _pickFile,
              ),
            ],
          ),
        ],
        if (step != null)
          FormSection(
            children: [
              const LinearProgressIndicator(),
              Text(switch (step) {
                _Step.creating => l10n.importStepCreating,
                _Step.uploading => l10n.importStepUploading,
                _Step.validating => l10n.importStepValidating,
              }),
            ],
          ),
      ],
    );
  }
}

/// The columns a file of [type] needs, with an example row.
class _Template extends StatelessWidget {
  const _Template({required this.type, required this.seesCost});

  final ImportType type;
  final bool seesCost;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final mono = theme.textTheme.bodySmall?.copyWith(fontFamily: 'monospace');
    final (columns, example) = type.template(seesCost: seesCost);
    final header = ImportType.headerOf(columns);
    return SurfacePanel(
      padding: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(l10n.importColumns, style: theme.textTheme.titleSmall)),
                TextButton.icon(
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: '$header\n$example\n'));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.importTemplateCopied)));
                    }
                  },
                  icon: const Icon(Icons.copy, size: 18),
                  label: Text(l10n.importCopyTemplate),
                ),
              ],
            ),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final column in columns)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text(column.replaceAll('*', '')),
                    avatar: column.endsWith('*') ? const Icon(Icons.star, size: 14) : null,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(l10n.importColumnsHelp, style: theme.textTheme.bodySmall),
            if (type == ImportType.products || type == ImportType.openingStock) ...[
              const SizedBox(height: 4),
              Text(
                type == ImportType.products ? l10n.importBatchTrackedHelp : l10n.importBatchHelp,
                style: theme.textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 8),
            Text(l10n.importExample, style: theme.textTheme.labelMedium),
            SelectableText('$header\n$example', style: mono),
          ],
        ),
      ),
    );
  }
}
