import 'package:flutter/material.dart';

import '../../../core/api/generated/models/import_view_status.dart';
import '../../../core/api/generated/models/row_error.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../data/import_types.dart';

extension ImportTypeText on ImportType {
  String label(AppLocalizations l10n) => switch (this) {
    ImportType.products => l10n.importTypeProducts,
    ImportType.customers => l10n.importTypeCustomers,
    ImportType.openingStock => l10n.importTypeOpeningStock,
    ImportType.invoices => l10n.importTypeInvoices,
    ImportType.bankStatement => l10n.importTypeBankStatement,
  };

  String description(AppLocalizations l10n) => switch (this) {
    ImportType.products => l10n.importTypeProductsHelp,
    ImportType.customers => l10n.importTypeCustomersHelp,
    ImportType.openingStock => l10n.importTypeOpeningStockHelp,
    ImportType.invoices => l10n.importTypeInvoicesHelp,
    ImportType.bankStatement => l10n.importTypeBankStatementHelp,
  };

  IconData get icon => switch (this) {
    ImportType.products => Icons.inventory_2_outlined,
    ImportType.customers => Icons.people_outline,
    ImportType.openingStock => Icons.warehouse_outlined,
    ImportType.invoices => Icons.receipt_long_outlined,
    ImportType.bankStatement => Icons.account_balance_outlined,
  };
}

extension ImportStatusText on ImportViewStatus {
  String label(AppLocalizations l10n) => switch (this) {
    ImportViewStatus.awaitingUpload => l10n.importStatusAwaitingUpload,
    ImportViewStatus.validating => l10n.importStatusValidating,
    ImportViewStatus.validated => l10n.importStatusValidated,
    ImportViewStatus.invalid => l10n.importStatusInvalid,
    ImportViewStatus.committing => l10n.importStatusCommitting,
    ImportViewStatus.committed => l10n.importStatusCommitted,
    ImportViewStatus.failed => l10n.importStatusFailed,
    ImportViewStatus.$unknown => l10n.importStatusUnknown,
  };

  StatusTone get tone => switch (this) {
    ImportViewStatus.validated => StatusTone.info,
    ImportViewStatus.committed => StatusTone.success,
    ImportViewStatus.invalid || ImportViewStatus.failed => StatusTone.danger,
    ImportViewStatus.validating || ImportViewStatus.committing => StatusTone.warning,
    _ => StatusTone.neutral,
  };
}

/// Why a whole import stopped, by the backend's `failure.code`; [fallback]
/// (the backend's English message) for a code the app doesn't know yet.
String importFailureText(AppLocalizations l10n, String? code, String? fallback) => switch (code) {
  'FILE_MISSING' => l10n.importFailFileMissing,
  'FILE_TOO_LARGE' => l10n.importFailFileTooLarge,
  'FILE_NOT_CSV' => l10n.importFailNotCsv,
  'FILE_ENCODING' => l10n.importFailEncoding,
  'HEADER_INVALID' => l10n.importFailHeader,
  'NO_ROWS' => l10n.importFailNoRows,
  'TOO_MANY_ROWS' => l10n.importFailTooManyRows,
  'ROW_ERRORS' => l10n.importFailRowErrors,
  'COMMIT_CONFLICT' => l10n.importFailCommitConflict,
  'ACCESS_REVOKED' => l10n.importFailAccessRevoked,
  'PROCESSING_FAILED' => l10n.importFailProcessing,
  _ => fallback ?? l10n.importFailUnknown,
};

/// One problem in one row, by the backend's stable error code.
String rowErrorText(AppLocalizations l10n, RowError error) {
  final message = switch (error.code) {
    'REQUIRED' => l10n.importRowRequired,
    'TOO_LONG' => l10n.importRowTooLong,
    'INVALID_FORMAT' => l10n.importRowInvalidFormat,
    'INVALID_NUMBER' => l10n.importRowInvalidNumber,
    'OUT_OF_RANGE' => l10n.importRowOutOfRange,
    'INVALID_UNIT' => l10n.importRowInvalidUnit,
    'INVALID_CONVERSION' => l10n.importRowInvalidConversion,
    'DUPLICATE_ALIAS' => l10n.importRowDuplicateAlias,
    'DUPLICATE_IN_FILE' => l10n.importRowDuplicateInFile,
    'ALREADY_EXISTS' => l10n.importRowAlreadyExists,
    'PERMISSION_REQUIRED' => l10n.importRowPermissionRequired,
    'UNKNOWN_PRODUCT' => l10n.importRowUnknownProduct,
    'PRODUCT_INACTIVE' => l10n.importRowProductInactive,
    'UNKNOWN_GODOWN' => l10n.importRowUnknownGodown,
    'GODOWN_NOT_IN_SCOPE' => l10n.importRowGodownNotInScope,
    'UNIT_NOT_CONVERTIBLE' => l10n.importRowUnitNotConvertible,
    'STOCK_EXISTS' => l10n.importRowStockExists,
    'INVALID_BATCH' => l10n.importRowInvalidBatch,
    'COLUMN_COUNT' => l10n.importRowColumnCount,
    'COVERED_BY_OPENING_BALANCE' => l10n.importRowCoveredByOpeningBalance,
    _ => error.message ?? error.code ?? '',
  };
  final column = error.column;
  return column == null || column.isEmpty ? message : l10n.importRowErrorIn(column, message);
}
