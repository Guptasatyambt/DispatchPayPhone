import '../../../core/api/generated/models/import_view_status.dart';

/// What a CSV import creates, with the permission it needs on top of
/// `IMPORT_MANAGE` and the columns its file must have (`*` = required).
enum ImportType {
  products('PRODUCTS', 'PRODUCT_MANAGE', [
    'sku*',
    'name*',
    'baseUnit*',
    'brand',
    'packSize',
    'price',
    'aliases',
    'conversions',
  ], 'SOAP-01,Lux Soap,PCS,Lux,100 g,2800,lux|lux sabun,BOX=12|CARTON=144'),
  customers(
    'CUSTOMERS',
    'CUSTOMER_MANAGE',
    [
      'username*',
      'name*',
      'contactPerson',
      'phone',
      'address',
      'paymentTermsDays',
      'creditLimit',
      'aliases',
      'openingBalance',
      'openingBalanceAsOf',
    ],
    'sharma-stores,Sharma Stores,Ramesh,9812345678,Main Bazar,15,5000000,sharma ji,120000,2026-04-01',
  ),
  openingStock('OPENING_STOCK', 'STOCK_INWARD', ['sku*', 'godown*', 'quantity*', 'unit'], 'SOAP-01,Main godown,12,BOX'),
  invoices('INVOICES', 'INVOICE_MANAGE', [
    'customer*',
    'number*',
    'invoiceDate*',
    'dueDate',
    'goodsAmount*',
    'discountAmount',
    'taxAmount',
    'otherCharges',
    'note',
  ], 'sharma-stores,INV-1001,2026-11-02,2026-11-17,1000000,0,180000,0,'),

  /// A bank statement for one account, started from the bank screen. Its
  /// columns follow the bank's own export, so there is no template here.
  bankStatement('BANK_STATEMENT', 'STATEMENT_IMPORT', [], '');

  const ImportType(this.wire, this.permission, this.columns, this.example);

  /// The value the backend uses.
  final String wire;

  /// Needed with `IMPORT_MANAGE` to start or see an import of this type.
  final String permission;
  final List<String> columns;

  /// One example data row, matching [columns].
  final String example;

  /// The header row of a file of this type.
  String get header => columns.map((c) => c.replaceAll('*', '')).join(',');

  /// Whether it is started from the general import screen.
  bool get startable => this != bankStatement;

  static ImportType? fromWire(String? wire) => values.where((t) => t.wire == wire).firstOrNull;
}

/// Limits the backend enforces on a file; checked before uploading.
abstract final class ImportLimits {
  static const maxBytes = 2 * 1024 * 1024;
  static const maxRows = 5000;
}

extension ImportStatusX on ImportViewStatus {
  /// Whether the backend is still working on the import (poll again).
  bool get inProgress => this == ImportViewStatus.validating || this == ImportViewStatus.committing;

  /// Whether nothing more can happen: start a new import to try again.
  bool get isFinal =>
      this == ImportViewStatus.invalid || this == ImportViewStatus.committed || this == ImportViewStatus.failed;
}
