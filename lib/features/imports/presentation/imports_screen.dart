import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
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
    return Scaffold(
      body: history.isEmpty
          ? EmptyView(message: l10n.importsEmpty, icon: Icons.upload_file_outlined)
          : ListView(
              padding: const EdgeInsets.only(bottom: 88),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                  child: Text(l10n.importsRecent, style: Theme.of(context).textTheme.titleSmall),
                ),
                for (final record in history)
                  ListTile(
                    leading: Icon(record.type.icon),
                    title: Text(record.fileName),
                    subtitle: Text(
                      '${record.type.label(l10n)} · ' // l10n-ignore
                      '${LocalDate.fromDateTime(record.createdAt.toLocal()).format(locale)}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => pushPage<void>(context, ImportDetailScreen(importId: record.id, type: record.type)),
                  ),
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
