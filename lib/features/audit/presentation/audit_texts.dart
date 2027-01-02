import 'dart:convert';

import 'package:intl/intl.dart';

import '../../../core/api/generated/models/audit_event_view.dart';
import '../../../core/l10n/l10n.dart';
import '../data/audit_repository.dart';

/// Kinds of record the backend audits, as it names them in `resourceType`.
/// The first ones are documented by the backend and offered as filters;
/// kinds the app does not know are shown by their own name.
abstract final class AuditResource {
  static const order = 'sales_order';
  static const dispatch = 'dispatch';
  static const salesReturn = 'sales_return';
  static const invoice = 'invoice';
  static const stockDocument = 'stock_document';
  static const stockMovement = 'stock_movement';
  static const business = 'business';

  /// Offered in the filter before any history has loaded.
  static const known = [order, dispatch, salesReturn, invoice, stockDocument, stockMovement, business];
}

/// The record kind in words, e.g. "Order".
String resourceLabel(AppLocalizations l10n, String? type) {
  final t = (type ?? '').toLowerCase().replaceAll('-', '_');
  return switch (t) {
    AuditResource.order || 'order' => l10n.auditResourceOrder,
    AuditResource.dispatch => l10n.auditResourceDispatch,
    AuditResource.salesReturn || 'return' => l10n.auditResourceReturn,
    AuditResource.invoice => l10n.auditResourceInvoice,
    AuditResource.stockDocument => l10n.auditResourceStockEntry,
    AuditResource.stockMovement => l10n.auditResourceStockMovement,
    AuditResource.business => l10n.auditResourceBusiness,
    'product' => l10n.auditResourceProduct,
    'product_batch' => l10n.auditResourceProductBatch,
    'customer' => l10n.auditResourceCustomer,
    'godown' => l10n.auditResourceGodown,
    'membership' || 'worker' => l10n.auditResourceWorker,
    'invitation' => l10n.auditResourceInvitation,
    'import' => l10n.auditResourceImport,
    'credit_note' => l10n.auditResourceCreditNote,
    'receivable_adjustment' => l10n.auditResourceAdjustment,
    '' => '',
    _ => _humanize(t),
  };
}

/// What happened, e.g. "Confirmed". The backend names actions like
/// `order.confirm` or `iam.worker.permissions.replace`; known ones get a
/// phrase, others are read from their last word, and anything else is
/// shown as the backend named it.
String actionLabel(AppLocalizations l10n, String? action) {
  final a = (action ?? '').toLowerCase();
  final exact = switch (a) {
    'iam.worker.permissions.replace' => l10n.auditActionPermissionsChanged,
    'iam.worker.godowns.replace' => l10n.auditActionGodownsChanged,
    'iam.invitation.create' => l10n.auditActionInvited,
    'iam.invitation.accept' => l10n.auditActionJoined,
    'import.validation.finish' => l10n.auditActionChecked,
    'import.commit.finish' => l10n.auditActionImported,
    'import.validate' => l10n.auditActionCheckStarted,
    'import.commit' => l10n.auditActionImportStarted,
    'order.dispatch' => l10n.auditActionDispatched,
    'order.dispatch-reversal' => l10n.auditActionDispatchReversed,
    'invoice.link' => l10n.auditActionDispatchLinked,
    'invoice.review-flag' => l10n.auditActionFlagged,
    'invoice.review-resolve' => l10n.auditActionReviewCleared,
    'invoice.opening-balance' => l10n.auditActionOpeningBalance,
    'invoice.import' => l10n.auditActionImported,
    'business.dispatch-settings' => l10n.auditActionSettingsChanged,
    'return.record' => l10n.historyReturnRecorded,
    _ => null,
  };
  if (exact != null) return exact;
  final parts = a.split('.');
  final verb = parts.last;
  final previous = parts.length >= 2 ? parts[parts.length - 2] : '';
  return switch (verb) {
    'create' => l10n.historyCreated,
    'update' || 'edit' => l10n.historyEdited,
    'confirm' => l10n.historyConfirmed,
    'cancel' => l10n.historyCancelled,
    'reverse' => l10n.historyReversed,
    'inspect' => l10n.historyInspected,
    'approve' => l10n.auditActionApproved,
    'reject' => l10n.auditActionRejected,
    'suspend' => l10n.auditActionSuspended,
    'reactivate' => l10n.auditActionReactivated,
    'record' => l10n.auditActionRecorded,
    'inward' => l10n.auditActionStockReceived,
    'opening' => l10n.auditActionOpeningStock,
    'adjust' => l10n.auditActionAdjusted,
    'add' when previous == 'alias' => l10n.auditActionAliasAdded,
    'replace' when previous == 'conversions' => l10n.auditActionConversionsChanged,
    _ => action ?? '',
  };
}

