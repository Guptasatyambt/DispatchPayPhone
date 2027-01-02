import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../data/reports_repository.dart';

String reportLabel(AppLocalizations l10n, ReportKind report) => switch (report) {
  ReportKind.summary => l10n.reportSummaryTab,
  ReportKind.aging => l10n.reportAgingTab,
  ReportKind.unmatched => l10n.reportUnmatchedTab,
  ReportKind.nearExpiry => l10n.reportNearExpiryTab,
};

(String, StatusTone) exportState(AppLocalizations l10n, String? status) => switch (status) {
  ExportStatus.queued => (l10n.exportStatusQueued, StatusTone.info),
  ExportStatus.running => (l10n.exportStatusRunning, StatusTone.info),
  ExportStatus.ready => (l10n.exportStatusReady, StatusTone.success),
  ExportStatus.failed => (l10n.exportStatusFailed, StatusTone.danger),
  ExportStatus.expired => (l10n.exportStatusExpired, StatusTone.neutral),
  _ => (status ?? '', StatusTone.neutral),
};
