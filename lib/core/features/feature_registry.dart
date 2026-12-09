import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

/// Groups in the navigation menu, in display order.
enum NavSection {
  overview,
  masterData,
  inventory,
  sales,
  receivables,
  payments,
  team,
  insights,
  account;

  String label(AppLocalizations l10n) => switch (this) {
    overview => l10n.navSectionOverview,
    masterData => l10n.navSectionMasterData,
    inventory => l10n.navSectionInventory,
    sales => l10n.navSectionSales,
    receivables => l10n.navSectionReceivables,
    payments => l10n.navSectionPayments,
    team => l10n.navSectionTeam,
    insights => l10n.navSectionInsights,
    account => l10n.navSectionAccount,
  };
}

/// Every feature of the product, including those whose backend API is not
/// built yet. The menu, routes and future-update screens all come from here.
///
/// To ship a future feature: build its backend module, set [available] to
/// true, and register its screen in the router.
enum AppFeature {
  home(NavSection.overview, Icons.home_outlined, available: true),

  godowns(NavSection.masterData, Icons.warehouse_outlined, available: true),
  products(NavSection.masterData, Icons.inventory_2_outlined, available: true, anyOf: {'PRODUCT_READ'}),
  customers(NavSection.masterData, Icons.people_outline, available: true, anyOf: {'CUSTOMER_READ'}),
  imports(NavSection.masterData, Icons.upload_file_outlined, available: true, anyOf: {'IMPORT_MANAGE'}),

  stock(
    NavSection.inventory,
    Icons.stacked_bar_chart_outlined,
    available: true,
    anyOf: {'STOCK_READ', 'STOCK_INWARD', 'STOCK_ADJUST'},
  ),

  orders(NavSection.sales, Icons.receipt_long_outlined, available: true, anyOf: {'ORDER_READ', 'ORDER_CREATE'}),
  dispatches(
    NavSection.sales,
    Icons.local_shipping_outlined,
    available: true,
    anyOf: {'DISPATCH_READ', 'DISPATCH_CREATE'},
  ),
  returns(
    NavSection.sales,
    Icons.assignment_return_outlined,
    available: true,
    anyOf: {'RETURN_RECORD', 'DISPATCH_READ'},
  ),

  invoices(NavSection.receivables, Icons.request_quote_outlined, available: true, anyOf: {'INVOICE_READ'}),
  creditNotes(
    NavSection.receivables,
    Icons.rule_outlined,
    available: true,
    anyOf: {'INVOICE_READ', 'RECEIVABLE_ADJUST'},
  ),
  invoiceIssuance(
    NavSection.receivables,
    Icons.note_add_outlined,
    available: false,
    anyOf: {'INVOICE_MANAGE'},
    backendModule: 'M08.S06',
  ),

  payments(
    NavSection.payments,
    Icons.account_balance_outlined,
    available: false,
    anyOf: {'PAYMENT_READ', 'STATEMENT_IMPORT'},
    backendModule: 'M09',
  ),
  paymentClaims(
    NavSection.payments,
    Icons.fact_check_outlined,
    available: false,
    anyOf: {'PAYMENT_CLAIM_SUBMIT'},
    backendModule: 'M09',
  ),
  cashReceipts(
    NavSection.payments,
    Icons.payments_outlined,
    available: false,
    anyOf: {'CASH_RECEIPT_RECORD', 'CASH_RECEIPT_REVERSE'},
    backendModule: 'M09',
  ),
  cheques(NavSection.payments, Icons.money_outlined, available: false, anyOf: {'CHEQUE_MANAGE'}, backendModule: 'M09'),
  allocations(
    NavSection.payments,
    Icons.call_split_outlined,
    available: false,
    anyOf: {'ALLOCATION_MANAGE'},
    backendModule: 'M10',
  ),

  workers(NavSection.team, Icons.badge_outlined, available: true, ownerOnly: true),
  ownershipTransfer(
    NavSection.team,
    Icons.swap_horiz_outlined,
    available: false,
    ownerOnly: true,
    backendModule: 'M01.S13-S14',
  ),

