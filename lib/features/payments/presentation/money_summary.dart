import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/unmatched.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../reports/data/reports_repository.dart';
import '../data/payments_repository.dart';
import 'payments_dashboard.dart';

/// Summary cards of the money screens (milestone 23). Every figure comes
/// from the unmatched-money report as of today, which needs `REPORT_READ`;
/// without it the cards are left out. Figures the backend doesn't send yet
/// (cash received in a period, cheques awaiting clearance, …) get cards once
/// it does: see B1–B5 in milestoneplan.md.
const reportReadPermission = 'REPORT_READ';

/// Which money screen the cards are for.
enum MoneyCards { cash, cheques, bank, claims, allocations }

/// The cards for [screen], empty for a member who can't read reports.
List<Widget> moneySummaryCards(WidgetRef ref, MoneyCards screen) {
  final access = ref.watch(businessAccessProvider).value;
  if (access == null || !access.has(reportReadPermission)) return const [];
  return switch (screen) {
    MoneyCards.cash => [const _UnappliedOfKind(PaymentSource.cash)],
    MoneyCards.cheques => [const _UnappliedOfKind(PaymentSource.cheque)],
    MoneyCards.bank => [const _UnassignedCredits(), const _UnappliedOfKind(PaymentSource.bankCredit)],
    MoneyCards.claims => [const _OpenClaims()],
    MoneyCards.allocations => [const _AllUnapplied()],
  };
}

/// A figure of the unmatched report on a card, with a count under it.
class _ReportCard extends ConsumerWidget {
  const _ReportCard({
    required this.accent,
    required this.icon,
    required this.title,
    required this.amount,
    required this.count,
    this.solidBadge = false,
  });

  final BrandAccent accent;
  final IconData icon;
  final String title;
  final int Function(Unmatched report) amount;
  final String Function(Unmatched report) count;
  final bool solidBadge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final report = ref.watch(unmatchedReportProvider(null));
    return StatCard(
      accent: accent,
      icon: icon,
      solidBadge: solidBadge,
      title: title,
      value: report.whenData((r) => wholeRupees(context, amount(r))),
      note: switch (report) {
        AsyncValue(:final value?) => count(value),
        _ => null,
      },
      footer: StatFooter.none,
      onTap: null,
      onRetry: () => ref.invalidate(unmatchedReportProvider(null)),
    );
  }
}

/// Cash, cheques or bank credits received and not yet applied to invoices.
class _UnappliedOfKind extends StatelessWidget {
  const _UnappliedOfKind(this.kind);

  final String kind;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (accent, icon) = paymentSourceStyle(kind);
    Iterable<int> amounts(Unmatched r) =>
        (r.unappliedPayments ?? const []).where((p) => p.kind == kind).map((p) => p.unappliedAmount ?? 0);
    return _ReportCard(
      accent: accent,
      icon: icon,
      solidBadge: kind != PaymentSource.cheque,
      title: switch (kind) {
        PaymentSource.cash => l10n.moneyCardCashUnapplied,
        PaymentSource.cheque => l10n.moneyCardChequeUnapplied,
        _ => l10n.moneyCardBankUnapplied,
      },
      amount: (r) => amounts(r).fold(0, (a, b) => a + b),
      count: (r) => l10n.moneyCountRecords(amounts(r).length),
    );
  }
}

/// Every payment received and not yet applied.
class _AllUnapplied extends StatelessWidget {
  const _AllUnapplied();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _ReportCard(
      accent: BrandAccent.purple,
      icon: Icons.call_split,
      title: l10n.payDashUnapplied,
      amount: (r) => r.unappliedTotal ?? 0,
      count: (r) => l10n.moneyCountRecords(r.unappliedPayments?.length ?? 0),
    );
  }
}

/// Bank credits no customer is assigned to yet.
class _UnassignedCredits extends StatelessWidget {
  const _UnassignedCredits();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _ReportCard(
      accent: BrandAccent.orange,
      icon: Icons.person_search,
      title: l10n.moneyCardUnassigned,
      amount: (r) => r.unassignedTotal ?? 0,
      count: (r) => l10n.moneyCountCredits(r.unassignedBankCredits?.length ?? 0),
    );
  }
}

/// Payment claims nobody has answered yet.
class _OpenClaims extends StatelessWidget {
  const _OpenClaims();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _ReportCard(
      accent: BrandAccent.purple,
      icon: Icons.fact_check,
      title: l10n.moneyCardOpenClaims,
      amount: (r) => r.openClaimsTotal ?? 0,
      count: (r) => l10n.moneyCountClaims(r.openClaims?.length ?? 0),
    );
  }
}
