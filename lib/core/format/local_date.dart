import 'package:intl/intl.dart';

/// A calendar date with no time or zone, matching the backend's `LocalDate`
/// (invoice dates, due dates, requested/promised dates, statement ranges).
///
/// Dates travel as `yyyy-MM-dd` strings. Never turn them into `DateTime`
/// instants for transport: midnight in one zone is the previous day in another.
class LocalDate implements Comparable<LocalDate> {
  LocalDate(this.year, this.month, this.day) {
    final check = DateTime.utc(year, month, day);
    if (check.year != year || check.month != month || check.day != day) {
      throw FormatException('Not a calendar date: $year-$month-$day');
    }
  }

  /// The calendar date of [instant] in the zone [instant] is expressed in.
  /// For the business's "today", pass an instant already converted to the
  /// business time zone.
  factory LocalDate.fromDateTime(DateTime instant) => LocalDate(instant.year, instant.month, instant.day);

  static final _pattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  /// Parses the wire format `yyyy-MM-dd`.
  static LocalDate parse(String value) {
    final match = _pattern.firstMatch(value);
    if (match == null) throw FormatException('Expected yyyy-MM-dd', value);
    return LocalDate(int.parse(match[1]!), int.parse(match[2]!), int.parse(match[3]!));
  }

  static LocalDate? tryParse(String? value) {
    if (value == null) return null;
    try {
      return parse(value);
    } on FormatException {
      return null;
    }
  }

  final int year;
  final int month;
  final int day;

  /// Wire format for requests and query parameters.
  String toWire() =>
      '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';

  LocalDate addDays(int days) => LocalDate.fromDateTime(DateTime.utc(year, month, day + days));

  /// Display format for the given locale, e.g. "6 Dec 2026" / "6 दिस॰ 2026".
  String format(String locale) => DateFormat.yMMMd(locale).format(DateTime.utc(year, month, day));

  bool isBefore(LocalDate other) => compareTo(other) < 0;
  bool isAfter(LocalDate other) => compareTo(other) > 0;

  @override
  int compareTo(LocalDate other) => (year - other.year) != 0
      ? year - other.year
      : (month - other.month) != 0
      ? month - other.month
      : day - other.day;

  @override
  bool operator ==(Object other) => other is LocalDate && compareTo(other) == 0;

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => toWire();
}

extension LocalDateWireParsing on String {
  LocalDate toLocalDate() => LocalDate.parse(this);
}
