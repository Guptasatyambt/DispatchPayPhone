import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/api_client.dart';
import '../api/generated/models/dashboard_home.dart';
import '../api/generated/models/dashboard_payments.dart';
import '../api/generated/models/dashboard_sales.dart';
import '../format/money.dart';
import '../sync/offline_copy.dart';
import '../tenancy/business_access.dart';
import '../tenancy/selected_business.dart';
import 'dashboard_period.dart';

/// The three dashboards (backend `/v1/dashboard/*`), over the chosen period.
///
/// Each figure is null when the member lacks its module's read permission.
/// The last answer is kept on the phone, so the pages still show figures
/// offline.

final homeDashboardProvider = FutureProvider.autoDispose.family<DashboardHome, DashboardPeriod>((ref, period) {
  final businessId = ref.watch(selectedBusinessProvider) ?? '';
  final api = ref.watch(apiProvider).m13ReportsExportsReminders;
  return withOfflineCopy(
    ref,
    key: 'dashboard.home.${period.days}',
    businessId: businessId,
    fetch: () => api.dashboardHome(days: '${period.days}'),
    toJson: (d) => d.toJson(),
    fromJson: DashboardHome.fromJson,
  );
}, retry: noAutomaticRetry);

final paymentsDashboardProvider = FutureProvider.autoDispose.family<DashboardPayments, DashboardPeriod>((ref, period) {
  final businessId = ref.watch(selectedBusinessProvider) ?? '';
  final api = ref.watch(apiProvider).m13ReportsExportsReminders;
  return withOfflineCopy(
    ref,
    key: 'dashboard.payments.${period.days}',
    businessId: businessId,
    fetch: () => api.dashboardPayments(days: '${period.days}'),
    toJson: (d) => d.toJson(),
    fromJson: DashboardPayments.fromJson,
  );
}, retry: noAutomaticRetry);

final salesDashboardProvider = FutureProvider.autoDispose.family<DashboardSales, DashboardPeriod>((ref, period) {
  final businessId = ref.watch(selectedBusinessProvider) ?? '';
  final api = ref.watch(apiProvider).m13ReportsExportsReminders;
  return withOfflineCopy(
    ref,
    key: 'dashboard.sales.${period.days}',
    businessId: businessId,
    fetch: () => api.dashboardSales(days: '${period.days}'),
    toJson: (d) => d.toJson(),
    fromJson: DashboardSales.fromJson,
  );
}, retry: noAutomaticRetry);

/// The dashboards send money as rupees in a decimal string ("350000.00"),
/// unlike the rest of the API; the app keeps money as paise everywhere.
int? dashboardPaise(String? rupees) {
  if (rupees == null) return null;
  final text = rupees.trim();
  final negative = text.startsWith('-');
  final paise = Money.tryParseRupees(negative ? text.substring(1) : text);
  return paise == null ? null : (negative ? -paise : paise);
}
