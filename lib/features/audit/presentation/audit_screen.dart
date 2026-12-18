import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/audit_change.dart';
import '../../../core/api/generated/models/audit_event_view.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../master_data/presentation/common.dart';
import '../data/audit_repository.dart';
import 'audit_texts.dart';

/// The business's change history, newest first: who changed what, when and
/// how, with filters for the kind of record and a period. With [resourceId]
/// it is the full history of one record, as a page of its own.
class AuditScreen extends ConsumerStatefulWidget {
  const AuditScreen({super.key, this.resourceId, this.title});

  final String? resourceId;

  /// The page title when showing one record.
  final String? title;

  @override
  ConsumerState<AuditScreen> createState() => _AuditScreenState();
}

class _AuditScreenState extends ConsumerState<AuditScreen> {
  String? _type;
  LocalDate? _from;
  LocalDate? _to;

  /// Kinds of record seen in the history so far, offered as filters too.
  final _seenTypes = <String>{};

  /// How many changes match the filters, from the first page.
  int? _total;

  bool get _forRecord => widget.resourceId != null;

  Future<void> _pick({required bool from}) async {
    final current = (from ? _from : _to) ?? LocalDate.fromDateTime(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(current.year + 1, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (from) {
        _from = LocalDate.fromDateTime(picked);
      } else {
        _to = LocalDate.fromDateTime(picked);
      }
    });
  }

  Future<PageChunk<AuditEventView>> _load(String? next) async {
    final chunk = await ref
        .read(auditRepositoryProvider)
        .events(next, resourceType: _type, resourceId: widget.resourceId, from: _from, to: _to);
    final types = {for (final e in chunk.items) ?e.resourceType}.difference({...AuditResource.known, ..._seenTypes});
    if (mounted && (types.isNotEmpty || next == null)) {
      setState(() {
        _seenTypes.addAll(types);
        if (next == null) _total = chunk.total;
      });
    }
    return chunk;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final types = [...AuditResource.known, ..._seenTypes.toList()..sort()];
    final total = _total;
    final dates = Row(
      children: [
        Expanded(
          child: DateFieldChip(
            label: l10n.statementFrom,
            value: _from?.format(locale) ?? l10n.statementFromStart,
            onTap: () => _pick(from: true),
            onClear: _from == null ? null : () => setState(() => _from = null),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: DateFieldChip(
            label: l10n.statementTo,
            value: _to?.format(locale) ?? l10n.creditToday,
            onTap: () => _pick(from: false),
            onClear: _to == null ? null : () => setState(() => _to = null),
          ),
        ),
      ],
    );
    final list = PagedListView<AuditEventView>(
      key: ValueKey((_type, _from, _to)),
      loader: _load,
      emptyMessage: l10n.auditEmpty,
      separated: false,
      padding: designListPadding,
      header: _forRecord
          ? Padding(padding: const EdgeInsets.only(top: 8), child: dates)
          : ListPageHeader(
              title: l10n.featureAudit,
              subtitle: l10n.auditListSubtitle,
              showPeriod: false,
              summary: [
                if (total != null)
                  CountCard(accent: BrandAccent.navy, icon: Icons.history, title: l10n.auditCardTotal, count: total),
              ],
              search: FilterPills<String?>(
                options: [
                  for (final type in [null, ...types])
                    (
                      value: type,
                      label: type == null ? l10n.stockAllTypes : resourceLabel(l10n, type),
                      accent: BrandAccent.navy,
                      icon: null,
                    ),
                ],
                selected: _type,
                onSelected: (type) => setState(() => _type = type),
              ),
              filters: dates,
            ),
      itemBuilder: (context, event) => AuditEventRow(event: event, showRecordLink: !_forRecord),
    );
    return DesignScaffold(title: _forRecord ? widget.title ?? l10n.featureAudit : null, body: list);
  }
}

/// One change as a card row on the history page: where it came from, what
/// happened, who did it and when.
class AuditEventRow extends ConsumerWidget {
  const AuditEventRow({super.key, required this.event, this.showRecordLink = true});

  final AuditEventView event;
  final bool showRecordLink;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final self = ref.watch(businessAccessProvider).value?.membershipId;
    final names = ref.watch(memberNamesProvider).value ?? const {};
    return DashboardRow(
      icon: sourceIcon(event.source),
      accent: sourceAccent(event.source),
      title: eventTitle(l10n, event),
      subtitle: l10n.auditByLine(
        actorLabel(l10n, event, self: self, names: names),
        eventTime(event.occurredAt, locale),
      ),
      onTap: () => showAuditEventSheet(context, event, showRecordLink: showRecordLink),
    );
  }
}

