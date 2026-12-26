import 'package:flutter/material.dart';

import '../../core/tenancy/business_access.dart';
import '../dispatches/presentation/dispatch_detail_screen.dart';
import '../dispatches/presentation/dispatch_editor_screen.dart';
import '../master_data/presentation/common.dart';
import '../orders/presentation/order_detail_screen.dart';
import '../orders/presentation/order_editor_screen.dart';
import '../payments/presentation/cash_receipts_screen.dart';
import '../receivables/presentation/issue_invoice_screen.dart';

/// Starting a record straight from a dashboard tile: the editor opens, and
/// what was saved opens next, as from the record's own list.
enum QuickCreate {
  invoice('INVOICE_MANAGE'),
  payment('CASH_RECEIPT_RECORD'),
  order('ORDER_CREATE'),
  dispatch('DISPATCH_CREATE');

  const QuickCreate(this.permission);

  /// What the backend asks of whoever creates it.
  final String permission;

  bool allowedFor(BusinessAccess access) => access.has(permission);

  Future<void> start(BuildContext context) async {
    switch (this) {
      case invoice:
        await pushPage<void>(context, const IssueInvoiceScreen());
      case payment:
        final id = await pushPage<String>(context, const CashReceiptEditorScreen());
        if (id != null && context.mounted) await pushPage<void>(context, CashReceiptDetailScreen(receiptId: id));
      case order:
        final id = await pushPage<String>(context, const OrderEditorScreen());
        if (id != null && context.mounted) await pushPage<void>(context, OrderDetailScreen(orderId: id));
      case dispatch:
        final id = await pushPage<String>(context, const DispatchEditorScreen());
        if (id != null && context.mounted) await pushPage<void>(context, DispatchDetailScreen(dispatchId: id));
    }
  }
}
