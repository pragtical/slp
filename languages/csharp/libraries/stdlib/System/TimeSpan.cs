using System;

/// <summary>Represents a time interval.</summary>
public struct TimeSpan {

  /// <summary>Represents the number of hours in 1 day. This field is constant.</summary>
  public const int HoursPerDay;

  /// <summary>Represents the maximum `System.TimeSpan` value. This field is read-only.</summary>
  public static TimeSpan MaxValue;

  /// <summary>Represents the number of microseconds in 1 day. This field is constant.</summary>
  public const long MicrosecondsPerDay;

  /// <summary>Represents the number of microseconds in 1 hour. This field is constant.</summary>
  public const long MicrosecondsPerHour;

  /// <summary>Represents the number of microseconds in 1 millisecond. This field is constant.</summary>
  public const long MicrosecondsPerMillisecond;

  /// <summary>Represents the number of microseconds in 1 minute. This field is constant.</summary>
  public const long MicrosecondsPerMinute;

  /// <summary>Represents the number of microseconds in 1 second. This field is constant.</summary>
  public const long MicrosecondsPerSecond;

  /// <summary>Represents the number of milliseconds in 1 day. This field is constant.</summary>
  public const long MillisecondsPerDay;

  /// <summary>Represents the number of milliseconds in 1 hour. This field is constant.</summary>
  public const long MillisecondsPerHour;

  /// <summary>Represents the number of milliseconds in 1 minute. This field is constant.</summary>
  public const long MillisecondsPerMinute;

  /// <summary>Represents the number of milliseconds in 1 second. This field is constant.</summary>
  public const long MillisecondsPerSecond;

  /// <summary>Represents the number of minutes in 1 day. This field is constant.</summary>
  public const long MinutesPerDay;

  /// <summary>Represents the number of minutes in 1 hour. This field is constant.</summary>
  public const long MinutesPerHour;

  /// <summary>Represents the minimum `System.TimeSpan` value. This field is read-only.</summary>
  public static TimeSpan MinValue;

  /// <summary>Represents the number of nanoseconds per tick. This field is constant.</summary>
  public const long NanosecondsPerTick;

  /// <summary>Represents the number of seconds in 1 day. This field is constant.</summary>
  public const long SecondsPerDay;

  /// <summary>Represents the number of seconds in 1 hour. This field is constant.</summary>
  public const long SecondsPerHour;

  /// <summary>Represents the number of seconds in 1 minute. This field is constant.</summary>
  public const long SecondsPerMinute;

  /// <summary>Represents the number of ticks in 1 day. This field is constant.</summary>
  public const long TicksPerDay;

  /// <summary>Represents the number of ticks in 1 hour. This field is constant.</summary>
  public const long TicksPerHour;

  /// <summary>Represents the number of ticks in 1 microsecond. This field is constant.</summary>
  public const long TicksPerMicrosecond;

  /// <summary>Represents the number of ticks in 1 millisecond. This field is constant.</summary>
  public const long TicksPerMillisecond;

  /// <summary>Represents the number of ticks in 1 minute. This field is constant.</summary>
  public const long TicksPerMinute;

  /// <summary>Represents the number of ticks in 1 second.</summary>
  public const long TicksPerSecond;

  /// <summary>Represents the zero `System.TimeSpan` value. This field is read-only.</summary>
  public static TimeSpan Zero;

  /// <summary>Gets the days component of the time interval represented by the current `System.TimeSpan` structure.</summary>
  /// <returns>The day component of this instance. The return value can be positive or negative.</returns>
  public int Days { get; }

  /// <summary>Gets the hours component of the time interval represented by the current `System.TimeSpan` structure.</summary>
  /// <returns>The hour component of the current `System.TimeSpan` structure. The return value ranges from -23 through 23.</returns>
  public int Hours { get; }

  /// <summary>Gets the microseconds component of the time interval represented by the current `System.TimeSpan` structure.</summary>
  public int Microseconds { get; }

  /// <summary>Gets the milliseconds component of the time interval represented by the current `System.TimeSpan` structure.</summary>
  /// <returns>The millisecond component of the current `System.TimeSpan` structure. The return value ranges from -999 through 999.</returns>
  public int Milliseconds { get; }

  /// <summary>Gets the minutes component of the time interval represented by the current `System.TimeSpan` structure.</summary>
  /// <returns>The minute component of the current `System.TimeSpan` structure. The return value ranges from -59 through 59.</returns>
  public int Minutes { get; }

