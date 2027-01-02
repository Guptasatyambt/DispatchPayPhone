import '../../../core/features/feature_registry.dart';

/// Areas the grantable permissions are grouped under on screen.
enum PermissionGroup { masterData, stock, orders, dispatch, receivables, payments, other }

/// The backend's grantable permission catalog, grouped by area, in display
/// order. Managing people and ownership is owner-only and never grantable.
const permissionCatalog = <PermissionGroup, List<String>>{
  PermissionGroup.masterData: [
    'PRODUCT_READ',
    'PRODUCT_MANAGE',
    'PRODUCT_COST_READ',
    'CUSTOMER_READ',
    'CUSTOMER_MANAGE',
    'CUSTOMER_RECEIVABLES_READ',
    'GODOWN_MANAGE',
    'IMPORT_MANAGE',
  ],
  PermissionGroup.stock: ['STOCK_READ', 'STOCK_INWARD', 'STOCK_ADJUST'],
  PermissionGroup.orders: ['ORDER_READ', 'ORDER_CREATE', 'ORDER_EDIT', 'ORDER_CONFIRM', 'ORDER_CANCEL'],
  PermissionGroup.dispatch: [
    'DISPATCH_READ',
    'DISPATCH_CREATE',
    'DISPATCH_EDIT',
    'DISPATCH_CONFIRM',
    'DISPATCH_CANCEL',
    'DISPATCH_REVERSE',
    'RETURN_RECORD',
  ],
  PermissionGroup.receivables: ['INVOICE_READ', 'INVOICE_MANAGE', 'RECEIVABLE_ADJUST'],
  PermissionGroup.payments: [
    'PAYMENT_READ',
    'PAYMENT_CLAIM_SUBMIT',
    'CASH_RECEIPT_RECORD',
    'CASH_RECEIPT_REVERSE',
    'CHEQUE_MANAGE',
    'STATEMENT_IMPORT',
    'ALLOCATION_MANAGE',
  ],
  PermissionGroup.other: ['AUDIT_READ', 'REPORT_READ', 'EXPORT_CREATE', 'REMINDER_MANAGE', 'VOICE_COMMAND_USE'],
};

/// The permissions that let a worker see what [permission] acts on; granted
/// with it, since acting on records one cannot open is of no use.
const _needs = <String, List<String>>{
  'PRODUCT_MANAGE': ['PRODUCT_READ'],
  'PRODUCT_COST_READ': ['PRODUCT_READ'],
  'CUSTOMER_MANAGE': ['CUSTOMER_READ'],
  'CUSTOMER_RECEIVABLES_READ': ['CUSTOMER_READ'],
  // Receiving and adjusting stock means picking products.
  'STOCK_INWARD': ['STOCK_READ', 'PRODUCT_READ'],
  'STOCK_ADJUST': ['STOCK_READ', 'PRODUCT_READ'],
  // Writing an order means picking its customer and products.
  'ORDER_CREATE': ['ORDER_READ', 'CUSTOMER_READ', 'PRODUCT_READ'],
  'ORDER_EDIT': ['ORDER_READ', 'CUSTOMER_READ', 'PRODUCT_READ'],
  'ORDER_CONFIRM': ['ORDER_READ'],
  'ORDER_CANCEL': ['ORDER_READ'],
  // A dispatch without an order means picking its customer and products.
  'DISPATCH_CREATE': ['DISPATCH_READ', 'CUSTOMER_READ', 'PRODUCT_READ'],
  'DISPATCH_EDIT': ['DISPATCH_READ', 'CUSTOMER_READ', 'PRODUCT_READ'],
  'DISPATCH_CONFIRM': ['DISPATCH_READ'],
  'DISPATCH_CANCEL': ['DISPATCH_READ'],
  'DISPATCH_REVERSE': ['DISPATCH_READ'],
  'RETURN_RECORD': ['DISPATCH_READ'],
  // Invoices are linked from a dispatch's page.
  'INVOICE_MANAGE': ['INVOICE_READ', 'DISPATCH_READ'],
  // Credit notes and adjustments pick a customer and one of their invoices.
  'RECEIVABLE_ADJUST': ['INVOICE_READ', 'CUSTOMER_READ'],
  // Claims, receipts and cheques are for a customer the worker picks.
  'PAYMENT_CLAIM_SUBMIT': ['CUSTOMER_READ'],
  'CASH_RECEIPT_RECORD': ['CUSTOMER_READ'],
  'CASH_RECEIPT_REVERSE': ['PAYMENT_READ'],
  'CHEQUE_MANAGE': ['CUSTOMER_READ'],
  // A statement goes through the import screens; credits are then reviewed.
  'STATEMENT_IMPORT': ['PAYMENT_READ', 'IMPORT_MANAGE'],
  // Applying money means seeing it, the customer and their open invoices.
  'ALLOCATION_MANAGE': ['PAYMENT_READ', 'INVOICE_READ', 'CUSTOMER_READ'],
  // An export is a copy of a report.
  'EXPORT_CREATE': ['REPORT_READ'],
};

/// Whether [permission] belongs to a feature that is not built yet: it can't
/// be granted until that feature has shipped and been reviewed.
bool isFuturePermission(String permission) => futurePermissions.containsKey(permission);

/// The permissions [permission] needs alongside it.
List<String> requiredWith(String permission) => _needs[permission] ?? const [];

/// [grants] after ticking or unticking [permission]: ticking also ticks what
/// it needs; unticking also unticks what depends on it.
Set<String> toggleGrant(Set<String> grants, String permission, {required bool granted}) {
  final next = {...grants};
  if (granted) {
    next.add(permission);
    next.addAll(requiredWith(permission));
  } else {
    next.remove(permission);
    next.removeWhere((p) => requiredWith(p).contains(permission));
  }
  return next;
}

/// [grants] after ticking or unticking all of [permissions] at once, by the
/// rules of [toggleGrant].
Set<String> toggleGrants(Set<String> grants, Iterable<String> permissions, {required bool granted}) =>
    permissions.fold(grants, (all, p) => toggleGrant(all, p, granted: granted));

/// Grants in catalog order, for requests and review lists.
List<String> inCatalogOrder(Iterable<String> grants) {
  final order = [for (final group in permissionCatalog.values) ...group];
  final known = grants.where(order.contains).toList()..sort((a, b) => order.indexOf(a) - order.indexOf(b));
  return known;
}
