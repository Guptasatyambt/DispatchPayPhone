import 'package:decimal/decimal.dart';
import 'package:dispatchpay/core/api/idempotency.dart';
import 'package:dispatchpay/core/format/local_date.dart';
import 'package:dispatchpay/core/format/money.dart';
import 'package:dispatchpay/core/format/quantity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en');
    await initializeDateFormatting('hi');
  });

  group('Money', () {
    test('formats paise with Indian grouping', () {
      expect(Money.format(2800), '₹28.00');
      expect(Money.format(123456789), '₹12,34,567.89');
      expect(Money.format(5), '₹0.05');
      expect(Money.format(-150000), '-₹1,500.00');
      expect(Money.format(1000000000000), '₹10,00,00,00,000.00');
      expect(Money.format(123456789, showPaise: false), '₹12,34,567');
      expect(Money.format(123456789, locale: 'hi'), '₹12,34,567.89');
    });

    test('parses rupee input exactly', () {
      expect(Money.tryParseRupees('28'), 2800);
      expect(Money.tryParseRupees('₹ 1,234.5'), 123450);
      expect(Money.tryParseRupees('0.05'), 5);
      expect(Money.tryParseRupees('10000000000'), 1000000000000);
      for (final bad in ['', 'abc', '1.234', '-5', '10000000000.01', '1e5']) {
        expect(Money.tryParseRupees(bad), isNull, reason: bad);
      }
      expect(Money.toInputText(2805), '28.05');
    });
  });

  group('Quantity', () {
    test('formats exactly with Indian grouping', () {
      expect(Quantity.format(Decimal.parse('1234567.5')), '12,34,567.5');
      expect(Quantity.format(Decimal.parse('9999999999999.999999')), '99,99,99,99,99,999.999999');
      expect(Quantity.format(Decimal.parse('-3')), '-3');
      expect(Quantity.formatWithUnit(Decimal.parse('12'), 'BOX'), '12 BOX');
    });

    test('parses input and refuses what the backend would refuse', () {
      expect(Quantity.tryParse('12.5'), Decimal.parse('12.5'));
      expect(Quantity.tryParse('1,000'), Decimal.parse('1000'));
      expect(Quantity.tryParse('0.000001'), Decimal.parse('0.000001'));
      expect(Quantity.tryParse('0.0000001'), isNull, reason: '7 decimals');
      expect(Quantity.tryParse('12345678901234'), isNull, reason: '14 integer digits');
      expect(Quantity.tryParse('-2'), isNull);
      expect(Quantity.tryParse('-2', allowNegative: true), Decimal.parse('-2'));
      expect(Quantity.tryParse('0'), isNull);
      expect(Quantity.tryParse('0', allowZero: true), Decimal.zero);
      expect(Quantity.tryParse('abc'), isNull);
    });
  });

  group('LocalDate', () {
    test('round-trips the wire format', () {
      expect(LocalDate.parse('2026-12-06').toWire(), '2026-12-06');
      expect(LocalDate(2026, 3, 1).addDays(-1).toWire(), '2026-02-28');
      expect(LocalDate.tryParse('2026-02-30'), isNull);
      expect(LocalDate.tryParse('2026-12-06T00:00:00'), isNull);
    });

    test('orders and compares by calendar day', () {
      expect(LocalDate.parse('2026-12-06').isBefore(LocalDate.parse('2026-12-07')), isTrue);
      expect(LocalDate.parse('2026-12-06'), LocalDate(2026, 12, 6));
    });

    test('formats per language', () {
      expect(LocalDate(2026, 12, 6).format('en'), 'Dec 6, 2026');
      expect(LocalDate(2026, 12, 6).format('hi'), contains('2026'));
    });
  });

  group('CommandKey', () {
    test('same content keeps the key, changed content gets a new one', () {
      final key = CommandKey();
      final first = key.keyFor({'name': 'Main'});
      expect(key.keyFor({'name': 'Main'}), first);
      final edited = key.keyFor({'name': 'Main 2'});
      expect(edited, isNot(first));
      key.reset();
      expect(key.keyFor({'name': 'Main 2'}), isNot(edited));
    });

    test('survives a restart through toJson', () {
      final key = CommandKey();
      final sent = key.keyFor({'qty': '12'});
      final restored = CommandKey.fromJson(key.toJson());
      expect(restored.keyFor({'qty': '12'}), sent);
    });
  });
}
