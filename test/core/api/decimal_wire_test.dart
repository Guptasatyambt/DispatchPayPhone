import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:dispatchpay/core/api/decimal_wire.dart';
import 'package:dispatchpay/core/api/generated/models/conversion_view.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('backend decimal strings round-trip exactly, including the 19-digit maximum', () {
    for (final wire in ['12', '0.083333', '144.000001', '1234567890123.000001', '9999999999999.999999', '-5.5']) {
      expect(wire.toDecimal().toWire(), wire);
    }
  });

  test('generated DTO keeps the wire string and converts without loss', () {
    final view = ConversionView.fromJson(jsonDecode('{"unit":"CARTON","factor":"144.000001"}') as Map<String, Object?>);
    final base = Decimal.fromInt(3) * view.factor!.toDecimal();
    expect(base.toWire(), '432.000003');
  });

  test('null stays null', () {
    expect((null as String?).toDecimalOrNull(), isNull);
  });
}