  /// <summary>Gets the nanoseconds component of the time interval represented by the current `System.TimeSpan` structure.</summary>
  public int Nanoseconds { get; }

  /// <summary>Gets the seconds component of the time interval represented by the current `System.TimeSpan` structure.</summary>
  /// <returns>The second component of the current `System.TimeSpan` structure. The return value ranges from -59 through 59.</returns>
  public int Seconds { get; }

  /// <summary>Gets the number of ticks that represent the value of the current `System.TimeSpan` structure.</summary>
  /// <returns>The number of ticks contained in this instance.</returns>
  public long Ticks { get; }

  /// <summary>Gets the value of the current `System.TimeSpan` structure expressed in whole and fractional days.</summary>
  /// <returns>The total number of days represented by this instance.</returns>
  public double TotalDays { get; }

  /// <summary>Gets the value of the current `System.TimeSpan` structure expressed in whole and fractional hours.</summary>
  /// <returns>The total number of hours represented by this instance.</returns>
  public double TotalHours { get; }

  /// <summary>Gets the value of the current `System.TimeSpan` structure expressed in whole and fractional microseconds.</summary>
  public double TotalMicroseconds { get; }

  /// <summary>Gets the value of the current `System.TimeSpan` structure expressed in whole and fractional milliseconds.</summary>
  /// <returns>The total number of milliseconds represented by this instance.</returns>
  public double TotalMilliseconds { get; }

  /// <summary>Gets the value of the current `System.TimeSpan` structure expressed in whole and fractional minutes.</summary>
  /// <returns>The total number of minutes represented by this instance.</returns>
  public double TotalMinutes { get; }

  /// <summary>Gets the value of the current `System.TimeSpan` structure expressed in whole and fractional nanoseconds.</summary>
  public double TotalNanoseconds { get; }

  /// <summary>Gets the value of the current `System.TimeSpan` structure expressed in whole and fractional seconds.</summary>
  /// <returns>The total number of seconds represented by this instance.</returns>
  public double TotalSeconds { get; }

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of hours, minutes, and seconds.</summary>
  /// <param name="hours">Number of hours.</param>
  /// <param name="minutes">Number of minutes.</param>
  /// <param name="seconds">Number of seconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`.</exception>
  public TimeSpan(int hours, int minutes, int seconds);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of days, hours, minutes, and seconds.</summary>
  /// <param name="days">Number of days.</param>
  /// <param name="hours">Number of hours.</param>
  /// <param name="minutes">Number of minutes.</param>
  /// <param name="seconds">Number of seconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`.</exception>
  public TimeSpan(int days, int hours, int minutes, int seconds);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of days, hours, minutes, seconds, and milliseconds.</summary>
  /// <param name="days">Number of days.</param>
  /// <param name="hours">Number of hours.</param>
  /// <param name="minutes">Number of minutes.</param>
  /// <param name="seconds">Number of seconds.</param>
  /// <param name="milliseconds">Number of milliseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`.</exception>
  public TimeSpan(int days, int hours, int minutes, int seconds, int milliseconds);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of days, hours, minutes, seconds, milliseconds, and microseconds.</summary>
  /// <param name="days">Number of days.</param>
  /// <param name="hours">Number of hours.</param>
  /// <param name="minutes">Number of minutes.</param>
  /// <param name="seconds">Number of seconds.</param>
  /// <param name="milliseconds">Number of milliseconds.</param>
  /// <param name="microseconds">Number of microseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  public TimeSpan(int days, int hours, int minutes, int seconds, int milliseconds, int microseconds);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to the specified number of ticks.</summary>
  /// <param name="ticks">A time period expressed in 100-nanosecond units.</param>
  public TimeSpan(long ticks);

  /// <summary>Returns a new `System.TimeSpan` object whose value is the sum of the specified `System.TimeSpan` object and this instance.</summary>
  /// <param name="ts">The time interval to add.</param>
  /// <exception cref="T:System.OverflowException">The resulting `System.TimeSpan` is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`.</exception>
  /// <returns>A new object that represents the value of this instance plus the value of `ts`.</returns>
  public TimeSpan Add(TimeSpan ts);

