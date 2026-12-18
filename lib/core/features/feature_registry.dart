import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

/// Where a section of features is reached from.
enum NavPlacement {
  /// A bottom tab of its own (Payments, Sales), opening the section's page.
  bottom,

  /// A group on the More page.
  more,

  /// The More page, and the account menu at the top right.
  account,

  /// Not in any menu (Home is a tab; voice is the microphone button).
  hidden,
}

/// Groups of features.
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

  NavPlacement get placement => switch (this) {
    payments || sales => NavPlacement.bottom,
    masterData || inventory || team || receivables || insights => NavPlacement.more,
    account => NavPlacement.account,
    overview => NavPlacement.hidden,
  };

  /// The section's page, for the sections that have a tab.
  String get hubPath => '/s/$name';

  static NavSection? byName(String? name) {
    for (final section in values) {
      if (section.name == name) return section;
    }
    return null;
  }
}

/// The bottom navigation tabs, in display order. Every screen belongs to one:
/// Payments and Sales hold their sections' screens, More holds the rest.
enum AppTab {
  home,
  payments,
  sales,
  more;

  /// The tab's own page.
  String get path => switch (this) {
    home => '/home',
    payments => NavSection.payments.hubPath,
    sales => NavSection.sales.hubPath,
    more => '/more',
  };

  String label(AppLocalizations l10n) => switch (this) {
    home => l10n.featureHome,
    payments => l10n.navSectionPayments,
    sales => l10n.navSectionSales,
    more => l10n.navMore,
  };

  IconData get icon => switch (this) {
    home => Icons.home_outlined,
    payments => Icons.currency_rupee_outlined,
    sales => Icons.bar_chart_outlined,
    more => Icons.grid_view_outlined,
  };

  IconData get selectedIcon => switch (this) {
    home => Icons.home,
    payments => Icons.currency_rupee,
    sales => Icons.bar_chart,
    more => Icons.grid_view_rounded,
  };

  /// The section a tab shows, if it is a section's page.
  NavSection? get section => switch (this) {
    payments => NavSection.payments,
    sales => NavSection.sales,
    _ => null,
  };

  /// The tab a feature's screen belongs to.
  static AppTab of(AppFeature feature) => switch (feature.section) {
    NavSection.payments => payments,
    NavSection.sales => sales,
    NavSection.overview => home,
    _ => more,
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
  invoiceIssuance(NavSection.receivables, Icons.note_add_outlined, available: true, anyOf: {'INVOICE_MANAGE'}),

  payments(NavSection.payments, Icons.currency_rupee_outlined, available: true, anyOf: {'PAYMENT_READ'}),
  paymentClaims(
    NavSection.payments,
    Icons.fact_check_outlined,
    available: true,
    anyOf: {'PAYMENT_CLAIM_SUBMIT', 'PAYMENT_READ'},
  ),
  cashReceipts(
    NavSection.payments,
    Icons.payments_outlined,
    available: true,
    anyOf: {'CASH_RECEIPT_RECORD', 'CASH_RECEIPT_REVERSE', 'PAYMENT_READ'},
  ),
  cheques(NavSection.payments, Icons.money_outlined, available: true, anyOf: {'CHEQUE_MANAGE', 'PAYMENT_READ'}),
  bank(
    NavSection.payments,
    Icons.account_balance_outlined,
    available: true,
    anyOf: {'PAYMENT_READ', 'STATEMENT_IMPORT', 'ALLOCATION_MANAGE'},
  ),
  allocations(
    NavSection.payments,
    Icons.call_split_outlined,
    available: true,
    anyOf: {'PAYMENT_READ'},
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
  reports(NavSection.insights, Icons.insights_outlined, available: true, anyOf: {'REPORT_READ'}),
  exports(NavSection.insights, Icons.file_download_outlined, available: true, anyOf: {'EXPORT_CREATE'}),
  reminders(NavSection.insights, Icons.notifications_active_outlined, available: true, anyOf: {'REMINDER_MANAGE'}),
  // Reached from the bell in the app bar; every member has their own.
  notifications(NavSection.overview, Icons.notifications_outlined, available: true),

  voiceCommands(
    NavSection.overview,
    Icons.mic_none_outlined,
    available: true,
    anyOf: {'VOICE_COMMAND_USE'},
    backendModule: 'M11',
  ),
  offlineSync(NavSection.account, Icons.sync_outlined, available: true),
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
    bank => l10n.featureBank,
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
const futurePermissions = <String, AppFeature>{};
