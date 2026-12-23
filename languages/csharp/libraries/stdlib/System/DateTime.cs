using System;

/// <summary>Represents an instant in time, typically expressed as a date and time of day.</summary>
public struct DateTime {

  /// <summary>Represents the largest possible value of `System.DateTime`. This field is read-only.</summary>
  public static DateTime MaxValue;

  /// <summary>Represents the smallest possible value of `System.DateTime`. This field is read-only.</summary>
  public static DateTime MinValue;

  /// <summary>The value of this constant is equivalent to 00:00:00.0000000 UTC, January 1, 1970, in the Gregorian calendar. `System.DateTime.UnixEpoch` defines the point in time when Unix time is equal to 0.</summary>
  public static DateTime UnixEpoch;

  /// <summary>Gets the date component of this instance.</summary>
  /// <returns>A new object with the same date as this instance, and the time value set to 12:00:00 midnight (00:00:00).</returns>
  public DateTime Date { get; }

  /// <summary>Gets the day of the month represented by this instance.</summary>
  /// <returns>The day component, expressed as a value between 1 and 31.</returns>
  public int Day { get; }

  /// <summary>Gets the day of the week represented by this instance.</summary>
  /// <returns>An enumerated constant that indicates the day of the week of this `System.DateTime` value.</returns>
  public DayOfWeek DayOfWeek { get; }

  /// <summary>Gets the day of the year represented by this instance.</summary>
  /// <returns>The day of the year, expressed as a value between 1 and 366.</returns>
  public int DayOfYear { get; }

  /// <summary>Gets the hour component of the date represented by this instance.</summary>
  /// <returns>The hour component, expressed as a value between 0 and 23.</returns>
  public int Hour { get; }

  /// <summary>Gets a value that indicates whether the time represented by this instance is based on local time, Coordinated Universal Time (UTC), or neither.</summary>
  /// <returns>One of the enumeration values that indicates what the current time represents. The default is `System.DateTimeKind.Unspecified`.</returns>
  public DateTimeKind Kind { get; }

  /// <summary>The microseconds component, expressed as a value between 0 and 999.</summary>
  public int Microsecond { get; }

  /// <summary>Gets the milliseconds component of the date represented by this instance.</summary>
  /// <returns>The milliseconds component, expressed as a value between 0 and 999.</returns>
  public int Millisecond { get; }

  /// <summary>Gets the minute component of the date represented by this instance.</summary>
  /// <returns>The minute component, expressed as a value between 0 and 59.</returns>
  public int Minute { get; }

  /// <summary>Gets the month component of the date represented by this instance.</summary>
  /// <returns>The month component, expressed as a value between 1 and 12.</returns>
  public int Month { get; }

  /// <summary>The nanoseconds component, expressed as a value between 0 and 900 (in increments of 100 nanoseconds).</summary>
  public int Nanosecond { get; }

  /// <summary>Gets a `System.DateTime` object that is set to the current date and time on this computer, expressed as the local time.</summary>
  /// <returns>An object whose value is the current local date and time.</returns>
  public static DateTime Now { get; }

  /// <summary>Gets the seconds component of the date represented by this instance.</summary>
  /// <returns>The seconds component, expressed as a value between 0 and 59.</returns>
  public int Second { get; }

  /// <summary>Gets the number of ticks that represent the date and time of this instance.</summary>
  /// <returns>The number of ticks that represent the date and time of this instance. The value is between `DateTime.MinValue.Ticks` and `DateTime.MaxValue.Ticks`.</returns>
  public long Ticks { get; }

  /// <summary>Gets the time of day for this instance.</summary>
  /// <returns>A time interval that represents the fraction of the day that has elapsed since midnight.</returns>
  public TimeSpan TimeOfDay { get; }

  /// <summary>Gets the current date.</summary>
  /// <returns>An object that is set to today's date, with the time component set to 00:00:00.</returns>
  public static DateTime Today { get; }

  /// <summary>Gets a `System.DateTime` object that is set to the current date and time on this computer, expressed as the Coordinated Universal Time (UTC).</summary>
  /// <returns>An object whose value is the current UTC date and time.</returns>
  public static DateTime UtcNow { get; }