  /// <summary>Compares two `System.TimeSpan` values and returns an integer that indicates whether the first value is shorter than, equal to, or longer than the second value.</summary>
  /// <param name="t1">The first time interval to compare.</param>
  /// <param name="t2">The second time interval to compare.</param>
  /// <returns>One of the following values. ``` Value`` Description```` -1```t1` is shorter than `t2`.```` 0```t1` is equal to `t2`.```` 1```t1` is longer than `t2`.```</returns>
  public static int Compare(TimeSpan t1, TimeSpan t2);

  /// <summary>Compares this instance to a specified object and returns an integer that indicates whether this instance is shorter than, equal to, or longer than the specified object.</summary>
  /// <param name="value">An object to compare, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`value` is not a `System.TimeSpan`.</exception>
  /// <returns>One of the following values. ``` Value`` Description```` -1`` This instance is shorter than `value`.```` 0`` This instance is equal to `value`.```` 1`` This instance is longer than `value`, or `value` is `null`.```</returns>
  public int CompareTo(object value);

  /// <summary>Compares this instance to a specified `System.TimeSpan` object and returns an integer that indicates whether this instance is shorter than, equal to, or longer than the `System.TimeSpan` object.</summary>
  /// <param name="value">An object to compare to this instance.</param>
  /// <returns>A signed number indicating the relative values of this instance and `value`. ``` Value`` Description```` A negative integer`` This instance is shorter than `value`.```` Zero`` This instance is equal to `value`.```` A positive integer`` This instance is longer than `value`.```</returns>
  public int CompareTo(TimeSpan value);

  /// <summary>Returns a new `System.TimeSpan` object whose value is the result of dividing this instance by the specified `divisor`.</summary>
  /// <param name="divisor">The divisor or value to be divided by.</param>
  /// <returns>A new object that represents the value of this instance divided by the value of `divisor`.</returns>
  public TimeSpan Divide(double divisor);

  /// <summary>Returns a new `System.Double` value that's the result of dividing this instance by `ts`.</summary>
  /// <param name="ts">The value to be divided by.</param>
  /// <returns>A new value that represents result of dividing this instance by the value of `ts`.</returns>
  public double Divide(TimeSpan ts);

  /// <summary>Returns a new `System.TimeSpan` object whose value is the absolute value of the current `System.TimeSpan` object.</summary>
  /// <exception cref="T:System.OverflowException">The value of this instance is `System.TimeSpan.MinValue`.</exception>
  /// <returns>A new object whose value is the absolute value of the current `System.TimeSpan` object.</returns>
  public TimeSpan Duration();

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="value">An object to compare with this instance.</param>
  /// <returns>`true` if `value` is a `System.TimeSpan` object that represents the same time interval as the current `System.TimeSpan` structure; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns a value indicating whether this instance is equal to a specified `System.TimeSpan` object.</summary>
  /// <param name="obj">An object to compare with this instance.</param>
  /// <returns>`true` if `obj` represents the same time interval as this instance; otherwise, `false`.</returns>
  public bool Equals(TimeSpan obj);

  /// <summary>Returns a value that indicates whether two specified instances of `System.TimeSpan` are equal.</summary>
  /// <param name="t1">The first time interval to compare.</param>
  /// <param name="t2">The second time interval to compare.</param>
  /// <returns>`true` if the values of `t1` and `t2` are equal; otherwise, `false`.</returns>
  public static bool Equals(TimeSpan t1, TimeSpan t2);

  /// <summary>Returns a `System.TimeSpan` that represents a specified number of days, where the specification is accurate to the nearest millisecond.</summary>
  /// <param name="value">A number of days, accurate to the nearest millisecond.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- `value` is `System.Double.PositiveInfinity`. -or- `value` is `System.Double.NegativeInfinity`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is equal to `System.Double.NaN`.</exception>
  /// <returns>An object that represents `value`.</returns>
  public static TimeSpan FromDays(double value);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of days.</summary>
  /// <param name="days">Number of days.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of days.</returns>
  public static TimeSpan FromDays(int days);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of days, hours, minutes, seconds, milliseconds, and microseconds.</summary>
  /// <param name="days">Number of days.</param>
  /// <param name="hours">Number of hours.</param>
  /// <param name="minutes">Number of minutes.</param>
  /// <param name="seconds">Number of seconds.</param>
  /// <param name="milliseconds">Number of milliseconds.</param>
  /// <param name="microseconds">Number of microseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of days, hours, minutes, seconds, milliseconds, and microseconds.</returns>
  public static TimeSpan FromDays(int days, int hours = 0, long minutes = 0, long seconds = 0, long milliseconds = 0, long microseconds = 0);

