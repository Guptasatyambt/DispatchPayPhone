import 'package:intl/intl.dart';

/// Money is integer paise everywhere (`2800` = ₹28.00), as the backend sends
/// it. These helpers only convert for display and input; they never use
/// `double`, so no amount is ever rounded.
abstract final class Money {
  /// Upper bound the backend accepts for prices and amounts (10¹² paise).
  static const maxPaise = 1000000000000;

  /// `123456789` → `₹12,34,567.89` (Indian grouping in every locale).
  static String format(int paise, {String locale = 'en', bool showPaise = true}) {
    final negative = paise < 0;
    final abs = paise.abs();
    final rupees = NumberFormat('#,##,##0', _numberLocale(locale)).format(abs ~/ 100);
    final fraction = showPaise ? '.${(abs % 100).toString().padLeft(2, '0')}' : '';
    return '${negative ? '-' : ''}₹$rupees$fraction';
  }

  /// Parses rupees typed by a user ("1,234.5", "₹ 28", "0.05") into paise.
  /// Returns null for anything that is not a plain non-negative amount with
  /// at most two decimals, or that exceeds [maxPaise].
  static int? tryParseRupees(String input) {
    final cleaned = input.replaceAll(RegExp(r'[₹,\s]'), '');
    final match = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$').firstMatch(cleaned);
    if (match == null) return null;
    final rupees = BigInt.parse(match[1]!);
    final paisePart = int.parse((match[2] ?? '').padRight(2, '0'));
    final total = rupees * BigInt.from(100) + BigInt.from(paisePart);
    if (total > BigInt.from(maxPaise)) return null;
    return total.toInt();
  }

  /// Rupees text for pre-filling an input: `2800` → `28.00`.
  static String toInputText(int paise) =>
      '${paise < 0 ? '-' : ''}${paise.abs() ~/ 100}.${(paise.abs() % 100).toString().padLeft(2, '0')}';

  /// A whole count with the same grouping: `12500` → `12,500`.
  static String count(int value, {String locale = 'en'}) =>
      NumberFormat('#,##,##0', _numberLocale(locale)).format(value);

  // intl knows Indian digit grouping for both; the explicit pattern above
  // fixes the grouping, the locale picks the digits and separators.
  static String _numberLocale(String locale) => locale.startsWith('hi') ? 'hi' : 'en_IN';
}
