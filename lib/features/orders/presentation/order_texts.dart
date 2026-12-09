import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../data/order_repository.dart';

String orderStatusLabel(AppLocalizations l10n, String? status) => switch (status) {
  OrderStatus.draft => l10n.orderStatusDraft,
  OrderStatus.confirmed => l10n.orderStatusConfirmed,
  OrderStatus.partiallyDispatched => l10n.orderStatusPartlyDispatched,
  OrderStatus.fulfilled => l10n.orderStatusFulfilled,
  OrderStatus.cancelled => l10n.orderStatusCancelled,
  _ => status ?? '',
};

StatusTone orderStatusTone(String? status) => switch (status) {
  OrderStatus.draft => StatusTone.neutral,
  OrderStatus.confirmed => StatusTone.info,
  OrderStatus.partiallyDispatched => StatusTone.warning,
  OrderStatus.fulfilled => StatusTone.success,
  OrderStatus.cancelled => StatusTone.danger,
  _ => StatusTone.neutral,
};

String orderCancelReasonLabel(AppLocalizations l10n, String? reason) => switch (reason) {
  OrderCancelReason.customerRequest => l10n.orderReasonCustomerRequest,
  OrderCancelReason.outOfStock => l10n.orderReasonOutOfStock,
  OrderCancelReason.duplicate => l10n.orderReasonDuplicate,
  OrderCancelReason.pricing => l10n.orderReasonPricing,
  OrderCancelReason.other => l10n.orderReasonOther,
  _ => reason ?? '',
};

/// Dispatch statuses as shown on an order (dispatches get their own screens later).
String dispatchStatusLabel(AppLocalizations l10n, String? status) => switch (status) {
  'DRAFT' => l10n.orderStatusDraft, // l10n-ignore
  'CONFIRMED' => l10n.orderStatusConfirmed, // l10n-ignore
  'REVERSED' => l10n.dispatchStatusReversed, // l10n-ignore
  'CANCELLED' => l10n.orderStatusCancelled, // l10n-ignore
  _ => status ?? '',
};

/// The order's name: its number once confirmed, otherwise "Draft order".
String orderTitle(AppLocalizations l10n, String? number) => number ?? l10n.orderDraftTitle;
