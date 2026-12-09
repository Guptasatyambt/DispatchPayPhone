import 'package:decimal/decimal.dart';

/// The backend sends quantities and unit factors as plain-notation decimal
/// strings ("12", "144.000001"). Generated DTOs keep them as [String]; convert
/// at the repository boundary so app code only ever sees [Decimal], never
/// `double`.
extension DecimalWireParsing on String {
  Decimal toDecimal() => Decimal.parse(this);
}

extension NullableDecimalWireParsing on String? {
  Decimal? toDecimalOrNull() {
    final value = this;
    return value == null ? null : Decimal.parse(value);
  }
}

extension DecimalWireFormatting on Decimal {
  /// Plain notation, no exponent and no trailing zeros, as the backend expects.
  String toWire() => toString();
}
