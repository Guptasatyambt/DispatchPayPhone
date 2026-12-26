import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/auth/session_controller.dart';
import '../core/features/feature_registry.dart';
import '../core/tenancy/selected_business.dart';
import '../core/update/app_update.dart';
import '../features/allocations/presentation/allocations_screen.dart';
import '../features/audit/presentation/audit_screen.dart';
import '../features/auth/presentation/sign_in_screen.dart';
import '../features/business/data/invite_links.dart';
import '../features/business/presentation/business_list_screen.dart';
import '../features/business/presentation/create_business_screen.dart';
import '../features/business/presentation/join_business_screen.dart';
import '../features/dispatches/presentation/dispatches_screen.dart';
import '../features/dispatches/presentation/returns_screen.dart';
import '../features/imports/presentation/imports_screen.dart';
import '../features/master_data/presentation/customers_screen.dart';
import '../features/master_data/presentation/godowns_screen.dart';
import '../features/master_data/presentation/products_screen.dart';
import '../features/notifications/presentation/notifications_screen.dart';
import '../features/orders/presentation/orders_screen.dart';
import '../features/orders/presentation/sales_dashboard.dart';
import '../features/payments/presentation/bank_screen.dart';
import '../features/payments/presentation/cash_receipts_screen.dart';
import '../features/payments/presentation/cheques_screen.dart';
import '../features/payments/presentation/claims_screen.dart';
import '../features/payments/presentation/payments_dashboard.dart';
import '../features/payments/presentation/payments_screen.dart';
import '../features/profile/data/profile.dart';
import '../features/profile/presentation/mobile_profile_screen.dart';
import '../features/receivables/presentation/credits_screen.dart';
import '../features/receivables/presentation/invoices_screen.dart';
import '../features/receivables/presentation/issue_invoice_screen.dart';
import '../features/reminders/presentation/reminders_screen.dart';
import '../features/reports/presentation/exports_screen.dart';
import '../features/reports/presentation/reports_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/shell/app_shell.dart';
import '../features/shell/home_screen.dart';
import '../features/shell/more_screen.dart';
import '../features/shell/tab_page.dart';
import '../features/stock/presentation/stock_screen.dart';
import '../features/sync/presentation/sync_screen.dart';
import '../features/update/update_screens.dart';
import '../features/voice/presentation/voice_screen.dart';
import '../features/workers/presentation/workers_screen.dart';

/// Screens for available features, filled in by later milestones. A feature
/// that is available but not listed shows [PendingFeatureScreen]; an
/// unavailable feature always shows the future-update screen.
final Map<AppFeature, WidgetBuilder> featureScreens = {
  AppFeature.godowns: (_) => const GodownsScreen(),
  AppFeature.products: (_) => const ProductsScreen(),
  AppFeature.customers: (_) => const CustomersScreen(),
  AppFeature.imports: (_) => const ImportsScreen(),
  AppFeature.workers: (_) => const WorkersScreen(),
  AppFeature.stock: (_) => const StockScreen(),
  AppFeature.orders: (_) => const OrdersScreen(),
  AppFeature.dispatches: (_) => const DispatchesScreen(),
  AppFeature.returns: (_) => const ReturnsScreen(),
  AppFeature.invoices: (_) => const InvoicesScreen(),
  AppFeature.creditNotes: (_) => const CreditsScreen(),
  AppFeature.invoiceIssuance: (_) => const IssueInvoiceScreen(embedded: true),
  AppFeature.audit: (_) => const AuditScreen(),
  AppFeature.payments: (_) => const PaymentsScreen(),
  AppFeature.paymentClaims: (_) => const ClaimsScreen(),
  AppFeature.cashReceipts: (_) => const CashReceiptsScreen(),
  AppFeature.cheques: (_) => const ChequesScreen(),
  AppFeature.bank: (_) => const BankScreen(),
  AppFeature.allocations: (_) => const AllocationsScreen(),
  AppFeature.voiceCommands: (_) => const VoiceScreen(embedded: true),
  AppFeature.notifications: (_) => const NotificationsScreen(embedded: true),
  AppFeature.reports: (_) => const ReportsScreen(),
  AppFeature.exports: (_) => const ExportsScreen(embedded: true),
  AppFeature.reminders: (_) => const RemindersScreen(embedded: true),
  AppFeature.offlineSync: (_) => const SyncScreen(embedded: true),
};

