/// An Indian mobile number, as the backend accepts it: 10 digits starting
/// with 6–9. Typed input may include +91, 91 or 0 prefixes, spaces and dashes.
class IndianMobile {
  const IndianMobile._(this.national);

  /// The 10 digits without country code, e.g. `9912345678`.
  final String national;

  static final _valid = RegExp(r'^[6-9]\d{9}$');

  static IndianMobile? tryParse(String input) {
    var digits = input.replaceAll(RegExp(r'[\s\-()]'), '');
    if (digits.startsWith('+91')) {
      digits = digits.substring(3);
    } else if (digits.length == 12 && digits.startsWith('91')) {
      digits = digits.substring(2);
    } else if (digits.length == 11 && digits.startsWith('0')) {
      digits = digits.substring(1);
    }
    return _valid.hasMatch(digits) ? IndianMobile._(digits) : null;
  }

  /// E.164 form, as the backend stores it: `+919912345678`.
  String get e164 => '+91$national';

  /// For showing to the user: `+91 99123 45678`.
  String get display => '+91 ${national.substring(0, 5)} ${national.substring(5)}';

  @override
  bool operator ==(Object other) => other is IndianMobile && other.national == national;

  @override
  int get hashCode => national.hashCode;

  @override
  String toString() => display;
}
