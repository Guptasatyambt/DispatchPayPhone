import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';

/// How an extra charge is worked out.
enum ChargeBasis {
  /// One amount on the whole order or invoice.
  total,

  /// A rate per unit of goods: each line's quantity, in its own unit, times
  /// the rate, added up.
  perUnit,
}

/// A quantity of goods a per-unit charge counts, in the line's own unit.
typedef ChargeGoods = ({Decimal quantity, String unit});

/// Labels the backend keeps are at most this long.
const maxChargeLabel = 60;

/// The amount of a per-unit charge: [rate] (paise) times each quantity,
/// rounded half-up to the paisa per line, added up.
int perUnitAmount(int rate, Iterable<Decimal> quantities) {
  var total = 0;
  for (final q in quantities) {
    total += (Decimal.fromInt(rate) * q).round().toBigInt().toInt();
  }
  return total;
}

// The backend keeps a charge as a label and an amount only, so a per-unit
// charge carries its rate in the label, where people also see it.
const _perUnitSuffix = '/unit'; // l10n-ignore
final _perUnitPattern = RegExp(r'^(.*) · ₹([0-9,]+(?:\.[0-9]{1,2})?)/unit$');

/// The label kept for a per-unit charge, e.g. "Freight · ₹5.00/unit".
String perUnitLabel(String label, int rate) {
  final suffix = ' · ${Money.format(rate)}$_perUnitSuffix'; // l10n-ignore
  final room = maxChargeLabel - suffix.length;
  final name = label.length > room ? label.substring(0, room).trimRight() : label;
  return '$name$suffix';
}

/// The name and rate of a label made by [perUnitLabel]; null for other labels.
({String label, int rate})? parsePerUnitLabel(String label) {
  final match = _perUnitPattern.firstMatch(label);
  final rate = match == null ? null : Money.tryParseRupees(match[2]!.replaceAll(',', ''));
  return rate == null ? null : (label: match![1]!, rate: rate);
}

/// A charge being typed: its name, and either the amount or the rate per unit.
class ChargeEdit {
  ChargeEdit({String label = '', String amount = '', this.basis = ChargeBasis.total})
    : label = TextEditingController(text: label),
      amount = TextEditingController(text: amount);

  /// A charge as it was saved; a per-unit one gets its rate back.
  factory ChargeEdit.saved(String label, int amount) {
    final perUnit = parsePerUnitLabel(label);
    return perUnit == null
        ? ChargeEdit(label: label, amount: Money.toInputText(amount))
        : ChargeEdit(label: perUnit.label, amount: Money.toInputText(perUnit.rate), basis: ChargeBasis.perUnit);
  }

  final TextEditingController label;

  /// The amount, or the rate per unit.
  final TextEditingController amount;
  ChargeBasis basis;
  String? labelError;
  String? amountError;

  /// What the charge comes to for [goods], or null while it cannot be read.
  int? amountFor(List<ChargeGoods> goods) {
    final typed = Money.tryParseRupees(amount.text);
    if (typed == null) return null;
    return basis == ChargeBasis.total ? typed : perUnitAmount(typed, goods.map((g) => g.quantity));
  }

  /// The label to keep.
  String storedLabel() {
    final name = label.text.trim();
    final rate = Money.tryParseRupees(amount.text);
    return basis == ChargeBasis.perUnit && rate != null ? perUnitLabel(name, rate) : name;
  }

  /// Checks what was typed; the amount to keep, or null after marking what is wrong.
  int? validate(AppLocalizations l10n, List<ChargeGoods> goods) {
    final value = amountFor(goods);
    labelError = label.text.trim().isEmpty ? l10n.orderChargeLabelRequired : null;
    amountError = Money.tryParseRupees(amount.text) == null
        ? l10n.orderPriceInvalid
        : basis == ChargeBasis.perUnit && goods.isEmpty
        ? l10n.chargeNoQuantities
        : null;
    return labelError == null && amountError == null ? value : null;
  }

  void dispose() {
    label.dispose();
    amount.dispose();
  }
}

/// One extra charge: name, amount or rate, on the total or per unit of
/// goods, with what a per-unit charge comes to.
class ChargeRow extends StatelessWidget {
  const ChargeRow({
    super.key,
    required this.charge,
    required this.goods,
    required this.enabled,
    required this.onChanged,
    required this.onRemove,
  });

  final ChargeEdit charge;

  /// The quantities a per-unit charge counts.
  final List<ChargeGoods> goods;
  final bool enabled;
  final VoidCallback onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final perUnit = charge.basis == ChargeBasis.perUnit;
    final value = charge.amountFor(goods);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: charge.label,
                  enabled: enabled,
                  maxLength: perUnit ? maxChargeLabel - 16 : maxChargeLabel,
                  decoration: InputDecoration(
                    labelText: l10n.orderChargeLabel,
                    hintText: l10n.orderChargeHint,
                    errorText: charge.labelError,
                    counterText: '',
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: TextField(
                  controller: charge.amount,
                  enabled: enabled,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                  decoration: InputDecoration(
                    labelText: perUnit ? l10n.chargeRate : l10n.orderChargeAmount,
                    prefixText: '₹', // l10n-ignore
                    errorText: charge.amountError,
                  ),
                  onChanged: (_) => onChanged(),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: l10n.stockRemoveLine,
                onPressed: enabled ? onRemove : null,
              ),
            ],
          ),
          const SizedBox(height: 4),
          SegmentedButton<ChargeBasis>(
            showSelectedIcon: false,
            style: const ButtonStyle(visualDensity: VisualDensity.compact),
            segments: [
              ButtonSegment(value: ChargeBasis.total, label: Text(l10n.chargeOnTotal)),
              ButtonSegment(value: ChargeBasis.perUnit, label: Text(l10n.chargePerUnit)),
            ],
            selected: {charge.basis},
            onSelectionChanged: enabled
                ? (value) {
                    charge
                      ..basis = value.single
                      ..amountError = null;
                    onChanged();
                  }
                : null,
          ),
          if (perUnit)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                goods.isEmpty
                    ? l10n.chargeNoQuantities
                    : l10n.chargeComputed(
                        value == null ? '—' : Money.format(value, locale: locale), // l10n-ignore
                        goods.map((g) => Quantity.formatWithUnit(g.quantity, g.unit, locale: locale)).join(' + '),
                      ),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }
}