  /// <summary>Returns a `System.TimeSpan` that represents a specified number of hours, where the specification is accurate to the nearest millisecond.</summary>
  /// <param name="value">A number of hours accurate to the nearest millisecond.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- `value` is `System.Double.PositiveInfinity`. -or- `value` is `System.Double.NegativeInfinity`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is equal to `System.Double.NaN`.</exception>
  /// <returns>An object that represents `value`.</returns>
  public static TimeSpan FromHours(double value);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of hours.</summary>
  /// <param name="hours">Number of hours.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of hours.</returns>
  public static TimeSpan FromHours(int hours);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of hours, minutes, seconds, milliseconds, and microseconds.</summary>
  /// <param name="hours">Number of hours.</param>
  /// <param name="minutes">Number of minutes.</param>
  /// <param name="seconds">Number of seconds.</param>
  /// <param name="milliseconds">Number of milliseconds.</param>
  /// <param name="microseconds">Number of microseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of hours, minutes, seconds, milliseconds, and microseconds.</returns>
  public static TimeSpan FromHours(int hours, long minutes = 0, long seconds = 0, long milliseconds = 0, long microseconds = 0);

  /// <summary>Returns a `System.TimeSpan` that represents a specified number of microseconds.</summary>
  /// <param name="value">A number of microseconds.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- `value` is `System.Double.PositiveInfinity` -or- `value` is `System.Double.NegativeInfinity`</exception>
  /// <exception cref="T:System.ArgumentException">`value` is equal to `System.Double.NaN`.</exception>
  /// <returns>An object that represents `value`.</returns>
  public static TimeSpan FromMicroseconds(double value);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of microseconds.</summary>
  /// <param name="microseconds">Number of microseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of microseconds.</returns>
  public static TimeSpan FromMicroseconds(long microseconds);

  /// <summary>Returns a `System.TimeSpan` that represents a specified number of milliseconds.</summary>
  /// <param name="value">A number of milliseconds.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- `value` is `System.Double.PositiveInfinity`. -or- `value` is `System.Double.NegativeInfinity`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is equal to `System.Double.NaN`.</exception>
  /// <returns>An object that represents `value`.</returns>
  public static TimeSpan FromMilliseconds(double value);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of milliseconds.</summary>
  /// <param name="milliseconds">The number of milliseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified milliseconds specifies a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of milliseconds.</returns>
  public static TimeSpan FromMilliseconds(long milliseconds);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of milliseconds, and microseconds.</summary>
  /// <param name="milliseconds">Number of milliseconds.</param>
  /// <param name="microseconds">Number of microseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of milliseconds, and microseconds.</returns>
  public static TimeSpan FromMilliseconds(long milliseconds, long microseconds);

  /// <summary>Returns a `System.TimeSpan` that represents a specified number of minutes, where the specification is accurate to the nearest millisecond.</summary>
  /// <param name="value">A number of minutes, accurate to the nearest millisecond.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- `value` is `System.Double.PositiveInfinity`. -or- `value` is `System.Double.NegativeInfinity`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is equal to `System.Double.NaN`.</exception>
  /// <returns>An object that represents `value`.</returns>
  public static TimeSpan FromMinutes(double value);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of minutes.</summary>
  /// <param name="minutes">Number of minutes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of minutes.</returns>
  public static TimeSpan FromMinutes(long minutes);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of minutes, seconds, milliseconds, and microseconds.</summary>
  /// <param name="minutes">Number of minutes.</param>
  /// <param name="seconds">Number of seconds.</param>
  /// <param name="milliseconds">Number of milliseconds.</param>
  /// <param name="microseconds">Number of microseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of minutes, seconds, milliseconds, and microseconds.</returns>
  public static TimeSpan FromMinutes(long minutes, long seconds = 0, long milliseconds = 0, long microseconds = 0);

  /// <summary>Returns a `System.TimeSpan` that represents a specified number of seconds, where the specification is accurate to the nearest millisecond.</summary>
  /// <param name="value">A number of seconds, accurate to the nearest millisecond.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- `value` is `System.Double.PositiveInfinity`. -or- `value` is `System.Double.NegativeInfinity`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is equal to `System.Double.NaN`.</exception>
  /// <returns>An object that represents `value`.</returns>
  public static TimeSpan FromSeconds(double value);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of seconds.</summary>
  /// <param name="seconds">Number of seconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`.</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of seconds.</returns>
  public static TimeSpan FromSeconds(long seconds);

