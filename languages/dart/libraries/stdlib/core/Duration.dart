/// A difference between points in time.
///
/// A `Duration` is a signed number of microseconds, which represents an offset from a point in time to another. You can add a `Duration` to a DateTime, which gives the point in time that is offset by that duration from the original.
class Duration implements Comparable {

  /// Creates a new Duration object whose value is the sum of all individual parts.
  ///
  /// Individual parts can be larger than the number of those parts in the next larger unit. For example, `hours` can be greater than 23. If this happens, the value overflows into the next larger unit, so 26 `hours` is the same as 2 `hours` and one more `days`. Likewise, values can be negative, in which case they underflow and subtract from the next larger unit.
  Duration({ int days = 0, int hours = 0, int minutes = 0, int seconds = 0, int milliseconds = 0, int microseconds = 0, });

  /// A positive Duration with the same absolute length as this Duration.
  ///
  /// The returned Duration has the same length as this one, but is always positive where possible.
  Duration abs();

  /// Compares this Duration to `other`.
  ///
  /// Returns a negative integer if this Duration's offset is smaller than that of `other`, a positive integer if this duration's offset is greater than that of `other`, and 0 if they are equivalent.
  int compareTo(Duration other);

  /// The hash code of a duration is the hash code of its inMicroseconds.
  int hashCode;

  /// The number of hours per day.
  ///
  /// Notice that some calendar days may differ in length because of time zone changes due to daylight saving. The Duration class is calendar and time zone agnostic and considers all days to have 24 hours.
  static const int hoursPerDay;

  /// The number of entire days spanned by this Duration.
  ///
  /// For example, a duration of four days and three hours has four entire days.
  int inDays;

  /// The number of entire hours spanned by this Duration.
  ///
  /// The returned value can be greater than 23. For example, a duration of four days and three hours has 99 entire hours.
  int inHours;

  /// The time offset of this duration in microseconds.
  ///
  /// The value can be greater than 999999. For example, a duration of nine seconds, 123 milliseconds and 678 microseconds has 9123678 microseconds.
  int inMicroseconds;

  /// The number of whole milliseconds spanned by this Duration.
  ///
  /// The returned value can be greater than 999. For example, a duration of nine seconds and 123 milliseconds has 9125 milliseconds.
  int inMilliseconds;

  /// The number of whole minutes spanned by this Duration.
  ///
  /// The returned value can be greater than 59. For example, a duration of three hours and 12 minutes has 192 minutes.
  int inMinutes;

  /// The number of whole seconds spanned by this Duration.
  ///
  /// The returned value can be greater than 59. For example, a duration of three minutes and 12 seconds has 192 seconds.
  int inSeconds;

  /// Whether this Duration is negative.
  ///
  /// A negative Duration represents the difference from a later time to an earlier time.
  bool isNegative;

  /// The number of microseconds per day.
  static const int microsecondsPerDay;

  /// The number of microseconds per hour.
  static const int microsecondsPerHour;

  /// The number of microseconds per millisecond.
  static const int microsecondsPerMillisecond;

  /// The number of microseconds per minute.
  static const int microsecondsPerMinute;

  /// The number of microseconds per second.
  static const int microsecondsPerSecond;

  /// The number of milliseconds per day.
  static const int millisecondsPerDay;

  /// The number of milliseconds per hour.
  static const int millisecondsPerHour;

  /// The number of milliseconds per minute.
  static const int millisecondsPerMinute;

  /// The number of milliseconds per second.
  static const int millisecondsPerSecond;

  /// The number of minutes per day.
  static const int minutesPerDay;

  /// The number of minutes per hour.
  static const int minutesPerHour;

  /// This Duration scaled by `factor`.
  ///
  /// Note that when `factor` is a double, and the duration is greater than 53 bits, precision is lost because of double-precision arithmetic.
  Duration operator *(num factor);

  /// Adds this `Duration` and `other` and returns the sum as a new `Duration` object.
  Duration operator +(Duration other);

  /// The offset of this duration minus the offset of `other`.
  Duration operator -(Duration other);

  /// Whether this duration's offset is smaller than that of `other`.
  ///
  /// A negative duration's offset is always smaller than a positive one's. Equivalent to comparing inMicroseconds
  bool operator <(Duration other);

  /// Whether this duration's offset is not greater than that of `other`.
  ///
  /// A negative duration's offset is always smaller than a positive one's. Equivalent to comparing inMicroseconds
  bool operator <=(Duration other);

  /// Whether this Duration is equivalent to `other`.
  ///
  /// Durations are equivalent if they have the same number of microseconds, as reported by inMicroseconds.
  bool operator ==(Object other);

  /// Whether this duration's offset is greater than that of `other`.
  ///
  /// A negative duration's offset is always smaller than a positive one's. Equivalent to comparing inMicroseconds
  bool operator >(-param-other">Duration other);

  /// Whether this duration's offset is not smaller than that of `other`.
  ///
  /// A negative duration's offset is always smaller than a positive one's. Equivalent to comparing inMicroseconds
  bool operator >=(=-param-other">Duration other);

  /// Creates a new Duration with the opposite sign of this Duration.
  ///
  /// The returned Duration has the absolute length as this one, but has the opposite sign (as reported by isNegative) where possible.
  Duration operator unary-();

  /// One-`quotient`th of this duration.
  ///
  /// Divides the offset in microseconds of this duration by `quotient` rounding towards zero, and provides a new `Duration` with that as its inMicroseconds.
  Duration operator ~/(int quotient);

  /// The number of seconds per day.
  static const int secondsPerDay;

  /// The number of seconds per hour.
  static const int secondsPerHour;

  /// The number of seconds per minute.
  ///
  /// Notice that some minutes of official clock time might differ in length because of leap seconds. The Duration and DateTime classes ignore leap seconds and consider all minutes to have 60 seconds.
  static const int secondsPerMinute;

  /// A string representation of this Duration.
  ///
  /// A string with hours, minutes, seconds, and microseconds, in the following format: `H:MM:SS.mmmmmm`. For example,
  String toString();

  /// An empty duration, representing zero time.
  static const Duration zero;

}
