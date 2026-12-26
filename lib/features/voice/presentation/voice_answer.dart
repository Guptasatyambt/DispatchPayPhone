import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../audit/presentation/audit_texts.dart';
import '../../master_data/presentation/common.dart';

/// The answer to a voice query, in the app's design: its figures as cards,
/// its other facts in a panel, and each list in it as card rows.
///
/// The backend sends the answer as free-form JSON, so it is laid out from
/// its shape. Money is in paise across the API: a whole number whose name
/// says it is money ("outstanding", "amount" …) is shown in rupees.
class VoiceAnswerView extends StatelessWidget {
  const VoiceAnswerView({super.key, required this.answer, this.intent});

  final Object? answer;
  final String? intent;

  /// Stock answers count goods, never money.
  bool get _money => intent != 'QUERY_STOCK_BALANCE'; // l10n-ignore

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (_, accent) = answerStyle(intent);
    final answer = this.answer;
    final children = <Widget>[];
    switch (answer) {
      case final Map<Object?, Object?> map:
        children.addAll(_map(context, map, accent));
      case final List<Object?> list:
        children.addAll(_list(context, l10n.voiceAnswerTitle, list, accent));
      default:
        children.add(_figures(context, accent, [(l10n.voiceAnswerTitle, _AnswerValue.of(context, '', answer))]));
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
  }

  List<Widget> _map(BuildContext context, Map<Object?, Object?> map, BrandAccent accent) {
    final l10n = context.l10n;
    final figures = <(String, _AnswerValue)>[];
    final facts = <(String, _AnswerValue)>[];
    final rest = <Widget>[];
    for (final MapEntry(:key, :value) in map.entries) {
      final name = '$key';
      switch (value) {
        case final List<Object?> list:
          rest.addAll(_list(context, fieldLabel(name), list, accent));
        case final Map<Object?, Object?> inner:
          rest.add(
            DetailSection(
              title: fieldLabel(name),
              children: [
                for (final MapEntry(key: k, value: v) in inner.entries)
                  DetailRow(fieldLabel('$k'), Text(_AnswerValue.of(context, '$k', v, moneyAllowed: _money).text)),
              ],
            ),
          );
        default:
          final shown = _AnswerValue.of(context, name, value, moneyAllowed: _money);
          (shown.isFigure ? figures : facts).add((fieldLabel(name), shown));
      }
    }
    return [
      if (figures.isNotEmpty) _figures(context, accent, figures),
      if (facts.isNotEmpty) ...[
        if (figures.isNotEmpty) const SizedBox(height: 16),
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [for (final (label, value) in facts) DetailRow(label, Text(value.text))],
        ),
      ],
      for (final w in rest) ...[const SizedBox(height: 16), w],
    ];
  }

  /// Figures as cards, two to a row; the first is solid, as the headline.
  Widget _figures(BuildContext context, BrandAccent accent, List<(String, _AnswerValue)> figures) {
    final accents = [accent, BrandAccent.blue, BrandAccent.green, BrandAccent.purple, BrandAccent.orange];
    return TwoColumnGrid(
      children: [
        for (final (i, (label, value)) in figures.indexed)
          StatCard(
            accent: accents[i % accents.length],
            icon: value.money ? Icons.currency_rupee : Icons.tag,
            title: label,
            value: AsyncData(value.text),
            solidBadge: i == 0,
            footer: StatFooter.none,
            onTap: null,
            onRetry: () {},
          ),
      ],
    );
  }

  List<Widget> _list(BuildContext context, String title, List<Object?> list, BrandAccent accent) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return [
      DashboardSectionTitle(title),
      const SizedBox(height: 8),
      if (list.isEmpty)
        Text(
          l10n.voiceAnswerNone,
          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      for (final item in list) _row(context, item, accent),
    ];
  }

  /// One item of a list: its name as the title, its figure at the right,
  /// and the rest of its facts underneath.
  Widget _row(BuildContext context, Object? item, BrandAccent accent) {
    final (icon, _) = answerStyle(intent);
    if (item is! Map<Object?, Object?>) {
      return DashboardRow(icon: icon, accent: accent, title: _AnswerValue.of(context, '', item).text);
    }
    final entries = [
      for (final MapEntry(:key, :value) in item.entries)
        if (value is! List && value is! Map) ('$key', _AnswerValue.of(context, '$key', value, moneyAllowed: _money)),
    ];
    final titleAt = entries.indexWhere((e) => _nameKey.hasMatch(e.$1) && !e.$2.isFigure);
    final title = titleAt >= 0 ? entries[titleAt] : entries.where((e) => !e.$2.isFigure).firstOrNull;
    final figure = entries.where((e) => e.$2.money).firstOrNull ?? entries.where((e) => e.$2.isFigure).firstOrNull;
    final others = [
      for (final e in entries)
        if (e != title && e != figure) '${fieldLabel(e.$1)}: ${e.$2.text}',
    ];
    final theme = Theme.of(context);
    return DashboardRow(
      icon: icon,
      accent: accent,
      title: title?.$2.text ?? (figure == null ? '' : fieldLabel(figure.$1)),
      subtitle: others.isEmpty ? null : others.first,
      badge: others.length < 2
          ? null
          : Text(
              others.skip(1).join('\n'),
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
      trailing: figure == null || title == null
          ? null
          : Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(figure.$2.text, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
            ),
    );
  }

  static final _nameKey = RegExp('name|number|label|title|sku|code', caseSensitive: false);
}

