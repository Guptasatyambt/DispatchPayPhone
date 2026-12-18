import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/dashboard_period.dart';
import '../l10n/l10n.dart';
import 'brand.dart';

/// Building blocks shared by the Home, Payments, Sales and More pages, so
/// they read as one design: header with the period, figure cards, section
/// titles, action tiles and banners.

/// Page title, optional line above it (a greeting) and below it, and the
/// period every figure on the page uses.
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key, required this.title, this.eyebrow, this.subtitle, this.showPeriod = true});

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final bool showPeriod;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (eyebrow case final e?) Text(e, style: muted),
              Text(
                title,
                style: (eyebrow == null ? theme.textTheme.headlineMedium : theme.textTheme.titleLarge)?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: BrandAccent.navy.of(context),
                ),
              ),
              if (subtitle case final s?) ...[const SizedBox(height: 2), Text(s, style: muted)],
            ],
          ),
        ),
        if (showPeriod) const PeriodChip(),
      ],
    );
  }
}

/// "Last 30 days" with a menu of the periods.
class PeriodChip extends ConsumerWidget {
  const PeriodChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final period = ref.watch(dashboardPeriodProvider);
    return PopupMenuButton<DashboardPeriod>(
      initialValue: period,
      tooltip: l10n.payDashPeriodDays(period.days),
      onSelected: ref.read(dashboardPeriodProvider.notifier).select,
      itemBuilder: (_) => [
        for (final p in DashboardPeriod.values) PopupMenuItem(value: p, child: Text(l10n.payDashPeriodDays(p.days))),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.calendar_month_outlined, size: 16),
            const SizedBox(width: 6),
            Text(l10n.payDashPeriodDays(period.days), style: theme.textTheme.labelMedium),
            const Icon(Icons.keyboard_arrow_down, size: 18),
          ],
        ),
      ),
    );
  }
}

/// A section's title with an optional "See all →".
class DashboardSectionTitle extends StatelessWidget {
  const DashboardSectionTitle(this.title, {super.key, this.onSeeAll});

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 4),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: BrandAccent.navy.of(context)),
          ),
        ),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.l10n.hubSeeAll),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward, size: 16),
              ],
            ),
          ),
      ],
    ),
  );
}

/// Cards laid out two per row, each row as tall as its taller card.
class TwoColumnGrid extends StatelessWidget {
  const TwoColumnGrid({super.key, required this.children, this.gap = 12});

  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (var i = 0; i < children.length; i += 2)
        Padding(
          padding: EdgeInsets.only(top: i == 0 ? 0 : gap),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: children[i]),
                SizedBox(width: gap),
                Expanded(child: i + 1 < children.length ? children[i + 1] : const SizedBox()),
              ],
            ),
          ),
        ),
    ],
  );
}

/// What a figure card ends with.
enum StatFooter {
  /// "View details →".
  viewDetails,

  /// A chevron at the right, as on Home.
  chevron,

  /// Nothing: room for the sparkline.
  none,
}