  /// <summary>Initializes a new instance of the `System.TimeSpan` structure to a specified number of seconds, milliseconds, and microseconds.</summary>
  /// <param name="seconds">Number of seconds.</param>
  /// <param name="milliseconds">Number of milliseconds.</param>
  /// <param name="microseconds">Number of microseconds.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameters specify a `System.TimeSpan` value less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`.</exception>
  /// <returns>Returns a `System.TimeSpan` that represents a specified number of seconds, milliseconds, and microseconds.</returns>
  public static TimeSpan FromSeconds(long seconds, long milliseconds = 0, long microseconds = 0);

  /// <summary>Returns a `System.TimeSpan` that represents a specified time, where the specification is in units of ticks.</summary>
  /// <param name="value">A number of ticks that represent a time.</param>
  /// <returns>An object that represents `value`.</returns>
  public static TimeSpan FromTicks(long value);

  /// <summary>Returns a hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns a new `System.TimeSpan` object which value is the result of multiplication of this instance and the specified `factor`.</summary>
  /// <param name="factor">The value to be multiplied by.</param>
  /// <returns>A new object that represents the value of this instance multiplied by the value of `factor`.</returns>
  public TimeSpan Multiply(double factor);

  /// <summary>Returns a new `System.TimeSpan` object whose value is the negated value of this instance.</summary>
  /// <exception cref="T:System.OverflowException">The negated value of this instance cannot be represented by a `System.TimeSpan`; that is, the value of this instance is `System.TimeSpan.MinValue`.</exception>
  /// <returns>A new object with the same numeric value as this instance, but with the opposite sign.</returns>
  public TimeSpan Negate();

  /// <summary>Converts the span representation of a time interval to its `System.TimeSpan` equivalent by using the specified culture-specific format information.</summary>
  /// <param name="input">A span containing the characters that represent the time interval to convert.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <returns>A time interval that corresponds to `input`, as specified by `formatProvider`.</returns>
  public static TimeSpan Parse(ReadOnlySpan<char> input, IFormatProvider formatProvider = default);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent.</summary>
  /// <param name="s">A string that specifies the time interval to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` has an invalid format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- At least one of the days, hours, minutes, or seconds components is outside its valid range.</exception>
  /// <returns>A time interval that corresponds to `s`.</returns>
  public static TimeSpan Parse(string s);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent by using the specified culture-specific format information.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` has an invalid format.</exception>
  /// <exception cref="T:System.OverflowException">`input` represents a number that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- At least one of the days, hours, minutes, or seconds components in `input` is outside its valid range.</exception>
  /// <returns>A time interval that corresponds to `input`, as specified by `formatProvider`.</returns>
  public static TimeSpan Parse(string input, IFormatProvider formatProvider);

  /// <summary>Converts the char span of a time interval to its `System.TimeSpan` equivalent by using the specified format and culture-specific format information. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A span that specifies the time interval to convert.</param>
  /// <param name="format">A standard or custom format string that defines the required format of `input`.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information.</param>
  /// <param name="styles">A bitwise combination of enumeration values that defines the style elements that may be present in `input`.</param>
  /// <returns>A time interval that corresponds to `input`, as specified by `format` and `formatProvider`.</returns>
  public static TimeSpan ParseExact(ReadOnlySpan<char> input, ReadOnlySpan<char> format, IFormatProvider formatProvider, TimeSpanStyles styles = 0);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent by using the specified formats, culture-specific format information, and styles. The format of the string representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A span that specifies the time interval to convert.</param>
  /// <param name="formats">An array of standard or custom format strings that define the required format of `input`.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information.</param>
  /// <param name="styles">A bitwise combination of enumeration values that defines the style elements that may be present in input.</param>
  /// <returns>A time interval that corresponds to `input`, as specified by `formats`, `formatProvider`, and `styles`.</returns>
  public static TimeSpan ParseExact(ReadOnlySpan<char> input, string[] formats, IFormatProvider formatProvider, TimeSpanStyles styles = 0);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent by using the specified format and culture-specific format information. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="format">A standard or custom format string that defines the required format of `input`.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` has an invalid format.</exception>
  /// <exception cref="T:System.OverflowException">`input` represents a number that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- At least one of the days, hours, minutes, or seconds components in `input` is outside its valid range.</exception>
  /// <returns>A time interval that corresponds to `input`, as specified by `format` and `formatProvider`.</returns>
  public static TimeSpan ParseExact(string input, string format, IFormatProvider formatProvider);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent by using the specified format, culture-specific format information, and styles. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="format">A standard or custom format string that defines the required format of `input`.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information.</param>
  /// <param name="styles">A bitwise combination of enumeration values that defines the style elements that may be present in `input`.</param>
  /// <exception cref="T:System.ArgumentException">`styles` is an invalid `System.Globalization.TimeSpanStyles` value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` has an invalid format.</exception>
  /// <exception cref="T:System.OverflowException">`input` represents a number that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- At least one of the days, hours, minutes, or seconds components in `input` is outside its valid range.</exception>
  /// <returns>A time interval that corresponds to `input`, as specified by `format`, `formatProvider`, and `styles`.</returns>
  public static TimeSpan ParseExact(string input, string format, IFormatProvider formatProvider, TimeSpanStyles styles);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent by using the specified array of format strings and culture-specific format information. The format of the string representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="formats">An array of standard or custom format strings that defines the required format of `input`.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` has an invalid format.</exception>
  /// <exception cref="T:System.OverflowException">`input` represents a number that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- At least one of the days, hours, minutes, or seconds components in `input` is outside its valid range.</exception>
  /// <returns>A time interval that corresponds to `input`, as specified by `formats` and `formatProvider`.</returns>
  public static TimeSpan ParseExact(string input, string[] formats, IFormatProvider formatProvider);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent by using the specified formats, culture-specific format information, and styles. The format of the string representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="formats">An array of standard or custom format strings that define the required format of `input`.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information.</param>
  /// <param name="styles">A bitwise combination of enumeration values that defines the style elements that may be present in input.</param>
  /// <exception cref="T:System.ArgumentException">`styles` is an invalid `System.Globalization.TimeSpanStyles` value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` has an invalid format.</exception>
  /// <exception cref="T:System.OverflowException">`input` represents a number that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`. -or- At least one of the days, hours, minutes, or seconds components in `input` is outside its valid range.</exception>
  /// <returns>A time interval that corresponds to `input`, as specified by `formats`, `formatProvider`, and `styles`.</returns>
  public static TimeSpan ParseExact(string input, string[] formats, IFormatProvider formatProvider, TimeSpanStyles styles);

