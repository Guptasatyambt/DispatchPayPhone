import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';

import '../format/local_date.dart';
import '../format/money.dart';
import '../format/quantity.dart';

String _locale(BuildContext context) => Localizations.localeOf(context).languageCode;

/// Paise shown as rupees in the current language's digits, Indian grouping.
class MoneyText extends StatelessWidget {
  const MoneyText(this.paise, {super.key, this.style, this.showPaise = true});

  final int paise;
  final TextStyle? style;
  final bool showPaise;

  @override
  Widget build(BuildContext context) => Text(
    Money.format(paise, locale: _locale(context), showPaise: showPaise),
    style: (style ?? DefaultTextStyle.of(context).style).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
  );
}

/// A quantity with its unit, always together so a number is never shown
/// without saying what it counts (`12 BOX`, `3.5 KG`).
class QuantityText extends StatelessWidget {
  const QuantityText(this.value, this.unit, {super.key, this.style});

  final Decimal value;
  final String unit;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Text(
    Quantity.formatWithUnit(value, unit, locale: _locale(context)),
    style: (style ?? DefaultTextStyle.of(context).style).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
  );
}

class LocalDateText extends StatelessWidget {
  const LocalDateText(this.date, {super.key, this.style});

  final LocalDate date;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Text(date.format(_locale(context)), style: style);
}

enum StatusTone { neutral, info, success, warning, danger }

/// Coloured label for a document status (DRAFT, CONFIRMED, …). Callers pass
/// the localized label and pick the tone.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, this.tone = StatusTone.neutral});

  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (background, foreground) = switch (tone) {
      StatusTone.neutral => (scheme.surfaceContainerHighest, scheme.onSurfaceVariant),
      StatusTone.info => (scheme.secondaryContainer, scheme.onSecondaryContainer),
      StatusTone.success => (scheme.primaryContainer, scheme.onPrimaryContainer),
      StatusTone.warning => (scheme.tertiaryContainer, scheme.onTertiaryContainer),
      StatusTone.danger => (scheme.errorContainer, scheme.onErrorContainer),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(12)),
      child: Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: foreground)),
    );
  }
}