/// A colour for where a change came from.
BrandAccent sourceAccent(String? source) => switch (source) {
  AuditSource.voice => BrandAccent.purple,
  AuditSource.import => BrandAccent.blue,
  AuditSource.sync => BrandAccent.green,
  AuditSource.system => BrandAccent.orange,
  _ => BrandAccent.navy,
};

/// One change in a history list: what happened, who did it and when.
class AuditEventTile extends ConsumerWidget {
  const AuditEventTile({super.key, required this.event, this.showRecordLink = true, this.dense = false});

  final AuditEventView event;

  /// Whether its details offer the whole history of the changed record.
  final bool showRecordLink;
  final bool dense;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final self = ref.watch(businessAccessProvider).value?.membershipId;
    final names = ref.watch(memberNamesProvider).value ?? const {};
    return ListTile(
      dense: dense,
      leading: Icon(sourceIcon(event.source), size: dense ? 20 : null),
      title: Text(eventTitle(l10n, event)),
      subtitle: Text(
        l10n.auditByLine(actorLabel(l10n, event, self: self, names: names), eventTime(event.occurredAt, locale)),
      ),
      onTap: () => showAuditEventSheet(context, event, showRecordLink: showRecordLink),
    );
  }
}

/// An icon for where a change came from.
IconData sourceIcon(String? source) => switch (source) {
  AuditSource.voice => Icons.mic_none_outlined,
  AuditSource.import => Icons.upload_file_outlined,
  AuditSource.sync => Icons.sync_outlined,
  AuditSource.system => Icons.settings_suggest_outlined,
  _ => Icons.history,
};

/// Everything recorded about one change: who, when, how, who started or
/// approved it, and each field before and after.
Future<void> showAuditEventSheet(BuildContext context, AuditEventView event, {bool showRecordLink = true}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _AuditEventSheet(event: event, showRecordLink: showRecordLink),
    );

class _AuditEventSheet extends ConsumerWidget {
  const _AuditEventSheet({required this.event, required this.showRecordLink});

  final AuditEventView event;
  final bool showRecordLink;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final self = ref.watch(businessAccessProvider).value?.membershipId;
    final names = ref.watch(memberNamesProvider).value ?? const {};
    String member(String id) => memberLabel(l10n, id, self: self, names: names);
    final changes = (event.changes ?? const <String, AuditChange>{}).entries.toList();
    final resourceId = event.resourceId;
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.95,
      builder: (context, controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          ListTile(title: Text(eventTitle(l10n, event), style: theme.textTheme.titleMedium)),
          DetailRow(l10n.auditWho, Text(actorLabel(l10n, event, self: self, names: names))),
          DetailRow(l10n.auditWhen, Text(eventTime(event.occurredAt, locale))),
          if (event.source != null) DetailRow(l10n.auditHow, Text(sourceLabel(l10n, event.source))),
          if (event.initiatorMembershipId != null && event.actorType != auditActorSystem)
            DetailRow(l10n.auditStartedBy, Text(member(event.initiatorMembershipId!))),
          if (event.approverMembershipId != null)
            DetailRow(l10n.auditApprovedBy, Text(member(event.approverMembershipId!))),
          SectionHeader(l10n.auditChanges),
          if (changes.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(l10n.auditNoChanges, style: theme.textTheme.bodySmall),
            ),
          for (final MapEntry(key: field, value: change) in changes)
            ListTile(
              dense: true,
              title: Text(fieldLabel(field)),
              subtitle: Text(
                l10n.auditChange(
                  valueText(change.before, l10n.auditNoValue),
                  valueText(change.after, l10n.auditNoValue),
                ),
              ),
            ),
          if (showRecordLink && resourceId != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: OutlinedButton.icon(
                icon: const Icon(Icons.manage_history_outlined),
                label: Text(l10n.auditRecordHistory),
                onPressed: () {
                  // The sheet's context is gone once it closes: open the page from the app's navigator.
                  final navigator = Navigator.of(context, rootNavigator: true);
                  final title = resourceLabel(l10n, event.resourceType);
                  Navigator.of(context).pop();
                  navigator.push(
                    MaterialPageRoute<void>(
                      builder: (_) => AuditScreen(resourceId: resourceId, title: title),
                    ),
                  );
                },
              ),
            ),
          if (event.correlationId != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: SelectableText(
                l10n.commonReference(event.correlationId!),
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline),
              ),
            ),
        ],
      ),
    );
  }
}