/// A name for the changed record taken from its own fields, when the change
/// carries one (an order number, a product name, an email …).
String? recordName(AuditEventView event) {
  final changes = event.changes;
  if (changes == null) return null;
  for (final field in const ['number', 'name', 'sku', 'batchNumber', 'email']) {
    final change = changes[field];
    final value = change?.after ?? change?.before;
    if (value is String && value.isNotEmpty) return value;
  }
  return null;
}

/// The event's headline, e.g. "Order SO-000123: Confirmed".
String eventTitle(AppLocalizations l10n, AuditEventView event) {
  final resource = resourceLabel(l10n, event.resourceType);
  final action = actionLabel(l10n, event.action);
  final name = recordName(event);
  if (resource.isEmpty) return action;
  return name == null ? l10n.auditEventTitle(resource, action) : l10n.auditEventTitleNamed(resource, name, action);
}

/// Who a membership is, as far as this member can tell.
String memberLabel(AppLocalizations l10n, String? membershipId, {String? self, Map<String, String> names = const {}}) {
  if (membershipId == null) return l10n.auditByMember;
  if (membershipId == self) return l10n.auditByYou;
  return names[membershipId] ?? l10n.auditByMember;
}

/// Who made the change: a member, or DispatchPay working for one.
String actorLabel(AppLocalizations l10n, AuditEventView event, {String? self, Map<String, String> names = const {}}) {
  if (event.actorType == auditActorSystem) {
    final initiator = event.initiatorMembershipId;
    return initiator == null
        ? l10n.auditBySystem
        : l10n.auditBySystemFor(memberLabel(l10n, initiator, self: self, names: names));
  }
  return memberLabel(l10n, event.actorMembershipId, self: self, names: names);
}

/// How the change was made: in the app, by voice, from an import …
String sourceLabel(AppLocalizations l10n, String? source) => switch (source) {
  AuditSource.manual => l10n.auditSourceManual,
  AuditSource.voice => l10n.auditSourceVoice,
  AuditSource.import => l10n.auditSourceImport,
  AuditSource.sync => l10n.auditSourceSync,
  AuditSource.system => l10n.auditSourceSystem,
  _ => source ?? '',
};

/// The moment of a change on the phone's clock, e.g. "13 Dec 2026, 4:05 PM".
String eventTime(DateTime? at, String locale) =>
    at == null ? '' : DateFormat.yMMMd(locale).add_jm().format(at.toLocal());

/// A field name such as `unitPrice` as "Unit price". Field names come from
/// the backend and are not translated.
String fieldLabel(String field) => _humanize(field);

/// A changed value for display; null and empty become [none].
String valueText(Object? value, String none) => switch (value) {
  null => none,
  final String s when s.isEmpty => none,
  final String s => s,
  num() || bool() => '$value',
  _ => jsonEncode(value),
};

String _humanize(String name) {
  final spaced = name
      .replaceAllMapped(RegExp('([a-z0-9])([A-Z])'), (m) => '${m[1]} ${m[2]}')
      .replaceAll(RegExp('[_.-]+'), ' ')
      .trim()
      .toLowerCase();
  return spaced.isEmpty ? name : spaced[0].toUpperCase() + spaced.substring(1);
}