/// A figure on a washed card: badge, title, value, then a trend or a note.
/// A value that failed to load shows "—" and the card retries on tap.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.accent,
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
    required this.onRetry,
    this.solidBadge = false,
    this.trend,
    this.note,
    this.sparkline,
    this.footer = StatFooter.viewDetails,
  });

  final BrandAccent accent;
  final IconData icon;
  final String title;

  /// The figure, already formatted (money or a count).
  final AsyncValue<String> value;
  final VoidCallback? onTap;
  final VoidCallback onRetry;
  final bool solidBadge;
  final Widget? trend;
  final String? note;
  final List<int>? sparkline;
  final StatFooter footer;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final color = accent.of(context);
    final failed = value.hasError && !value.hasValue;
    final line = sparkline;
    final link = BrandAccent.blue.of(context);
    return Material(
      color: accent.wash(context, strength: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: color.withValues(alpha: 0.25)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: failed ? onRetry : onTap,
        child: Stack(
          children: [
            if (line != null && line.any((v) => v > 0))
              Positioned.fill(
                top: null,
                child: SizedBox(height: 36, child: CustomPaint(painter: SparklinePainter(line, color))),
              ),
            Padding(
              padding: EdgeInsets.fromLTRB(10, 8, footer == StatFooter.chevron ? 4 : 10, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: AccentBadge(
                      icon: icon,
                      accent: accent,
                      size: 30, // Reduced from 34
                      solid: solidBadge,
                    ),
                  ),
                  const SizedBox(width: 8),

                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(title, style: theme.textTheme.labelLarge, maxLines: 1, overflow: TextOverflow.ellipsis),

                        const SizedBox(height: 2),

                        // Dynamic value: shrink instead of wrapping
                        SizedBox(
                          width: double.infinity,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: switch (value) {
                              AsyncValue(value: final v?) => Text(
                                v,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  fontFeatures: const [FontFeature.tabularFigures()],
                                ),
                              ),
                              _ when failed => Text('—', style: theme.textTheme.titleLarge),
                              _ => const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            },
                          ),
                        ),

                        if (failed)
                          Text(
                            l10n.payDashUnavailable,
                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        else ...[
                          ?trend,

                          if (note case final n?)
                            Text(
                              n,
                              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),

                          if (footer == StatFooter.viewDetails && onTap != null) ...[
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    l10n.payDashViewDetails,
                                    style: theme.textTheme.labelMedium?.copyWith(color: link),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Icon(Icons.arrow_forward, size: 14, color: link),
                              ],
                            ),
                          ] else if (line != null)
                            const SizedBox(height: 16),
                        ],
                      ],
                    ),
                  ),

                  if (footer == StatFooter.chevron && onTap != null)
                    Icon(Icons.chevron_right, size: 18, color: theme.colorScheme.onSurfaceVariant),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "↑ 12%" in green, or "↓ 5%" in red; the tooltip says against what.
class TrendText extends StatelessWidget {
  const TrendText({super.key, required this.change, required this.days, this.suffix});

  final double change;
  final int days;

  /// Words after the figure, e.g. "compared to last month".
  final String? suffix;

  @override
  Widget build(BuildContext context) {
    final up = change >= 0;
    final color = (up ? BrandAccent.green : BrandAccent.red).of(context);
    final text = '${change.abs().round()}%';
    final style = Theme.of(context).textTheme.labelMedium?.copyWith(color: color, fontWeight: FontWeight.w700);
    return Tooltip(
      message: context.l10n.payDashTrend('${up ? '+' : '−'}$text', days),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(up ? Icons.arrow_upward : Icons.arrow_downward, size: 14, color: color),
          Text(text, style: style),
          if (suffix case final s?)
            Flexible(
              child: Text(
                ' $s',
                style: style?.copyWith(fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}

/// Daily amounts as a soft filled curve along a card's bottom edge.
class SparklinePainter extends CustomPainter {
  SparklinePainter(this.values, this.color);

  final List<int> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;
    final top = values.reduce(math.max).toDouble();
    if (top <= 0) return;
    final dx = size.width / (values.length - 1);
    final points = [
      for (var i = 0; i < values.length; i++) Offset(i * dx, size.height - (values[i] / top) * size.height * 0.85),
    ];
    final curve = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final p0 = points[i - 1];
      final p1 = points[i];
      final mid = (p0.dx + p1.dx) / 2;
      curve.cubicTo(mid, p0.dy, mid, p1.dy, p1.dx, p1.dy);
    }
    final fill = Path.from(curve)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas
      ..drawPath(
        fill,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [color.withValues(alpha: 0.28), color.withValues(alpha: 0.04)],
          ).createShader(Offset.zero & size),
      )
      ..drawPath(
        curve,
        Paint()
          ..color = color.withValues(alpha: 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
  }

  @override
  bool shouldRepaint(SparklinePainter old) => old.color != color || !_same(old.values, values);

  static bool _same(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// One action of a row of tiles.
class DashboardAction {
  const DashboardAction({required this.label, required this.icon, required this.accent, required this.onTap});

  final String label;
  final IconData icon;
  final BrandAccent accent;
  final VoidCallback onTap;
}

/// Actions as tiles: four fill the width; more scroll sideways.
///
/// [filled] tiles are solid squares of the accent with white icon and label
/// (Home's quick actions); others are white cards with a tinted badge.
class ActionTiles extends StatelessWidget {
  const ActionTiles({super.key, required this.actions, this.filled = false});

  final List<DashboardAction> actions;
  final bool filled;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      const gap = 10.0;
      final width = (constraints.maxWidth - 3 * gap) / 4;
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, action) in actions.indexed) ...[
                if (i > 0) const SizedBox(width: gap),
                SizedBox(
                  width: width,
                  child: filled ? _FilledTile(action: action) : _OutlinedTile(action: action),
                ),
              ],
            ],
          ),
        ),
      );
    },
  );
}