  audit(NavSection.insights, Icons.history_outlined, available: true, anyOf: {'AUDIT_READ'}),
  reports(NavSection.insights, Icons.insights_outlined, available: false, anyOf: {'REPORT_READ'}, backendModule: 'M13'),
  exports(
    NavSection.insights,
    Icons.file_download_outlined,
    available: false,
    anyOf: {'EXPORT_CREATE'},
    backendModule: 'M13',
  ),
  reminders(
    NavSection.insights,
    Icons.notifications_active_outlined,
    available: false,
    anyOf: {'REMINDER_MANAGE'},
    backendModule: 'M13',
  ),
  notifications(NavSection.insights, Icons.notifications_outlined, available: false, backendModule: 'M13'),

  voiceCommands(
    NavSection.overview,
    Icons.mic_none_outlined,
    available: false,
    anyOf: {'VOICE_COMMAND_USE'},
    backendModule: 'M11',
  ),
  offlineSync(NavSection.account, Icons.sync_outlined, available: false, backendModule: 'M12'),
  settings(NavSection.account, Icons.settings_outlined, available: true);

  const AppFeature(
    this.section,
    this.icon, {
    required this.available,
    this.ownerOnly = false,
    this.anyOf = const {},
    this.backendModule,
  });

  final NavSection section;
  final IconData icon;

  /// Whether the backend API for this feature exists. Unavailable features
  /// are shown with a "future update" badge and open the future-update screen.
  final bool available;

  /// Only the business owner sees it (workers never reach these screens).
  final bool ownerOnly;

  /// A worker sees the feature when they hold at least one of these
  /// permissions (the backend's own checks for its endpoints). Empty means
  /// every member. Owners hold every permission.
  final Set<String> anyOf;

  /// Backend module this feature waits for. For developers only, never shown.
  final String? backendModule;

  String get path => '/f/$name';

  static AppFeature? byName(String? name) {
    for (final feature in values) {
      if (feature.name == name) return feature;
    }
    return null;
  }

  String label(AppLocalizations l10n) => switch (this) {
    home => l10n.featureHome,
    godowns => l10n.featureGodowns,
    products => l10n.featureProducts,
    customers => l10n.featureCustomers,
    imports => l10n.featureImports,
    stock => l10n.featureStock,
    orders => l10n.featureOrders,
    dispatches => l10n.featureDispatches,
    returns => l10n.featureReturns,
    invoices => l10n.featureInvoices,
    creditNotes => l10n.featureCreditNotes,
    invoiceIssuance => l10n.featureInvoiceIssuance,
    payments => l10n.featurePayments,
    paymentClaims => l10n.featurePaymentClaims,
    cashReceipts => l10n.featureCashReceipts,
    cheques => l10n.featureCheques,
    allocations => l10n.featureAllocations,
    workers => l10n.featureWorkers,
    ownershipTransfer => l10n.featureOwnershipTransfer,
    audit => l10n.featureAudit,
    reports => l10n.featureReports,
    exports => l10n.featureExports,
    reminders => l10n.featureReminders,
    notifications => l10n.featureNotifications,
    voiceCommands => l10n.featureVoiceCommands,
    offlineSync => l10n.featureOfflineSync,
    settings => l10n.featureSettings,
  };
}

/// Permission codes in the backend catalog whose feature is not built yet.
/// The worker-permission screen shows them disabled with a future-update tag,
/// so nobody is granted access to a feature before it has been reviewed.
const futurePermissions = <String, AppFeature>{
  'PAYMENT_READ': AppFeature.payments,
  'STATEMENT_IMPORT': AppFeature.payments,
  'PAYMENT_CLAIM_SUBMIT': AppFeature.paymentClaims,
  'CASH_RECEIPT_RECORD': AppFeature.cashReceipts,
  'CASH_RECEIPT_REVERSE': AppFeature.cashReceipts,
  'CHEQUE_MANAGE': AppFeature.cheques,
  'ALLOCATION_MANAGE': AppFeature.allocations,
  'VOICE_COMMAND_USE': AppFeature.voiceCommands,
  'REPORT_READ': AppFeature.reports,
  'EXPORT_CREATE': AppFeature.exports,
  'REMINDER_MANAGE': AppFeature.reminders,
};
