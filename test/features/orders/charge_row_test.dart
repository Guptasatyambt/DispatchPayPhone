import 'package:decimal/decimal.dart';
import 'package:dispatchpay/features/orders/presentation/charge_row.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a per-unit charge is the rate times each line, rounded per line', () {
    // ₹5 on 3 BOX and 20 KG.
    expect(perUnitAmount(500, [Decimal.fromInt(3), Decimal.fromInt(20)]), 11500);
    // ₹2.25 on 0.5 BOX is 112.5 paise, rounded half-up; added to 1 PCS.
    expect(perUnitAmount(225, [Decimal.parse('0.5'), Decimal.one]), 113 + 225);
    expect(perUnitAmount(500, const []), 0);
  });

  test('a per-unit label keeps its rate and reads back', () {
    expect(perUnitLabel('Freight', 500), 'Freight · ₹5.00/unit');
    expect(parsePerUnitLabel('Freight · ₹5.00/unit'), (label: 'Freight', rate: 500));
    expect(parsePerUnitLabel('Loading · ₹1,250.50/unit'), (label: 'Loading', rate: 125050));
    expect(parsePerUnitLabel('Freight'), isNull);

    final long = perUnitLabel('x' * 70, 500);
    expect(long.length, maxChargeLabel);
    expect(parsePerUnitLabel(long)!.rate, 500);
  });

  test('a saved per-unit charge is edited as a rate again', () {
    final charge = ChargeEdit.saved('Freight · ₹5.00/unit', 11500);
    expect(charge.basis, ChargeBasis.perUnit);
    expect((charge.label.text, charge.amount.text), ('Freight', '5.00'));
    expect(charge.storedLabel(), 'Freight · ₹5.00/unit');

    final fixed = ChargeEdit.saved('Freight', 5000);
    expect(fixed.basis, ChargeBasis.total);
    expect(fixed.amountFor(const []), 5000);
  });
}
