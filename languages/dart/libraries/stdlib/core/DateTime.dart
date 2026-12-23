/// An instant in time, such as July 20, 1969, 8:18pm GMT.
///
/// DateTimes can represent time values that are at a distance of at most 100,000,000 days from epoch (1970-01-01 UTC): -271821-04-20 to 275760-09-13.
class DateTime implements Comparable {

  /// Constructs a new DateTime instance with the given `microsecondsSinceEpoch`.
  ///
  /// If `isUtc` is false, then the date is in the local time zone.
  DateTime.fromMicrosecondsSinceEpoch(int microsecondsSinceEpoch, { bool isUtc = false, });

  /// Constructs a new DateTime instance with the given `millisecondsSinceEpoch`.
  ///
  /// If `isUtc` is false then the date is in the local time zone.
  DateTime.fromMillisecondsSinceEpoch(int millisecondsSinceEpoch, { bool isUtc = false, });

  /// Constructs a DateTime instance specified in the local time zone.
  ///
  /// For example, to create a `DateTime` object representing the 7th of September 2017, 5:30pm
  DateTime(int year, [ int month = 1, int day = 1, int hour = 0, int minute = 0, int second = 0, int millisecond = 0, int microsecond = 0, ]);

  /// Constructs a DateTime instance with current date and time in the local time zone.
  DateTime.now();

  /// Constructs a DateTime with the current UTC date and time.
  ///
  /// Available since Dart 3.0.
  DateTime.timestamp();

  /// Constructs a DateTime instance specified in the UTC time zone.
  ///
  /// When dealing with dates or historic events, preferably use UTC DateTimes, since they are unaffected by daylight-saving changes and are unaffected by the local timezone.
  DateTime.utc(int year, [ int month = 1, int day = 1, int hour = 0, int minute = 0, int second = 0, int millisecond = 0, int microsecond = 0, ]);

  /// Returns a new DateTime instance with `duration` added to this DateTime.
  ///
  /// Notice that the duration being added is actually 50 * 24 * 60 * 60 seconds. If the resulting `DateTime` has a different daylight saving offset than `this`, then the result won't have the same time-of-day as `this`, and may not even hit the calendar date 50 days later.
  DateTime add(Duration duration);

  /// Declared by `dart:core`. Use `static const int april;` on `DateTime`.
  static const int april;

  /// Declared by `dart:core`. Use `static const int august;` on `DateTime`.
  static const int august;

  /// Compares this DateTime object to `other`, returning zero if the values are equal.
  ///
  /// A compareTo function returns:
  int compareTo(DateTime other);

  /// The day of the month `[1..31]`.
  int day;

  /// Declared by `dart:core`. Use `static const int daysPerWeek;` on `DateTime`.
  static const int daysPerWeek;

  /// Declared by `dart:core`. Use `static const int december;` on `DateTime`.
  static const int december;

  /// Returns a Duration with the difference when subtracting `other` from this DateTime.
  ///
  /// The returned Duration will be negative if `other` occurs after this DateTime.
  Duration difference(DateTime other);

  /// Declared by `dart:core`. Use `static const int february;` on `DateTime`.
  static const int february;

  /// Declared by `dart:core`. Use `static const int friday;` on `DateTime`.
  static const int friday;

  /// The hash code for this object.
  ///
  /// A hash code is a single integer which represents the state of the object that affects operator == comparisons.
  int hashCode;

  /// The hour of the day, expressed as in a 24-hour clock `[0..23]`.
  int hour;

  /// Whether this DateTime occurs after `other`.
  ///
  /// The comparison is independent of whether the time is in UTC or in the local time zone.
  bool isAfter(DateTime other);

  /// Whether this DateTime occurs at the same moment as `other`.
  ///
  /// The comparison is independent of whether the time is in UTC or in the local time zone.
  bool isAtSameMomentAs(DateTime other);

  /// Whether this DateTime occurs before `other`.
  ///
  /// The comparison is independent of whether the time is in UTC or in the local time zone.
  bool isBefore(DateTime other);

  /// True if this DateTime is set to UTC time.
  bool isUtc;

  /// Declared by `dart:core`. Use `static const int january;` on `DateTime`.
  static const int january;

  /// Declared by `dart:core`. Use `static const int july;` on `DateTime`.
  static const int july;

  /// Declared by `dart:core`. Use `static const int june;` on `DateTime`.
  static const int june;

