import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';

/// Quantities are [Decimal] (the backend's `NUMERIC(19,6)`): up to 13 integer
/// and 6 fractional digits. Never `double`.
abstract final class Quantity {
  static const maxIntegerDigits = 13;
  static const maxFractionDigits = 6;

  /// `Decimal('1234567.5')` → `12,34,567.5`. Trailing zeros are dropped;
  /// the fraction is shown exactly as stored.
  static String format(Decimal value, {String locale = 'en'}) {
    final text = value.abs().toString();
    final dot = text.indexOf('.');
    final integerPart = dot < 0 ? text : text.substring(0, dot);
    final fraction = dot < 0 ? '' : text.substring(dot);
    final grouped = NumberFormat('#,##,##0', locale.startsWith('hi') ? 'hi' : 'en_IN').format(int.parse(integerPart));
    return '${value < Decimal.zero ? '-' : ''}$grouped$fraction';
  }

  /// `12.5 KG`; [unit] is the backend unit code (PCS, KG, BOX, …).
  static String formatWithUnit(Decimal value, String unit, {String locale = 'en'}) =>
      '${format(value, locale: locale)} $unit';

  /// Parses a quantity typed by a user. Refuses (returns null) rather than
  /// rounds: more than 6 decimals or 13 integer digits, negatives unless
  /// [allowNegative] (stock adjustments), zero unless [allowZero].
  static Decimal? tryParse(String input, {bool allowNegative = false, bool allowZero = false}) {
    final cleaned = input.replaceAll(RegExp(r'[,\s]'), '');
    final match = RegExp(r'^(-?)(\d+)(?:\.(\d+))?$').firstMatch(cleaned);
    if (match == null) return null;
    final negative = match[1] == '-';
    final integerDigits = match[2]!.replaceFirst(RegExp(r'^0+(?=\d)'), '');
    final fractionDigits = match[3] ?? '';
    if (integerDigits.length > maxIntegerDigits || fractionDigits.length > maxFractionDigits) return null;
    final value = Decimal.parse(cleaned);
    if (negative && !allowNegative && value != Decimal.zero) return null;
    if (value == Decimal.zero && !allowZero) return null;
    return value;
  }
}