  /// <summary>Gets the year component of the date represented by this instance.</summary>
  /// <returns>The year, between 1 and 9999.</returns>
  public int Year { get; }

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified `System.DateOnly` and `System.TimeOnly`. The new instance will have the `System.DateTimeKind.Unspecified` kind.</summary>
  /// <param name="date">The date part.</param>
  /// <param name="time">The time part.</param>
  public DateTime(DateOnly date, TimeOnly time);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified `System.DateOnly` and `System.TimeOnly` and respecting the specified `System.DateTimeKind`.</summary>
  /// <param name="date">The date part.</param>
  /// <param name="time">The time part.</param>
  /// <param name="kind">One of the enumeration values that indicates whether `date` and `time` specify a local time, Coordinated Universal Time (UTC), or neither.</param>
  public DateTime(DateOnly date, TimeOnly time, DateTimeKind kind);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, and day.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999. -or- `month` is less than 1 or greater than 12. -or- `day` is less than 1 or greater than the number of days in `month`.</exception>
  public DateTime(int year, int month, int day);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, and day for the specified calendar.</summary>
  /// <param name="year">The year (1 through the number of years in `calendar`).</param>
  /// <param name="month">The month (1 through the number of months in `calendar`).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="calendar">The calendar that is used to interpret `year`, `month`, and `day`.</param>
  /// <exception cref="T:System.ArgumentNullException">`calendar` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is not in the range supported by `calendar`. -or- `month` is less than 1 or greater than the number of months in `calendar`. -or- `day` is less than 1 or greater than the number of days in `month`.</exception>
  public DateTime(int year, int month, int day, Calendar calendar);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, and second.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999. -or- `month` is less than 1 or greater than 12. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, second, and Coordinated Universal Time (UTC) or local time.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="kind">One of the enumeration values that indicates whether `year`, `month`, `day`, `hour`, `minute` and `second` specify a local time, Coordinated Universal Time (UTC), or neither.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999. -or- `month` is less than 1 or greater than 12. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59.</exception>
  /// <exception cref="T:System.ArgumentException">`kind` is not one of the `System.DateTimeKind` values.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, DateTimeKind kind);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, and second for the specified calendar.</summary>
  /// <param name="year">The year (1 through the number of years in `calendar`).</param>
  /// <param name="month">The month (1 through the number of months in `calendar`).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="calendar">The calendar that is used to interpret `year`, `month`, and `day`.</param>
  /// <exception cref="T:System.ArgumentNullException">`calendar` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is not in the range supported by `calendar`. -or- `month` is less than 1 or greater than the number of months in `calendar`. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23 -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, Calendar calendar);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, second, and millisecond.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999. -or- `month` is less than 1 or greater than 12. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, int millisecond);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, second, millisecond, and Coordinated Universal Time (UTC) or local time.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="kind">One of the enumeration values that indicates whether `year`, `month`, `day`, `hour`, `minute`, `second`, and `millisecond` specify a local time, Coordinated Universal Time (UTC), or neither.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999. -or- `month` is less than 1 or greater than 12. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999.</exception>
  /// <exception cref="T:System.ArgumentException">`kind` is not one of the `System.DateTimeKind` values.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, DateTimeKind kind);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, second, and millisecond for the specified calendar.</summary>
  /// <param name="year">The year (1 through the number of years in `calendar`).</param>
  /// <param name="month">The month (1 through the number of months in `calendar`).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="calendar">The calendar that is used to interpret `year`, `month`, and `day`.</param>
  /// <exception cref="T:System.ArgumentNullException">`calendar` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is not in the range supported by `calendar`. -or- `month` is less than 1 or greater than the number of months in `calendar`. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, Calendar calendar);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, second, millisecond, and Coordinated Universal Time (UTC) or local time for the specified calendar.</summary>
  /// <param name="year">The year (1 through the number of years in `calendar`).</param>
  /// <param name="month">The month (1 through the number of months in `calendar`).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="calendar">The calendar that is used to interpret `year`, `month`, and `day`.</param>
  /// <param name="kind">One of the enumeration values that indicates whether `year`, `month`, `day`, `hour`, `minute`, `second`, and `millisecond` specify a local time, Coordinated Universal Time (UTC), or neither.</param>
  /// <exception cref="T:System.ArgumentNullException">`calendar` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is not in the range supported by `calendar`. -or- `month` is less than 1 or greater than the number of months in `calendar`. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999.</exception>
  /// <exception cref="T:System.ArgumentException">`kind` is not one of the `System.DateTimeKind` values.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, Calendar calendar, DateTimeKind kind);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, second, millisecond, and Coordinated Universal Time (UTC) or local time for the specified calendar.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="microsecond">The microseconds (0 through 999).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999. -or- `month` is less than 1 or greater than 12. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999. -or- `microsecond` is less than 0 or greater than 999.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int microsecond);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, second, millisecond, and Coordinated Universal Time (UTC) or local time for the specified calendar.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="microsecond">The microseconds (0 through 999).</param>
  /// <param name="kind">One of the enumeration values that indicates whether `year`, `month`, `day`, `hour`, `minute`, `second`, and `millisecond` specify a local time, Coordinated Universal Time (UTC), or neither.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999. -or- `month` is less than 1 or greater than 12. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999. -or- `microsecond` is less than 0 or greater than 999.</exception>
  /// <exception cref="T:System.ArgumentException">`kind` is not one of the `System.DateTimeKind` values.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int microsecond, DateTimeKind kind);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, second, millisecond, and Coordinated Universal Time (UTC) or local time for the specified calendar.</summary>
  /// <param name="year">The year (1 through the number of years in `calendar`).</param>
  /// <param name="month">The month (1 through the number of months in `calendar`).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="microsecond">The microseconds (0 through 999).</param>
  /// <param name="calendar">The calendar that is used to interpret `year`, `month`, and `day`.</param>
  /// <exception cref="T:System.ArgumentNullException">`calendar` is `null`</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is not in the range supported by `calendar`. -or- `month` is less than 1 or greater than the number of months in `calendar`. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999. -or- `microsecond` is less than 0 or greater than 999.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int microsecond, Calendar calendar);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to the specified year, month, day, hour, minute, second, millisecond, and Coordinated Universal Time (UTC) or local time for the specified calendar.</summary>
  /// <param name="year">The year (1 through the number of years in `calendar`).</param>
  /// <param name="month">The month (1 through the number of months in `calendar`).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="microsecond">The microseconds (0 through 999).</param>
  /// <param name="calendar">The calendar that is used to interpret `year`, `month`, and `day`.</param>
  /// <param name="kind">One of the enumeration values that indicates whether `year`, `month`, `day`, `hour`, `minute`, `second`, and `millisecond` specify a local time, Coordinated Universal Time (UTC), or neither.</param>
  /// <exception cref="T:System.ArgumentNullException">`calendar` is `null`</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is not in the range supported by `calendar`. -or- `month` is less than 1 or greater than the number of months in `calendar`. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999. -or- `microsecond` is less than 0 or greater than 999.</exception>
  /// <exception cref="T:System.ArgumentException">`kind` is not one of the `System.DateTimeKind` values.</exception>
  public DateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int microsecond, Calendar calendar, DateTimeKind kind);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to a specified number of ticks.</summary>
  /// <param name="ticks">A date and time expressed in the number of 100-nanosecond intervals that have elapsed since January 1, 0001 at 00:00:00.000 in the Gregorian calendar.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ticks` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  public DateTime(long ticks);

  /// <summary>Initializes a new instance of the `System.DateTime` structure to a specified number of ticks and to Coordinated Universal Time (UTC) or local time.</summary>
  /// <param name="ticks">A date and time expressed in the number of 100-nanosecond intervals that have elapsed since January 1, 0001 at 00:00:00.000 in the Gregorian calendar.</param>
  /// <param name="kind">One of the enumeration values that indicates whether `ticks` specifies a local time, Coordinated Universal Time (UTC), or neither.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ticks` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentException">`kind` is not one of the `System.DateTimeKind` values.</exception>
  public DateTime(long ticks, DateTimeKind kind);

  /// <summary>Returns a new `System.DateTime` that adds the value of the specified `System.TimeSpan` to the value of this instance.</summary>
  /// <param name="value">A positive or negative time interval.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and the time interval represented by `value`.</returns>
  public DateTime Add(TimeSpan value);

  /// <summary>Returns a new `System.DateTime` that adds the specified number of days to the value of this instance.</summary>
  /// <param name="value">A number of whole and fractional days. The `value` parameter can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and the number of days represented by `value`.</returns>
  public DateTime AddDays(double value);

  /// <summary>Returns a new `System.DateTime` that adds the specified number of hours to the value of this instance.</summary>
  /// <param name="value">A number of whole and fractional hours. The `value` parameter can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and the number of hours represented by `value`.</returns>
  public DateTime AddHours(double value);

  /// <summary>Returns a new `System.DateTime` that adds the specified number of microseconds to the value of this instance.</summary>
  /// <param name="value">A number of whole and fractional microseconds. The `value` parameter can be negative or positive. Note that this value is rounded to the nearest integer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and the number of microseconds represented by `value`.</returns>
  public DateTime AddMicroseconds(double value);

  /// <summary>Returns a new `System.DateTime` that adds the specified number of milliseconds to the value of this instance.</summary>
  /// <param name="value">A number of whole and fractional milliseconds. The `value` parameter can be negative or positive. Note that this value is rounded to the nearest integer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and the number of milliseconds represented by `value`.</returns>
  public DateTime AddMilliseconds(double value);

  /// <summary>Returns a new `System.DateTime` that adds the specified number of minutes to the value of this instance.</summary>
  /// <param name="value">A number of whole and fractional minutes. The `value` parameter can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and the number of minutes represented by `value`.</returns>
  public DateTime AddMinutes(double value);

  /// <summary>Returns a new `System.DateTime` that adds the specified number of months to the value of this instance.</summary>
  /// <param name="months">A number of months. The `months` parameter can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`. -or- `months` is less than -120,000 or greater than 120,000.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and `months`.</returns>
  public DateTime AddMonths(int months);

  /// <summary>Returns a new `System.DateTime` that adds the specified number of seconds to the value of this instance.</summary>
  /// <param name="value">A number of whole and fractional seconds. The `value` parameter can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and the number of seconds represented by `value`.</returns>
  public DateTime AddSeconds(double value);

  /// <summary>Returns a new `System.DateTime` that adds the specified number of ticks to the value of this instance.</summary>
  /// <param name="value">A number of 100-nanosecond ticks. The `value` parameter can be positive or negative.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and the time represented by `value`.</returns>
  public DateTime AddTicks(long value);

  /// <summary>Returns a new `System.DateTime` that adds the specified number of years to the value of this instance.</summary>
  /// <param name="value">A number of years. The `value` parameter can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` or the resulting `System.DateTime` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by this instance and the number of years represented by `value`.</returns>
  public DateTime AddYears(int value);

  /// <summary>Compares two instances of `System.DateTime` and returns an integer that indicates whether the first instance is earlier than, the same as, or later than the second instance.</summary>
  /// <param name="t1">The first object to compare.</param>
  /// <param name="t2">The second object to compare.</param>
  /// <returns>A signed number indicating the relative values of `t1` and `t2`. ``` Value Type`` Condition```` Less than zero```t1` is earlier than `t2`.```` Zero```t1` is the same as `t2`.```` Greater than zero```t1` is later than `t2`.```</returns>
  public static int Compare(DateTime t1, DateTime t2);

  /// <summary>Compares the value of this instance to a specified `System.DateTime` value and returns an integer that indicates whether this instance is earlier than, the same as, or later than the specified `System.DateTime` value.</summary>
  /// <param name="value">The object to compare to the current instance.</param>
  /// <returns>A signed number indicating the relative values of this instance and the `value` parameter. ``` Value`` Description```` Less than zero`` This instance is earlier than `value`.```` Zero`` This instance is the same as `value`.```` Greater than zero`` This instance is later than `value`.```</returns>
  public int CompareTo(DateTime value);

  /// <summary>Compares the value of this instance to a specified object that contains a specified `System.DateTime` value, and returns an integer that indicates whether this instance is earlier than, the same as, or later than the specified `System.DateTime` value.</summary>
  /// <param name="value">A boxed object to compare, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`value` is not a `System.DateTime`.</exception>
  /// <returns>A signed number indicating the relative values of this instance and `value`. ``` Value`` Description```` Less than zero`` This instance is earlier than `value`.```` Zero`` This instance is the same as `value`.```` Greater than zero`` This instance is later than `value`, or `value` is `null`.```</returns>
  public int CompareTo(object value);

  /// <summary>Returns the number of days in the specified month and year.</summary>
  /// <param name="year">The year.</param>
  /// <param name="month">The month (a number ranging from 1 to 12).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`month` is less than 1 or greater than 12. -or- `year` is less than 1 or greater than 9999.</exception>
  /// <returns>The number of days in `month` for the specified `year`. For example, if `month` equals 2 for February, the return value is 28 or 29 depending upon whether `year` is a leap year.</returns>
  public static int DaysInMonth(int year, int month);

  /// <summary>Deconstructs this `System.DateTime` instance by `System.DateOnly` and `System.TimeOnly`.</summary>
  /// <param name="date">When this method returns, represents the `System.DateOnly` value of this `System.DateTime` instance.</param>
  /// <param name="time">When this method returns, represents the `System.TimeOnly` value of this `System.DateTime` instance.</param>
  public void Deconstruct(out DateOnly date, out TimeOnly time);

  /// <summary>Deconstructs this `System.DateOnly` instance by `System.DateTime.Year`, `System.DateTime.Month`, and `System.DateTime.Day`.</summary>
  /// <param name="year">When this method returns, represents the `System.DateTime.Year` value of this `System.DateTime` instance.</param>
  /// <param name="month">When this method returns, represents the `System.DateTime.Month` value of this `System.DateTime` instance.</param>
  /// <param name="day">When this method returns, represents the `System.DateTime.Day` value of this `System.DateTime` instance.</param>
  public void Deconstruct(out int year, out int month, out int day);

  /// <summary>Returns a value indicating whether the value of this instance is equal to the value of the specified `System.DateTime` instance.</summary>
  /// <param name="value">The object to compare to this instance.</param>
  /// <returns>`true` if the `value` parameter equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(DateTime value);

  /// <summary>Returns a value indicating whether two `System.DateTime` instances have the same date and time value.</summary>
  /// <param name="t1">The first object to compare.</param>
  /// <param name="t2">The second object to compare.</param>
  /// <returns>`true` if the two values are equal; otherwise, `false`.</returns>
  public static bool Equals(DateTime t1, DateTime t2);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="value">The object to compare to this instance.</param>
  /// <returns>`true` if `value` is an instance of `System.DateTime` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Deserializes a 64-bit binary value and recreates an original serialized `System.DateTime` object.</summary>
  /// <param name="dateData">A 64-bit signed integer that encodes the `System.DateTime.Kind` property in a 2-bit field and the `System.DateTime.Ticks` property in a 62-bit field.</param>
  /// <exception cref="T:System.ArgumentException">`dateData` is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object that is equivalent to the `System.DateTime` object that was serialized by the `System.DateTime.ToBinary` method.</returns>
  public static DateTime FromBinary(long dateData);

  /// <summary>Converts the specified Windows file time to an equivalent local time.</summary>
  /// <param name="fileTime">A Windows file time expressed in ticks.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileTime` is less than 0 or represents a time greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object that represents the local time equivalent of the date and time represented by the `fileTime` parameter.</returns>
  public static DateTime FromFileTime(long fileTime);

  /// <summary>Converts the specified Windows file time to an equivalent UTC time.</summary>
  /// <param name="fileTime">A Windows file time expressed in ticks.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileTime` is less than 0 or represents a time greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object that represents the UTC time equivalent of the date and time represented by the `fileTime` parameter.</returns>
  public static DateTime FromFileTimeUtc(long fileTime);

  /// <summary>Returns a `System.DateTime` equivalent to the specified OLE Automation Date.</summary>
  /// <param name="d">An OLE Automation Date value.</param>
  /// <exception cref="T:System.ArgumentException">The date is not a valid OLE Automation Date value.</exception>
  /// <returns>An object that represents the same date and time as `d`.</returns>
  public static DateTime FromOADate(double d);

  /// <summary>Converts the value of this instance to all the string representations supported by the standard date and time format specifiers.</summary>
  /// <returns>A string array where each element is the representation of the value of this instance formatted with one of the standard date and time format specifiers.</returns>
  public string[] GetDateTimeFormats();

  /// <summary>Converts the value of this instance to all the string representations supported by the specified standard date and time format specifier.</summary>
  /// <param name="format">A standard date and time format string.</param>
  /// <exception cref="T:System.FormatException">`format` is not a valid standard date and time format specifier character.</exception>
  /// <returns>A string array where each element is the representation of the value of this instance formatted with the `format` standard date and time format specifier.</returns>
  public string[] GetDateTimeFormats(char format);

  /// <summary>Converts the value of this instance to all the string representations supported by the specified standard date and time format specifier and culture-specific formatting information.</summary>
  /// <param name="format">A date and time format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about this instance.</param>
  /// <exception cref="T:System.FormatException">`format` is not a valid standard date and time format specifier character.</exception>
  /// <returns>A string array where each element is the representation of the value of this instance formatted with one of the standard date and time format specifiers.</returns>
  public string[] GetDateTimeFormats(char format, IFormatProvider provider);

  /// <summary>Converts the value of this instance to all the string representations supported by the standard date and time format specifiers and the specified culture-specific formatting information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information about this instance.</param>
  /// <returns>A string array where each element is the representation of the value of this instance formatted with one of the standard date and time format specifiers.</returns>
  public string[] GetDateTimeFormats(IFormatProvider provider);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the `System.TypeCode` for value type `System.DateTime`.</summary>
  /// <returns>The enumerated constant, `System.TypeCode.DateTime`.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Indicates whether this instance of `System.DateTime` is within the daylight saving time range for the current time zone.</summary>
  /// <returns>`true` if the value of the `System.DateTime.Kind` property is `System.DateTimeKind.Local` or `System.DateTimeKind.Unspecified` and the value of this instance of `System.DateTime` is within the daylight saving time range for the local time zone; `false` if `System.DateTime.Kind` is `System.DateTimeKind.Utc`.</returns>
  public bool IsDaylightSavingTime();

  /// <summary>Returns an indication whether the specified year is a leap year.</summary>
  /// <param name="year">A 4-digit year.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999.</exception>
  /// <returns>`true` if `year` is a leap year; otherwise, `false`.</returns>
  public static bool IsLeapYear(int year);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static DateTime Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts a memory span that contains string representation of a date and time to its `System.DateTime` equivalent by using culture-specific format information and a formatting style.</summary>
  /// <param name="s">The memory span that contains the string to parse. See The string to parse for more information.</param>
  /// <param name="provider">An object that supplies culture-specific format information about `s`. See Parsing and cultural conventions</param>
  /// <param name="styles">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s` for the parse operation to succeed, and that defines how to interpret the parsed date in relation to the current time zone or the current date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date and time.</exception>
  /// <exception cref="T:System.ArgumentException">`styles` contains an invalid combination of `System.Globalization.DateTimeStyles` values. For example, both `System.Globalization.DateTimeStyles.AssumeLocal` and `System.Globalization.DateTimeStyles.AssumeUniversal`.</exception>
  /// <returns>An object that is equivalent to the date and time contained in `s`, as specified by `provider` and `styles`.</returns>
  public static DateTime Parse(ReadOnlySpan<char> s, IFormatProvider provider = default, DateTimeStyles styles = 0);

  /// <summary>Converts the string representation of a date and time to its `System.DateTime` equivalent by using the conventions of the current culture.</summary>
  /// <param name="s">A string that contains a date and time to convert. See The string to parse for more information.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date and time.</exception>
  /// <returns>An object that is equivalent to the date and time contained in `s`.</returns>
  public static DateTime Parse(string s);

  /// <summary>Converts the string representation of a date and time to its `System.DateTime` equivalent by using culture-specific format information.</summary>
  /// <param name="s">A string that contains a date and time to convert. See The string to parse for more information.</param>
  /// <param name="provider">An object that supplies culture-specific format information about `s`. See Parsing and cultural conventions</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date and time.</exception>
  /// <returns>An object that is equivalent to the date and time contained in `s` as specified by `provider`.</returns>
  public static DateTime Parse(string s, IFormatProvider provider);

  /// <summary>Converts the string representation of a date and time to its `System.DateTime` equivalent by using culture-specific format information and a formatting style.</summary>
  /// <param name="s">A string that contains a date and time to convert. See The string to parse for more information.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`. See Parsing and cultural conventions</param>
  /// <param name="styles">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s` for the parse operation to succeed, and that defines how to interpret the parsed date in relation to the current time zone or the current date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date and time.</exception>
  /// <exception cref="T:System.ArgumentException">`styles` contains an invalid combination of `System.Globalization.DateTimeStyles` values. For example, both `System.Globalization.DateTimeStyles.AssumeLocal` and `System.Globalization.DateTimeStyles.AssumeUniversal`.</exception>
  /// <returns>An object that is equivalent to the date and time contained in `s`, as specified by `provider` and `styles`.</returns>
  public static DateTime Parse(string s, IFormatProvider provider, DateTimeStyles styles);

  /// <summary>Converts the specified span representation of a date and time to its `System.DateTime` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the characters that represent a date and time to convert.</param>
  /// <param name="format">A span containing the characters that represent a format specifier that defines the required format of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of the enumeration values that provides additional information about `s`, about style elements that may be present in `s`, or about the conversion from `s` to a `System.DateTime` value. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <returns>An object that is equivalent to the date and time contained in `s`, as specified by `format`, `provider`, and `style`.</returns>
  public static DateTime ParseExact(ReadOnlySpan<char> s, ReadOnlySpan<char> format, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Converts the specified span representation of a date and time to its `System.DateTime` equivalent using the specified array of formats, culture-specific format information, and style. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the characters that represent a date and time to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific format information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <returns>An object that is equivalent to the date and time contained in `s`, as specified by `formats`, `provider`, and `style`.</returns>
  public static DateTime ParseExact(ReadOnlySpan<char> s, string[] formats, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTime` equivalent using the specified format and culture-specific format information. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="s">A string that contains a date and time to convert.</param>
  /// <param name="format">A format specifier that defines the required format of `s`. For more information, see the Remarks section.</param>
  /// <param name="provider">An object that supplies culture-specific format information about `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` or `format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` or `format` is an empty string. -or- `s` does not contain a date and time that corresponds to the pattern specified in `format`. -or- The hour component and the AM/PM designator in `s` do not agree.</exception>
  /// <returns>An object that is equivalent to the date and time contained in `s`, as specified by `format` and `provider`.</returns>
  public static DateTime ParseExact(string s, string format, IFormatProvider provider);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTime` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly or an exception is thrown.</summary>
  /// <param name="s">A string containing a date and time to convert.</param>
  /// <param name="format">A format specifier that defines the required format of `s`. For more information, see the Remarks section.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of the enumeration values that provides additional information about `s`, about style elements that may be present in `s`, or about the conversion from `s` to a `System.DateTime` value. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` or `format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` or `format` is an empty string. -or- `s` does not contain a date and time that corresponds to the pattern specified in `format`. -or- The hour component and the AM/PM designator in `s` do not agree.</exception>
  /// <exception cref="T:System.ArgumentException">`style` contains an invalid combination of `System.Globalization.DateTimeStyles` values. For example, both `System.Globalization.DateTimeStyles.AssumeLocal` and `System.Globalization.DateTimeStyles.AssumeUniversal`.</exception>
  /// <returns>An object that is equivalent to the date and time contained in `s`, as specified by `format`, `provider`, and `style`.</returns>
  public static DateTime ParseExact(string s, string format, IFormatProvider provider, DateTimeStyles style);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTime` equivalent using the specified array of formats, culture-specific format information, and style. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A string that contains a date and time to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`. For more information, see the Remarks section.</param>
  /// <param name="provider">An object that supplies culture-specific format information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` or `formats` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is an empty string. -or- an element of `formats` is an empty string. -or- `s` does not contain a date and time that corresponds to any element of `formats`. -or- The hour component and the AM/PM designator in `s` do not agree.</exception>
  /// <exception cref="T:System.ArgumentException">`style` contains an invalid combination of `System.Globalization.DateTimeStyles` values. For example, both `System.Globalization.DateTimeStyles.AssumeLocal` and `System.Globalization.DateTimeStyles.AssumeUniversal`.</exception>
  /// <returns>An object that is equivalent to the date and time contained in `s`, as specified by `formats`, `provider`, and `style`.</returns>
  public static DateTime ParseExact(string s, string[] formats, IFormatProvider provider, DateTimeStyles style);

  /// <summary>Creates a new `System.DateTime` object that has the same number of ticks as the specified `System.DateTime`, but is designated as either local time, Coordinated Universal Time (UTC), or neither, as indicated by the specified `System.DateTimeKind` value.</summary>
  /// <param name="value">A date and time.</param>
  /// <param name="kind">One of the enumeration values that indicates whether the new object represents local time, UTC, or neither.</param>
  /// <returns>A new object that has the same number of ticks as the object represented by the `value` parameter and the `System.DateTimeKind` value specified by the `kind` parameter.</returns>
  public static DateTime SpecifyKind(DateTime value, DateTimeKind kind);

  /// <summary>Returns a new `System.TimeSpan` that subtracts the specified date and time from the value of this instance.</summary>
  /// <param name="value">The date and time value to subtract.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The result is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>A time interval that is equal to the date and time represented by this instance minus the date and time represented by `value`.</returns>
  public TimeSpan Subtract(DateTime value);

  /// <summary>Returns a new `System.DateTime` that subtracts the specified duration from the value of this instance.</summary>
  /// <param name="value">The time interval to subtract.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The result is less than `System.DateTime.MinValue` or greater than `System.DateTime.MaxValue`.</exception>
  /// <returns>An object that is equal to the date and time represented by this instance minus the time interval represented by `value`.</returns>
  public DateTime Subtract(TimeSpan value);

  /// <summary>Serializes the current `System.DateTime` object to a 64-bit binary value that subsequently can be used to recreate the `System.DateTime` object.</summary>
  /// <returns>A 64-bit signed integer that encodes the `System.DateTime.Kind` and `System.DateTime.Ticks` properties.</returns>
  public long ToBinary();

  /// <summary>Converts the value of the current `System.DateTime` object to a Windows file time.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting file time would represent a date and time before 12:00 midnight January 1, 1601 C.E. UTC.</exception>
  /// <returns>The value of the current `System.DateTime` object expressed as a Windows file time.</returns>
  public long ToFileTime();

  /// <summary>Converts the value of the current `System.DateTime` object to a Windows file time.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting file time would represent a date and time before 12:00 midnight January 1, 1601 C.E. UTC.</exception>
  /// <returns>The value of the current `System.DateTime` object expressed as a Windows file time.</returns>
  public long ToFileTimeUtc();

  /// <summary>Converts the value of the current `System.DateTime` object to local time.</summary>
  /// <returns>An object whose `System.DateTime.Kind` property is `System.DateTimeKind.Local`, and whose value is the local time equivalent to the value of the current `System.DateTime` object, or `System.DateTime.MaxValue` if the converted value is too large to be represented by a `System.DateTime` object, or `System.DateTime.MinValue` if the converted value is too small to be represented as a `System.DateTime` object.</returns>
  public DateTime ToLocalTime();

  /// <summary>Converts the value of the current `System.DateTime` object to its equivalent long date string representation.</summary>
  /// <returns>A string that contains the long date string representation of the current `System.DateTime` object.</returns>
  public string ToLongDateString();

  /// <summary>Converts the value of the current `System.DateTime` object to its equivalent long time string representation.</summary>
  /// <returns>A string that contains the long time string representation of the current `System.DateTime` object.</returns>
  public string ToLongTimeString();

  /// <summary>Converts the value of this instance to the equivalent OLE Automation date.</summary>
  /// <exception cref="T:System.OverflowException">The value of this instance cannot be represented as an OLE Automation Date.</exception>
  /// <returns>A double-precision floating-point number that contains an OLE Automation date equivalent to the value of this instance.</returns>
  public double ToOADate();

  /// <summary>Converts the value of the current `System.DateTime` object to its equivalent short date string representation.</summary>
  /// <returns>A string that contains the short date string representation of the current `System.DateTime` object.</returns>
  public string ToShortDateString();

  /// <summary>Converts the value of the current `System.DateTime` object to its equivalent short time string representation.</summary>
  /// <returns>A string that contains the short time string representation of the current `System.DateTime` object.</returns>
  public string ToShortTimeString();

  /// <summary>Converts the value of the current `System.DateTime` object to its equivalent string representation using the formatting conventions of the current culture.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The date and time is outside the range of dates supported by the calendar used by the current culture.</exception>
  /// <returns>A string representation of the value of the current `System.DateTime` object.</returns>
  public string ToString();

  /// <summary>Converts the value of the current `System.DateTime` object to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The date and time is outside the range of dates supported by the calendar used by `provider`.</exception>
  /// <returns>A string representation of value of the current `System.DateTime` object as specified by `provider`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the value of the current `System.DateTime` object to its equivalent string representation using the specified format and the formatting conventions of the current culture.</summary>
  /// <param name="format">A standard or custom date and time format string.</param>
  /// <exception cref="T:System.FormatException">The length of `format` is 1, and it is not one of the format specifier characters defined for `System.Globalization.DateTimeFormatInfo`. -or- `format` does not contain a valid custom format pattern.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The date and time is outside the range of dates supported by the calendar used by the current culture.</exception>
  /// <returns>A string representation of value of the current `System.DateTime` object as specified by `format`.</returns>
  public string ToString(string format);

  /// <summary>Converts the value of the current `System.DateTime` object to its equivalent string representation using the specified format and culture-specific format information.</summary>
  /// <param name="format">A standard or custom date and time format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">The length of `format` is 1, and it is not one of the format specifier characters defined for `System.Globalization.DateTimeFormatInfo`. -or- `format` does not contain a valid custom format pattern.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The date and time is outside the range of dates supported by the calendar used by `provider`.</exception>
  /// <returns>A string representation of value of the current `System.DateTime` object as specified by `format` and `provider`.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Converts the value of the current `System.DateTime` object to Coordinated Universal Time (UTC).</summary>
  /// <returns>An object whose `System.DateTime.Kind` property is `System.DateTimeKind.Utc`, and whose value is the UTC equivalent to the value of the current `System.DateTime` object, or `System.DateTime.MaxValue` if the converted value is too large to be represented by a `System.DateTime` object, or `System.DateTime.MinValue` if the converted value is too small to be represented by a `System.DateTime` object.</returns>
  public DateTime ToUniversalTime();

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current datetime instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Converts the specified char span of a date and time to its `System.DateTime` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing a date and time to convert.</param>
  /// <param name="result">When this method returns, contains the `System.DateTime` value equivalent to the date and time contained in `s`, if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed. The conversion fails if the `s` parameter is `null`, is an empty string (""), or does not contain a valid string representation of a date and time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the `s` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out DateTime result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out DateTime result);

  /// <summary>Converts the span representation of a date and time to its `System.DateTime` equivalent using the specified culture-specific format information and formatting style, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing the date and time to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that defines how to interpret the parsed date in relation to the current time zone or the current date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.DateTime` value equivalent to the date and time contained in `s`, if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed. The conversion fails if the `s` parameter is `null`, is an empty string (""), or does not contain a valid string representation of a date and time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the `s` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, DateTimeStyles styles, out DateTime result);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTime` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing a date and time to convert.</param>
  /// <param name="result">When this method returns, contains the `System.DateTime` value equivalent to the date and time contained in `s`, if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed. The conversion fails if the `s` parameter is `null`, is an empty string (""), or does not contain a valid string representation of a date and time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the `s` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out DateTime result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out DateTime result);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTime` equivalent using the specified culture-specific format information and formatting style, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing a date and time to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that defines how to interpret the parsed date in relation to the current time zone or the current date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.DateTime` value equivalent to the date and time contained in `s`, if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed. The conversion fails if the `s` parameter is `null`, is an empty string (""), or does not contain a valid string representation of a date and time. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`styles` is not a valid `System.Globalization.DateTimeStyles` value. -or- `styles` contains an invalid combination of `System.Globalization.DateTimeStyles` values (for example, both `System.Globalization.DateTimeStyles.AssumeLocal` and `System.Globalization.DateTimeStyles.AssumeUniversal`).</exception>
  /// <exception cref="T:System.NotSupportedException">`provider` is a neutral culture and cannot be used in a parsing operation.</exception>
  /// <returns>`true` if the `s` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, DateTimeStyles styles, out DateTime result);

  /// <summary>Converts the specified span representation of a date and time to its `System.DateTime` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing a date and time to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of one or more enumeration values that indicate the permitted format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.DateTime` value equivalent to the date and time contained in `s`, if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed. The conversion fails if either the `s` or `format` parameter is `null`, is an empty string, or does not contain a date and time that correspond to the pattern specified in `format`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.FormatException">The length of `format` is 1, and it is not one of the format specifier characters defined for `System.Globalization.DateTimeFormatInfo`. -or- `format` does not contain a valid custom format pattern.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a valid `System.Globalization.DateTimeStyles` value. -or- `style` contains an invalid combination of `System.Globalization.DateTimeStyles` values (for example, both `System.Globalization.DateTimeStyles.AssumeLocal` and `System.Globalization.DateTimeStyles.AssumeUniversal`).</exception>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, ReadOnlySpan<char> format, IFormatProvider provider, DateTimeStyles style, out DateTime result);

  /// <summary>Converts the specified char span of a date and time to its `System.DateTime` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The span containing the string to parse.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that defines how to interpret the parsed date in relation to the current time zone or the current date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.DateTime` value equivalent to the date and time contained in `s`, if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed. The conversion fails if the `s` parameter is `null`, is `System.String.Empty`, or does not contain a valid string representation of a date and time. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.FormatException">The length of an element in `formats` is 1, and it is not one of the format specifier characters defined for `System.Globalization.DateTimeFormatInfo`.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a valid `System.Globalization.DateTimeStyles` value. -or- `style` contains an invalid combination of `System.Globalization.DateTimeStyles` values (for example, both `System.Globalization.DateTimeStyles.AssumeLocal` and `System.Globalization.DateTimeStyles.AssumeUniversal`).</exception>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, string[] formats, IFormatProvider provider, DateTimeStyles style, out DateTime result);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTime` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing a date and time to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of one or more enumeration values that indicate the permitted format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.DateTime` value equivalent to the date and time contained in `s`, if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed. The conversion fails if either the `s` or `format` parameter is `null`, is an empty string, or does not contain a date and time that correspond to the pattern specified in `format`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.FormatException">The length of `format` is 1, and it is not one of the format specifier characters defined for `System.Globalization.DateTimeFormatInfo`. -or- `format` does not contain a valid custom format pattern.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a valid `System.Globalization.DateTimeStyles` value. -or- `style` contains an invalid combination of `System.Globalization.DateTimeStyles` values (for example, both `System.Globalization.DateTimeStyles.AssumeLocal` and `System.Globalization.DateTimeStyles.AssumeUniversal`).</exception>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string format, IFormatProvider provider, DateTimeStyles style, out DateTime result);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTime` equivalent using the specified array of formats, culture-specific format information, and style. The format of the string representation must match at least one of the specified formats exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string that contains a date and time to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific format information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.DateTime` value equivalent to the date and time contained in `s`, if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed. The conversion fails if `s` or `formats` is `null`, `s` or an element of `formats` is an empty string, or the format of `s` is not exactly as specified by at least one of the format patterns in `formats`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.FormatException">The length of an element in `formats` is 1, and it is not one of the format specifier characters defined for `System.Globalization.DateTimeFormatInfo`.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a valid `System.Globalization.DateTimeStyles` value. -or- `style` contains an invalid combination of `System.Globalization.DateTimeStyles` values (for example, both `System.Globalization.DateTimeStyles.AssumeLocal` and `System.Globalization.DateTimeStyles.AssumeUniversal`).</exception>
  /// <returns>`true` if the `s` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string[] formats, IFormatProvider provider, DateTimeStyles style, out DateTime result);
}
