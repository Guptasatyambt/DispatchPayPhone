import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../master_data/presentation/common.dart';
import '../data/audit_repository.dart';
import 'audit_screen.dart';

/// Permission to read the change history.
const auditReadPermission = 'AUDIT_READ';

/// The "Activity" section of a record's page: its latest changes with who
/// made them, and a link to the full history. Shown only to members who may
/// read the history; it never blocks the page it sits on.
class AuditTimeline extends ConsumerWidget {
  const AuditTimeline({super.key, required this.resourceId, required this.title});

  /// The record's id, as the backend audits it.
  final String resourceId;

  /// The record's name, for the title of the full history.
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!holds(ref, auditReadPermission)) return const SizedBox.shrink();
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final activity = ref.watch(recordActivityProvider(resourceId));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DashboardSectionTitle(l10n.auditActivity),
        DetailPanel(
          children: switch (activity) {
            AsyncData(:final value) when value.items.isEmpty => [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Text(l10n.auditEmpty, style: theme.textTheme.bodySmall),
              ),
            ],
            AsyncData(:final value) => [
              for (final event in value.items) AuditEventTile(event: event, showRecordLink: false, dense: true),
              if (value.next != null)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: TextButton(
                      onPressed: () => pushPage<void>(context, AuditScreen(resourceId: resourceId, title: title)),
                      child: Text(l10n.auditSeeAll),
                    ),
                  ),
                ),
            ],
            AsyncError() => [
              ListTile(
                dense: true,
                leading: const Icon(Icons.error_outline, size: 20),
                title: Text(l10n.auditLoadFailed),
                trailing: IconButton(
                  tooltip: l10n.commonRetry,
                  icon: const Icon(Icons.refresh),
                  onPressed: () => ref.invalidate(recordActivityProvider(resourceId)),
                ),
              ),
            ],
            _ => [
              const Padding(
                padding: EdgeInsets.all(12),
                child: Center(child: SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))),
              ),
            ],
          },
        ),
      ],
    );
  }
}
