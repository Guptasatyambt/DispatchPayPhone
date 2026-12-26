import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../format/local_date.dart';
import '../time/clock.dart';

/// The window a dashboard covers, ending today. One choice is shared by
/// Home, Payments and Sales.
enum DashboardPeriod {
  week(7),
  month(30),
  quarter(90);

  const DashboardPeriod(this.days);

  final int days;
}

class DashboardPeriodController extends Notifier<DashboardPeriod> {
  @override
  DashboardPeriod build() => DashboardPeriod.month;

  void select(DashboardPeriod period) => state = period;
}

final dashboardPeriodProvider = NotifierProvider<DashboardPeriodController, DashboardPeriod>(
  DashboardPeriodController.new,
);

/// Today on this phone, as a calendar date (for "Today" and "Yesterday").
final todayProvider = Provider.autoDispose<LocalDate>(
  (ref) => LocalDate.fromDateTime(ref.watch(clockProvider)().toLocal()),
);

/// Change from [previous] to [current] in percent; null without a base.
double? percentChange(num? current, num? previous) =>
    current == null || previous == null || previous <= 0 ? null : (current - previous) * 100 / previous;

/// A calendar date of an instant, on this phone.
LocalDate? localDateOf(DateTime? instant) => instant == null ? null : LocalDate.fromDateTime(instant.toLocal());