class _OutlinedTile extends StatelessWidget {
  const _OutlinedTile({required this.action});

  final DashboardAction action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      elevation: 1,
      shadowColor: theme.colorScheme.shadow.withValues(alpha: 0.2),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: action.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
          child: Column(
            children: [
              AccentBadge(icon: action.icon, accent: action.accent, size: 40),
              const SizedBox(height: 8),
              Text(
                action.label,
                style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilledTile extends StatelessWidget {
  const _FilledTile({required this.action});

  final DashboardAction action;

  @override
  Widget build(BuildContext context) {
    final color = action.accent.of(context);
    final onColor = ThemeData.estimateBrightnessForColor(color) == Brightness.dark ? Colors.white : Colors.black;
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(16),
      elevation: 2,
      shadowColor: color.withValues(alpha: 0.4),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: action.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(action.icon, color: onColor, size: 30),
              const SizedBox(height: 8),
              Text(
                action.label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(color: onColor, fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A pale strip with an icon, a title and a line, and an outlined button:
/// reminders, growth, help.
class DashboardBanner extends StatelessWidget {
  const DashboardBanner({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.iconAccent = BrandAccent.orange,
    this.action,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final Widget body;
  final BrandAccent iconAccent;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final blue = BrandAccent.blue.of(context);
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
      decoration: BoxDecoration(
        color: BrandAccent.blue.wash(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: blue.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconAccent.of(context)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                DefaultTextStyle.merge(style: theme.textTheme.bodySmall, child: body),
              ],
            ),
          ),
          if (action != null && onAction != null) ...[
            const SizedBox(width: 8),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: blue,
                side: BorderSide(color: blue),
                visualDensity: VisualDensity.compact,
              ),
              onPressed: onAction,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [Text(action!), const SizedBox(width: 4), const Icon(Icons.arrow_forward, size: 16)],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A list row on a card: badge, title over subtitle, then [trailing].
class DashboardRow extends StatelessWidget {
  const DashboardRow({
    super.key,
    required this.icon,
    required this.accent,
    required this.title,
    this.subtitle,
    this.badge,
    this.trailing,
    this.onTap,
    this.solidBadge = false,
  });

  final IconData icon;
  final BrandAccent accent;
  final String title;
  final String? subtitle;

  /// Under the subtitle: a status chip.
  final Widget? badge;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool solidBadge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: theme.colorScheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
            child: Row(
              children: [
                AccentBadge(icon: icon, accent: accent, size: 40, solid: solidBadge),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle case final s?)
                        Text(
                          s,
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      if (badge case final b?) ...[const SizedBox(height: 4), b],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ?trailing,
                if (onTap != null) const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A block that failed to load, as one tappable line.
class DashboardRetry extends StatelessWidget {
  const DashboardRetry({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error),
    title: Text(context.l10n.payDashUnavailable),
    onTap: onRetry,
  );
}

/// A block still loading.
class DashboardLoading extends StatelessWidget {
  const DashboardLoading({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(24),
    child: Center(child: CircularProgressIndicator()),
  );
}