  /// Declared by `dart:core`. Use `static const int march;` on `DateTime`.
  static const int march;

  /// Declared by `dart:core`. Use `static const int may;` on `DateTime`.
  static const int may;

  /// The microsecond `[0...999]`.
  int microsecond;

  /// The number of microseconds since the "Unix epoch" 1970-01-01T00:00:00Z (UTC).
  ///
  /// This value is independent of the time zone.
  int microsecondsSinceEpoch;

  /// The millisecond `[0...999]`.
  int millisecond;

  /// The number of milliseconds since the "Unix epoch" 1970-01-01T00:00:00Z (UTC).
  ///
  /// This value is independent of the time zone.
  int millisecondsSinceEpoch;

  /// The minute `[0...59]`.
  int minute;

  /// Declared by `dart:core`. Use `static const int monday;` on `DateTime`.
  static const int monday;

  /// The month `[1..12]`.
  int month;

  /// Declared by `dart:core`. Use `static const int monthsPerYear;` on `DateTime`.
  static const int monthsPerYear;

  /// Declared by `dart:core`. Use `static const int november;` on `DateTime`.
  static const int november;

  /// Declared by `dart:core`. Use `static const int october;` on `DateTime`.
  static const int october;

  /// Whether `other` is a DateTime at the same moment and in the same time zone (UTC or local).
  ///
  /// See isAtSameMomentAs for a comparison that compares moments in time independently of their zones.
  bool operator ==(Object other);

  /// Constructs a new DateTime instance based on `formattedString`.
  ///
  /// Throws a FormatException if the input string cannot be parsed.
  static DateTime parse(String formattedString);

  /// Declared by `dart:core`. Use `static const int saturday;` on `DateTime`.
  static const int saturday;

  /// The second `[0...59]`.
  int second;

  /// Declared by `dart:core`. Use `static const int september;` on `DateTime`.
  static const int september;

  /// Returns a new DateTime instance with `duration` subtracted from this DateTime.
  ///
  /// Notice that the duration being subtracted is actually 50 * 24 * 60 * 60 seconds. If the resulting `DateTime` has a different daylight saving offset than `this`, then the result won't have the same time-of-day as `this`, and may not even hit the calendar date 50 days earlier.
  DateTime subtract(Duration duration);

  /// Declared by `dart:core`. Use `static const int sunday;` on `DateTime`.
  static const int sunday;

  /// Declared by `dart:core`. Use `static const int thursday;` on `DateTime`.
  static const int thursday;

  /// The time zone name.
  ///
  /// This value is provided by the operating system and may be an abbreviation or a full name.
  String timeZoneName;

  /// The time zone offset, which is the difference between local time and UTC.
  ///
  /// The offset is positive for time zones east of UTC.
  Duration timeZoneOffset;

  /// Returns an ISO-8601 full-precision extended format representation.
  ///
  /// The format is `yyyy-MM-ddTHH:mm:ss.mmmuuuZ` for UTC time, and `yyyy-MM-ddTHH:mm:ss.mmmuuu` (no trailing "Z") for local/non-UTC time, where:
  String toIso8601String();

  /// Returns this DateTime value in the local time zone.
  ///
  /// Returns this DateTime if it is already in the local time zone. Otherwise this method is equivalent to:
  DateTime toLocal();

  /// Returns a human-readable string for this instance.
  ///
  /// The returned string is constructed for the time zone of this instance. The `toString()` method provides a simply formatted string. It does not support internationalized strings. Use the intl package at the pub shared packages repo.
  String toString();

  /// Returns this DateTime value in the UTC time zone.
  ///
  /// Returns this DateTime if it is already in UTC. Otherwise this method is equivalent to:
  DateTime toUtc();

  /// Constructs a new DateTime instance based on `formattedString`.
  ///
  /// Works like parse except that this function returns `null` where parse would throw a FormatException.
  static DateTime? tryParse(String formattedString);

  /// Declared by `dart:core`. Use `static const int tuesday;` on `DateTime`.
  static const int tuesday;

  /// Declared by `dart:core`. Use `static const int wednesday;` on `DateTime`.
  static const int wednesday;

  /// The day of the week monday..sunday.
  ///
  /// In accordance with ISO 8601 a week starts with Monday, which has the value 1.
  int weekday;

  /// The year.
  int year;

}
