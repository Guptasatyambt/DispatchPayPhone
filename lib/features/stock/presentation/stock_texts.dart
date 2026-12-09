import 'package:flutter/material.dart';

import '../../../core/l10n/l10n.dart';
import '../data/stock_repository.dart';

String movementTypeLabel(AppLocalizations l10n, String? type) => switch (type) {
  MovementType.opening => l10n.stockTypeOpening,
  MovementType.inward => l10n.stockTypeInward,
  MovementType.adjustment => l10n.stockTypeAdjustment,
  MovementType.dispatch => l10n.stockTypeDispatch,
  MovementType.dispatchReversal => l10n.stockTypeDispatchReversal,
  MovementType.salesReturn => l10n.stockTypeReturn,
  _ => type ?? '',
};

IconData movementTypeIcon(String? type) => switch (type) {
  MovementType.opening => Icons.flag_outlined,
  MovementType.inward => Icons.move_to_inbox_outlined,
  MovementType.adjustment => Icons.tune,
  MovementType.dispatch => Icons.local_shipping_outlined,
  MovementType.dispatchReversal => Icons.undo,
  MovementType.salesReturn => Icons.assignment_return_outlined,
  _ => Icons.swap_vert,
};

String adjustmentReasonLabel(AppLocalizations l10n, String? reason) => switch (reason) {
  AdjustmentReason.damage => l10n.stockReasonDamage,
  AdjustmentReason.loss => l10n.stockReasonLoss,
  AdjustmentReason.theft => l10n.stockReasonTheft,
  AdjustmentReason.expiry => l10n.stockReasonExpiry,
  AdjustmentReason.countCorrection => l10n.stockReasonCountCorrection,
  AdjustmentReason.other => l10n.stockReasonOther,
  _ => reason ?? '',
};
