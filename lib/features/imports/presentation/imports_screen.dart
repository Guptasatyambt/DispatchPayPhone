import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/features/feature_registry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../master_data/presentation/common.dart';
import '../data/import_repository.dart';
import 'import_detail_screen.dart';
import 'import_texts.dart';
import 'new_import_screen.dart';

/// CSV imports started on this phone, newest first, and the way to start one.
class ImportsScreen extends ConsumerWidget {
  const ImportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final history = ref.watch(importHistoryProvider);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return DesignScaffold(
      body: ListView(
        padding: designListPadding,
        children: [
          ListPageHeader(
            title: AppFeature.imports.label(l10n),
            subtitle: l10n.importsListSubtitle,
            showPeriod: false,
            summary: [
              CountCard(
                accent: BrandAccent.blue,
                icon: Icons.upload_file,
                title: l10n.importsCardOnPhone,
                count: history.length,
              ),
            ],
          ),
          if (history.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 32),
              child: EmptyView(message: l10n.importsEmpty, icon: Icons.upload_file_outlined),
            )
          else ...[
            DashboardSectionTitle(l10n.importsRecent),
            for (final record in history)
              DashboardRow(
                icon: record.type.icon,
                accent: BrandAccent.blue,
                title: record.fileName,
                subtitle:
                    '${record.type.label(l10n)} · ' // l10n-ignore
                    '${LocalDate.fromDateTime(record.createdAt.toLocal()).format(locale)}',
                onTap: () => pushPage<void>(context, ImportDetailScreen(importId: record.id, type: record.type)),
              ),
          ],
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => pushPage<void>(context, const NewImportScreen()),
        icon: const Icon(Icons.upload_file),
        label: Text(l10n.importNew),
      ),
    );
  }
}