/// The icon and colour of a query's answer.
(IconData, BrandAccent) answerStyle(String? intent) => switch (intent) {
  'QUERY_OUTSTANDING' => (Icons.account_balance_wallet_outlined, BrandAccent.orange), // l10n-ignore
  'QUERY_STOCK_BALANCE' => (Icons.inventory_2_outlined, BrandAccent.green), // l10n-ignore
  'QUERY_ORDER_STATUS' => (Icons.receipt_long_outlined, BrandAccent.blue), // l10n-ignore
  _ => (Icons.question_answer_outlined, BrandAccent.purple),
};

/// A value of the answer as shown, and whether it is a figure for a card.
class _AnswerValue {
  const _AnswerValue(this.text, {this.isFigure = false, this.money = false});

  final String text;
  final bool isFigure;
  final bool money;

  static final _moneyKey = RegExp('amount|outstanding|overdue|due|paid|price|value|owed|total', caseSensitive: false);
  static final _notMoneyKey = RegExp('qty|quantity|count|stock|units?\$|days|number', caseSensitive: false);

  static _AnswerValue of(BuildContext context, String key, Object? value, {bool moneyAllowed = true}) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final locale = Localizations.localeOf(context).toLanguageTag();
    switch (value) {
      case final int paise when moneyAllowed && _moneyKey.hasMatch(key) && !_notMoneyKey.hasMatch(key):
        return _AnswerValue(Money.format(paise, locale: lang), isFigure: true, money: true);
      case final int n:
        return _AnswerValue(Money.count(n, locale: lang), isFigure: true);
      case final double d:
        return _AnswerValue(
          NumberFormat.decimalPattern(lang.startsWith('hi') ? 'hi' : 'en_IN').format(d),
          isFigure: true,
        );
      case final bool b:
        return _AnswerValue(b ? l10n.voiceAnswerYes : l10n.voiceAnswerNo);
      case final String s when RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(s):
        return _AnswerValue(LocalDate.tryParse(s)?.format(locale) ?? s);
      case final String s when RegExp(r'^\d{4}-\d{2}-\d{2}T').hasMatch(s) && DateTime.tryParse(s) != null:
        return _AnswerValue(DateFormat.yMMMd(locale).add_jm().format(DateTime.parse(s).toLocal()));
      case final String s when RegExp(r'^[A-Z][A-Z_]+$').hasMatch(s):
        // An enum such as CONFIRMED or PRICE_PENDING.
        return _AnswerValue(fieldLabel(s.toLowerCase()));
      default:
        return _AnswerValue(valueText(value, l10n.auditNoValue));
    }
  }
}