  /// <summary>Returns a new `System.TimeSpan` object whose value is the difference between the specified `System.TimeSpan` object and this instance.</summary>
  /// <param name="ts">The time interval to be subtracted.</param>
  /// <exception cref="T:System.OverflowException">The return value is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`.</exception>
  /// <returns>A new time interval whose value is the result of the value of this instance minus the value of `ts`.</returns>
  public TimeSpan Subtract(TimeSpan ts);

  /// <summary>Converts the value of the current `System.TimeSpan` object to its equivalent string representation.</summary>
  /// <returns>The string representation of the current `System.TimeSpan` value.</returns>
  public string ToString();

  /// <summary>Converts the value of the current `System.TimeSpan` object to its equivalent string representation by using the specified format.</summary>
  /// <param name="format">A standard or custom `System.TimeSpan` format string.</param>
  /// <exception cref="T:System.FormatException">The `format` parameter is not recognized or is not supported.</exception>
  /// <returns>The string representation of the current `System.TimeSpan` value in the format specified by the `format` parameter.</returns>
  public string ToString(string format);

  /// <summary>Converts the value of the current `System.TimeSpan` object to its equivalent string representation by using the specified format and culture-specific formatting information.</summary>
  /// <param name="format">A standard or custom `System.TimeSpan` format string.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">The `format` parameter is not recognized or is not supported.</exception>
  /// <returns>The string representation of the current `System.TimeSpan` value, as specified by `format` and `formatProvider`.</returns>
  public string ToString(string format, IFormatProvider formatProvider);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider formatProvider = default);

  /// <summary>Tries to format the value of the current timespan number instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the charactes that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="formatProvider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider formatProvider = default);

  /// <summary>Converts the span representation of a time interval to its `System.TimeSpan` equivalent by using the specified culture-specific formatting information, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="input">A span containing the characters representing the time interval to convert.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`. This operation returns `false` if the `input` parameter is `null` or `System.String.Empty`, has an invalid format, represents a time interval that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`, or has at least one days, hours, minutes, or seconds component outside its valid range.</returns>
  public static bool TryParse(ReadOnlySpan<char> input, IFormatProvider formatProvider, out TimeSpan result);

  /// <summary>Converts the span representation of a time interval to its `System.TimeSpan` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing the time interval to convert.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `s`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`. This operation returns `false` if the `s` parameter is `null` or `System.String.Empty`, has an invalid format, represents a time interval that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`, or has at least one days, hours, minutes, or seconds component outside its valid range.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out TimeSpan result);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent by using the specified culture-specific formatting information, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`. This operation returns `false` if the `input` parameter is `null` or `System.String.Empty`, has an invalid format, represents a time interval that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`, or has at least one days, hours, minutes, or seconds component outside its valid range.</returns>
  public static bool TryParse(string input, IFormatProvider formatProvider, out TimeSpan result);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string that specifies the time interval to convert.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `s`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`. This operation returns `false` if the `s` parameter is `null` or `System.String.Empty`, has an invalid format, represents a time interval that is less than `System.TimeSpan.MinValue` or greater than `System.TimeSpan.MaxValue`, or has at least one days, hours, minutes, or seconds component outside its valid range.</returns>
  public static bool TryParse(string s, out TimeSpan result);

  /// <summary>Converts the specified span representation of a time interval to its `System.TimeSpan` equivalent by using the specified format, culture-specific format information, and styles, and returns a value that indicates whether the conversion succeeded. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A span containing the characters that represent a time interval to convert.</param>
  /// <param name="format">A span containing the charactes that represent a standard or custom format string that defines the acceptable format of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <param name="styles">One or more enumeration values that indicate the style of `input`.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> input, ReadOnlySpan<char> format, IFormatProvider formatProvider, TimeSpanStyles styles, out TimeSpan result);

  /// <summary>Converts the specified span representation of a time interval to its `System.TimeSpan` equivalent by using the specified format and culture-specific format information. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A span containing the characters that represent a time interval to convert.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> input, ReadOnlySpan<char> format, IFormatProvider formatProvider, out TimeSpan result);

  /// <summary>Converts the specified span representation of a time interval to its `System.TimeSpan` equivalent by using the specified formats, culture-specific format information and styles. The format of the string representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A span containing the characters that represent a time interval to convert.</param>
  /// <param name="formats">An array of standard or custom format strings that define the acceptable formats of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <param name="styles">One or more enumeration values that indicate the style of `input`.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> input, string[] formats, IFormatProvider formatProvider, TimeSpanStyles styles, out TimeSpan result);

  /// <summary>Converts the specified span representation of a time interval to its `System.TimeSpan` equivalent by using the specified formats and culture-specific format information. The format of the string representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A span containing the characters that represent a time interval to convert.</param>
  /// <param name="formats">An array of standard or custom format strings that define the acceptable formats of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> input, string[] formats, IFormatProvider formatProvider, out TimeSpan result);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent by using the specified format, culture-specific format information and styles. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="format">A standard or custom format string that defines the required format of `input`.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information.</param>
  /// <param name="styles">One or more enumeration values that indicate the style of `input`.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string input, string format, IFormatProvider formatProvider, TimeSpanStyles styles, out TimeSpan result);

  /// <summary>Converts the string representation of a time interval to its `System.TimeSpan` equivalent by using the specified format and culture-specific format information. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="format">A standard or custom format string that defines the required format of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string input, string format, IFormatProvider formatProvider, out TimeSpan result);

  /// <summary>Converts the specified string representation of a time interval to its `System.TimeSpan` equivalent by using the specified formats, culture-specific format information and styles. The format of the string representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="formats">An array of standard or custom format strings that define the acceptable formats of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <param name="styles">One or more enumeration values that indicate the style of `input`.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string input, string[] formats, IFormatProvider formatProvider, TimeSpanStyles styles, out TimeSpan result);

  /// <summary>Converts the specified string representation of a time interval to its `System.TimeSpan` equivalent by using the specified formats and culture-specific format information. The format of the string representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A string that specifies the time interval to convert.</param>
  /// <param name="formats">An array of standard or custom format strings that define the acceptable formats of `input`.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information.</param>
  /// <param name="result">When this method returns, contains an object that represents the time interval specified by `input`, or `System.TimeSpan.Zero` if the conversion failed. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `input` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string input, string[] formats, IFormatProvider formatProvider, out TimeSpan result);
}