/// Screens inside the business shell: they need a selected business.
bool isBusinessLocation(String location) =>
    location == '/home' || location == '/settings' || location.startsWith('/f/') || location.startsWith('/s/');

/// Where the app may be, given whether this build must be updated, the
/// session, whether the profile still needs a mobile, whether a business is
/// selected and whether an invite link is waiting; null to stay.
String? redirectFor(
  SessionStatus status,
  String location, {
  bool updateRequired = false,
  bool profileIncomplete = false,
  bool hasBusiness = false,
  bool pendingInvite = false,
}) {
  // An unsupported build shows nothing else, signed in or not.
  if (updateRequired) return location == updateRequiredPath ? null : updateRequiredPath;
  if (location == updateRequiredPath) {
    return redirectFor(
          status,
          '/',
          profileIncomplete: profileIncomplete,
          hasBusiness: hasBusiness,
          pendingInvite: pendingInvite,
        ) ??
        '/';
  }
  const splash = '/';
  const signIn = '/sign-in';
  switch (status) {
    case SessionStatus.restoring:
      return location == splash ? null : splash;
    case SessionStatus.signedOut:
      return location == signIn ? null : signIn;
    case SessionStatus.signedIn:
      // Everything a business does needs the mobile, joining one included.
      if (profileIncomplete) return location == mobileProfilePath ? null : mobileProfilePath;
      if (pendingInvite && location != '/join') return '/join';
      if (location == splash || location == signIn) return hasBusiness ? '/home' : '/businesses';
      if (!hasBusiness && isBusinessLocation(location)) return '/businesses';
      return null;
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  // Bridges the state the redirect depends on into GoRouter's refresh,
  // without rebuilding the router.
  final refresh = ValueNotifier<int>(0);
  void bump() => refresh.value++;
  ref
    ..listen(sessionControllerProvider.select((s) => s.status), (_, _) => bump())
    ..listen(profileIncompleteProvider, (_, _) => bump())
    ..listen(selectedBusinessProvider, (_, _) => bump())
    ..listen(pendingInviteProvider, (_, _) => bump())
    ..listen(updateRequiredProvider, (_, _) => bump())
    ..onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) => redirectFor(
      ref.read(sessionControllerProvider).status,
      state.matchedLocation,
      updateRequired: ref.read(updateRequiredProvider),
      profileIncomplete: ref.read(profileIncompleteProvider),
      hasBusiness: ref.read(selectedBusinessProvider) != null,
      pendingInvite: ref.read(pendingInviteProvider) != null,
    ),
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashScreen()),
      GoRoute(path: updateRequiredPath, builder: (_, _) => const UpdateRequiredScreen()),
      GoRoute(path: '/sign-in', builder: (_, _) => const SignInScreen()),
      GoRoute(path: '/businesses', builder: (_, _) => const BusinessListScreen()),
      GoRoute(path: '/businesses/new', builder: (_, _) => const CreateBusinessScreen()),
      GoRoute(path: '/join', builder: (_, _) => const JoinBusinessScreen()),
      GoRoute(path: mobileProfilePath, builder: (_, _) => const MobileProfileScreen()),
      ShellRoute(
        builder: (context, state, child) => AppShell(location: state.matchedLocation, child: child),
        routes: [
          GoRoute(path: '/home', builder: (_, _) => const HomeScreen()),
          GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
          GoRoute(path: '/more', builder: (_, _) => const MoreScreen()),
          GoRoute(
            path: '/s/:section',
            redirect: (_, state) =>
                NavSection.byName(state.pathParameters['section'])?.placement == NavPlacement.bottom ? null : '/more',
            builder: (_, state) => switch (NavSection.byName(state.pathParameters['section'])) {
              NavSection.sales => const TabPage(section: NavSection.sales, child: SalesDashboard()),
              _ => const TabPage(section: NavSection.payments, child: PaymentsDashboard()),
            },
          ),
          GoRoute(
            path: '/f/:feature',
            redirect: (_, state) => AppFeature.byName(state.pathParameters['feature']) == null ? '/home' : null,
            builder: (context, state) {
              final feature = AppFeature.byName(state.pathParameters['feature'])!;
              return FeatureScreen(feature: feature, screen: featureScreens[feature]);
            },
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
