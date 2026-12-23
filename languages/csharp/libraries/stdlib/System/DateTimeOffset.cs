using System;

/// <summary>Represents a point in time, typically expressed as a date and time of day, relative to Coordinated Universal Time (UTC).</summary>
public struct DateTimeOffset {

  /// <summary>Represents the greatest possible value of `System.DateTimeOffset`. This field is read-only.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`System.DateTime.MaxValue` is outside the range of the current or specified culture's default calendar.</exception>
  public static DateTimeOffset MaxValue;

  /// <summary>Represents the earliest possible `System.DateTimeOffset` value. This field is read-only.</summary>
  public static DateTimeOffset MinValue;

  /// <summary>The value of this constant is equivalent to 00:00:00.0000000 UTC, January 1, 1970, in the Gregorian calendar. `System.DateTimeOffset.UnixEpoch` defines the point in time when Unix time is equal to 0.</summary>
  public static DateTimeOffset UnixEpoch;

  /// <summary>Gets a `System.DateTime` value that represents the date component of the current `System.DateTimeOffset` object.</summary>
  /// <returns>A `System.DateTime` value that represents the date component of the current `System.DateTimeOffset` object.</returns>
  public DateTime Date { get; }

  /// <summary>Gets a `System.DateTime` value that represents the date and time of the current `System.DateTimeOffset` object.</summary>
  /// <returns>The date and time of the current `System.DateTimeOffset` object.</returns>
  public DateTime DateTime { get; }

  /// <summary>Gets the day of the month represented by the current `System.DateTimeOffset` object.</summary>
  /// <returns>The day component of the current `System.DateTimeOffset` object, expressed as a value between 1 and 31.</returns>
  public int Day { get; }

  /// <summary>Gets the day of the week represented by the current `System.DateTimeOffset` object.</summary>
  /// <returns>One of the enumeration values that indicates the day of the week of the current `System.DateTimeOffset` object.</returns>
  public DayOfWeek DayOfWeek { get; }

  /// <summary>Gets the day of the year represented by the current `System.DateTimeOffset` object.</summary>
  /// <returns>The day of the year of the current `System.DateTimeOffset` object, expressed as a value between 1 and 366.</returns>
  public int DayOfYear { get; }

  /// <summary>Gets the hour component of the time represented by the current `System.DateTimeOffset` object.</summary>
  /// <returns>The hour component of the current `System.DateTimeOffset` object. This property uses a 24-hour clock; the value ranges from 0 to 23.</returns>
  public int Hour { get; }

  /// <summary>Gets a `System.DateTime` value that represents the local date and time of the current `System.DateTimeOffset` object.</summary>
  /// <returns>The local date and time of the current `System.DateTimeOffset` object.</returns>
  public DateTime LocalDateTime { get; }

  /// <summary>Gets the microsecond component of the time represented by the current `System.DateTimeOffset` object.</summary>
  public int Microsecond { get; }

  /// <summary>Gets the millisecond component of the time represented by the current `System.DateTimeOffset` object.</summary>
  /// <returns>The millisecond component of the current `System.DateTimeOffset` object, expressed as an integer between 0 and 999.</returns>
  public int Millisecond { get; }

  /// <summary>Gets the minute component of the time represented by the current `System.DateTimeOffset` object.</summary>
  /// <returns>The minute component of the current `System.DateTimeOffset` object, expressed as an integer between 0 and 59.</returns>
  public int Minute { get; }

  /// <summary>Gets the month component of the date represented by the current `System.DateTimeOffset` object.</summary>
  /// <returns>The month component of the current `System.DateTimeOffset` object, expressed as an integer between 1 and 12.</returns>
  public int Month { get; }

  /// <summary>Gets the nanosecond component of the time represented by the current `System.DateTimeOffset` object.</summary>
  public int Nanosecond { get; }

  /// <summary>Gets a `System.DateTimeOffset` object that is set to the current date and time on the current computer, with the offset set to the local time's offset from Coordinated Universal Time (UTC).</summary>
  /// <returns>A `System.DateTimeOffset` object whose date and time is the current local time and whose offset is the local time zone's offset from Coordinated Universal Time (UTC).</returns>
  public static DateTimeOffset Now { get; }

  /// <summary>Gets the time's offset from Coordinated Universal Time (UTC).</summary>
  /// <returns>The difference between the current `System.DateTimeOffset` object's time value and Coordinated Universal Time (UTC).</returns>
  public TimeSpan Offset { get; }

  /// <summary>Gets the second component of the clock time represented by the current `System.DateTimeOffset` object.</summary>
  /// <returns>The second component of the `System.DateTimeOffset` object, expressed as an integer value between 0 and 59.</returns>
  public int Second { get; }

  /// <summary>Gets the number of ticks that represents the date and time of the current `System.DateTimeOffset` object in clock time.</summary>
  /// <returns>The number of ticks in the `System.DateTimeOffset` object's clock time.</returns>
  public long Ticks { get; }

  /// <summary>Gets the time of day for the current `System.DateTimeOffset` object.</summary>
  /// <returns>The time interval of the current date that has elapsed since midnight.</returns>
  public TimeSpan TimeOfDay { get; }

  /// <summary>Gets the time's offset from Coordinated Universal Time (UTC) in minutes.</summary>
  public int TotalOffsetMinutes { get; }

  /// <summary>Gets a `System.DateTime` value that represents the Coordinated Universal Time (UTC) date and time of the current `System.DateTimeOffset` object.</summary>
  /// <returns>The Coordinated Universal Time (UTC) date and time of the current `System.DateTimeOffset` object.</returns>
  public DateTime UtcDateTime { get; }

  /// <summary>Gets a `System.DateTimeOffset` object whose date and time are set to the current Coordinated Universal Time (UTC) date and time and whose offset is `System.TimeSpan.Zero`.</summary>
  /// <returns>An object whose date and time is the current Coordinated Universal Time (UTC) and whose offset is `System.TimeSpan.Zero`.</returns>
  public static DateTimeOffset UtcNow { get; }

  /// <summary>Gets the number of ticks that represents the date and time of the current `System.DateTimeOffset` object in Coordinated Universal Time (UTC).</summary>
  /// <returns>The number of ticks in the `System.DateTimeOffset` object's Coordinated Universal Time (UTC).</returns>
  public long UtcTicks { get; }

  /// <summary>Gets the year component of the date represented by the current `System.DateTimeOffset` object.</summary>
  /// <returns>The year component of the current `System.DateTimeOffset` object, expressed as an integer value between 0 and 9999.</returns>
  public int Year { get; }

  /// <summary>Initializes a new instance of the `System.DateTimeOffset` structure using the specified `date`, `time`, and `offset`.</summary>
  /// <param name="date">The date part.</param>
  /// <param name="time">The time part.</param>
  /// <param name="offset">The time's offset from Coordinated Universal Time (UTC).</param>
  public DateTimeOffset(DateOnly date, TimeOnly time, TimeSpan offset);

  /// <summary>Initializes a new instance of the `System.DateTimeOffset` structure using the specified `System.DateTime` value.</summary>
  /// <param name="dateTime">A date and time.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The Coordinated Universal Time (UTC) date and time that results from applying the offset is earlier than `System.DateTimeOffset.MinValue`. -or- The UTC date and time that results from applying the offset is later than `System.DateTimeOffset.MaxValue`.</exception>
  public DateTimeOffset(DateTime dateTime);

  /// <summary>Initializes a new instance of the `System.DateTimeOffset` structure using the specified `System.DateTime` value and offset.</summary>
  /// <param name="dateTime">A date and time.</param>
  /// <param name="offset">The time's offset from Coordinated Universal Time (UTC).</param>
  /// <exception cref="T:System.ArgumentException">`dateTime.Kind` equals `System.DateTimeKind.Utc` and `offset` does not equal zero. -or- `dateTime.Kind` equals `System.DateTimeKind.Local` and `offset` does not equal the offset of the system's local time zone. -or- `offset` is not specified in whole minutes.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than -14 hours or greater than 14 hours. -or- `System.DateTimeOffset.UtcDateTime` is less than `System.DateTimeOffset.MinValue` or greater than `System.DateTimeOffset.MaxValue`.</exception>
  public DateTimeOffset(DateTime dateTime, TimeSpan offset);

  /// <summary>Initializes a new instance of the `System.DateTimeOffset` structure using the specified year, month, day, hour, minute, second, millisecond, and offset of a specified calendar.</summary>
  /// <param name="year">The year.</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="calendar">The calendar that is used to interpret `year`, `month`, and `day`.</param>
  /// <param name="offset">The time's offset from Coordinated Universal Time (UTC).</param>
  /// <exception cref="T:System.ArgumentException">`offset` does not represent whole minutes.</exception>
  /// <exception cref="T:System.ArgumentNullException">`calendar` cannot be `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than the `calendar` parameter's `MinSupportedDateTime.Year` or greater than `MaxSupportedDateTime.Year`. -or- `month` is either less than or greater than the number of months in `year` in the `calendar`. -or- `day` is less than one or greater than the number of days in `month`. -or- `hour` is less than zero or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999. -or- `offset` is less than -14 hours or greater than 14 hours. -or- The `year`, `month`, and `day` parameters cannot be represented as a date and time value. -or- The `System.DateTimeOffset.UtcDateTime` property is earlier than `System.DateTimeOffset.MinValue` or later than `System.DateTimeOffset.MaxValue`.</exception>
  public DateTimeOffset(int year, int month, int day, int hour, int minute, int second, int millisecond, Calendar calendar, TimeSpan offset);

  /// <summary>Initializes a new instance of the `System.DateTimeOffset` structure using the specified `year`, `month`, `day`, `hour`, `minute`, `second`, `millisecond`, `microsecond` and `offset`.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="microsecond">The microseconds (0 through 999).</param>
  /// <param name="calendar">The calendar that is used to interpret `year`, `month`, and `day`.</param>
  /// <param name="offset">The time's offset from Coordinated Universal Time (UTC).</param>
  /// <exception cref="T:System.ArgumentException">`offset` does not represent whole minutes.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is not in the range supported by `calendar`. -or- `month` is less than 1 or greater than the number of months in `calendar`. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999. -or- `microsecond` is less than 0 or greater than 999. -or- `offset` is less than -14 hours or greater than 14 hours. -or- The `year`, `month`, and `day` parameters cannot be represented as a date and time value. -or- The `System.DateTimeOffset.UtcDateTime` property is earlier than `System.DateTimeOffset.MinValue` or later than `System.DateTimeOffset.MaxValue`.</exception>
  public DateTimeOffset(int year, int month, int day, int hour, int minute, int second, int millisecond, int microsecond, Calendar calendar, TimeSpan offset);

  /// <summary>Initializes a new instance of the `System.DateTimeOffset` structure using the specified `year`, `month`, `day`, `hour`, `minute`, `second`, `millisecond`, `microsecond` and `offset`.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="microsecond">The microseconds (0 through 999).</param>
  /// <param name="offset">The time's offset from Coordinated Universal Time (UTC).</param>
  /// <exception cref="T:System.ArgumentException">`offset` does not represent whole minutes.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999. -or- `month` is less than 1 or greater than 12. -or- `day` is less than 1 or greater than the number of days in `month`. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999. -or- `microsecond` is less than 0 or greater than 999.</exception>
  public DateTimeOffset(int year, int month, int day, int hour, int minute, int second, int millisecond, int microsecond, TimeSpan offset);

  /// <summary>Initializes a new instance of the `System.DateTimeOffset` structure using the specified year, month, day, hour, minute, second, millisecond, and offset.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The milliseconds (0 through 999).</param>
  /// <param name="offset">The time's offset from Coordinated Universal Time (UTC).</param>
  /// <exception cref="T:System.ArgumentException">`offset` does not represent whole minutes.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than one or greater than 9999. -or- `month` is less than one or greater than 12. -or- `day` is less than one or greater than the number of days in `month`. -or- `hour` is less than zero or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999. -or- `offset` is less than -14 or greater than 14. -or- The `System.DateTimeOffset.UtcDateTime` property is earlier than `System.DateTimeOffset.MinValue` or later than `System.DateTimeOffset.MaxValue`.</exception>
  public DateTimeOffset(int year, int month, int day, int hour, int minute, int second, int millisecond, TimeSpan offset);

  /// <summary>Initializes a new instance of the `System.DateTimeOffset` structure using the specified year, month, day, hour, minute, second, and offset.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="offset">The time's offset from Coordinated Universal Time (UTC).</param>
  /// <exception cref="T:System.ArgumentException">`offset` does not represent whole minutes.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than one or greater than 9999. -or- `month` is less than one or greater than 12. -or- `day` is less than one or greater than the number of days in `month`. -or- `hour` is less than zero or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `offset` is less than -14 hours or greater than 14 hours. -or- The `System.DateTimeOffset.UtcDateTime` property is earlier than `System.DateTimeOffset.MinValue` or later than `System.DateTimeOffset.MaxValue`.</exception>
  public DateTimeOffset(int year, int month, int day, int hour, int minute, int second, TimeSpan offset);

  /// <summary>Initializes a new instance of the `System.DateTimeOffset` structure using the specified number of ticks and offset.</summary>
  /// <param name="ticks">A date and time expressed as the number of 100-nanosecond intervals that have elapsed since 12:00:00 midnight on January 1, 0001.</param>
  /// <param name="offset">The time's offset from Coordinated Universal Time (UTC).</param>
  /// <exception cref="T:System.ArgumentException">`offset` is not specified in whole minutes.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `System.DateTimeOffset.UtcDateTime` property is earlier than `System.DateTimeOffset.MinValue` or later than `System.DateTimeOffset.MaxValue`. -or- `ticks` is less than `DateTimeOffset.MinValue.Ticks` or greater than `DateTimeOffset.MaxValue.Ticks`. -or- `offset` is less than -14 hours or greater than 14 hours.</exception>
  public DateTimeOffset(long ticks, TimeSpan offset);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified time interval to the value of this instance.</summary>
  /// <param name="timeSpan">A `System.TimeSpan` object that represents a positive or a negative time interval.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the time interval represented by `timeSpan`.</returns>
  public DateTimeOffset Add(TimeSpan timeSpan);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified number of whole and fractional days to the value of this instance.</summary>
  /// <param name="days">A number of whole and fractional days. The number can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the number of days represented by `days`.</returns>
  public DateTimeOffset AddDays(double days);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified number of whole and fractional hours to the value of this instance.</summary>
  /// <param name="hours">A number of whole and fractional hours. The number can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the number of hours represented by `hours`.</returns>
  public DateTimeOffset AddHours(double hours);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified number of microseconds to the value of this instance.</summary>
  /// <param name="microseconds">A number of whole and fractional microseconds. The number can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the number of whole microseconds represented by `microseconds`.</returns>
  public DateTimeOffset AddMicroseconds(double microseconds);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified number of milliseconds to the value of this instance.</summary>
  /// <param name="milliseconds">A number of whole and fractional milliseconds. The number can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the number of whole milliseconds represented by `milliseconds`.</returns>
  public DateTimeOffset AddMilliseconds(double milliseconds);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified number of whole and fractional minutes to the value of this instance.</summary>
  /// <param name="minutes">A number of whole and fractional minutes. The number can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the number of minutes represented by `minutes`.</returns>
  public DateTimeOffset AddMinutes(double minutes);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified number of months to the value of this instance.</summary>
  /// <param name="months">A number of whole months. The number can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the number of months represented by `months`.</returns>
  public DateTimeOffset AddMonths(int months);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified number of whole and fractional seconds to the value of this instance.</summary>
  /// <param name="seconds">A number of whole and fractional seconds. The number can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the number of seconds represented by `seconds`.</returns>
  public DateTimeOffset AddSeconds(double seconds);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified number of ticks to the value of this instance.</summary>
  /// <param name="ticks">A number of 100-nanosecond ticks. The number can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the number of ticks represented by `ticks`.</returns>
  public DateTimeOffset AddTicks(long ticks);

  /// <summary>Returns a new `System.DateTimeOffset` object that adds a specified number of years to the value of this instance.</summary>
  /// <param name="years">A number of years. The number can be negative or positive.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object whose value is the sum of the date and time represented by the current `System.DateTimeOffset` object and the number of years represented by `years`.</returns>
  public DateTimeOffset AddYears(int years);

  /// <summary>Compares two `System.DateTimeOffset` objects and indicates whether the first is earlier than the second, equal to the second, or later than the second.</summary>
  /// <param name="first">The first object to compare.</param>
  /// <param name="second">The second object to compare.</param>
  /// <returns>A signed integer that indicates whether the value of the `first` parameter is earlier than, later than, or the same time as the value of the `second` parameter, as the following table shows. ``` Return value`` Meaning```` Less than zero```first` is earlier than `second`.```` Zero```first` is equal to `second`.```` Greater than zero```first` is later than `second`.```</returns>
  public static int Compare(DateTimeOffset first, DateTimeOffset second);

  /// <summary>Compares the current `System.DateTimeOffset` object to a specified `System.DateTimeOffset` object and indicates whether the current object is earlier than, the same as, or later than the second `System.DateTimeOffset` object.</summary>
  /// <param name="other">An object to compare with the current `System.DateTimeOffset` object.</param>
  /// <returns>A signed integer that indicates the relationship between the current `System.DateTimeOffset` object and `other`, as the following table shows. ``` Return Value`` Description```` Less than zero`` The current `System.DateTimeOffset` object is earlier than `other`.```` Zero`` The current `System.DateTimeOffset` object is the same as `other`.```` Greater than zero.`` The current `System.DateTimeOffset` object is later than `other`.```</returns>
  public int CompareTo(DateTimeOffset other);

  /// <summary>Deconstructs this `System.DateTimeOffset` instance by `System.DateOnly`, `System.TimeOnly`, and `System.TimeSpan`.</summary>
  /// <param name="date">When this method returns, represents the `System.DateOnly` value of this `System.DateTimeOffset` instance.</param>
  /// <param name="time">When this method returns, represents the `System.TimeOnly` value of this `System.DateTimeOffset` instance.</param>
  /// <param name="offset">When this method returns, represents the `System.DateTimeOffset.Offset` value of this `System.DateTimeOffset` instance.</param>
  public void Deconstruct(out DateOnly date, out TimeOnly time, out TimeSpan offset);

  /// <summary>Determines whether the current `System.DateTimeOffset` object represents the same point in time as a specified `System.DateTimeOffset` object.</summary>
  /// <param name="other">An object to compare to the current `System.DateTimeOffset` object.</param>
  /// <returns>`true` if both `System.DateTimeOffset` objects have the same `System.DateTimeOffset.UtcDateTime` value; otherwise, `false`.</returns>
  public bool Equals(DateTimeOffset other);

  /// <summary>Determines whether two specified `System.DateTimeOffset` objects represent the same point in time.</summary>
  /// <param name="first">The first object to compare.</param>
  /// <param name="second">The second object to compare.</param>
  /// <returns>`true` if the two `System.DateTimeOffset` objects have the same `System.DateTimeOffset.UtcDateTime` value; otherwise, `false`.</returns>
  public static bool Equals(DateTimeOffset first, DateTimeOffset second);

  /// <summary>Determines whether a `System.DateTimeOffset` object represents the same point in time as a specified object.</summary>
  /// <param name="obj">The object to compare to the current `System.DateTimeOffset` object.</param>
  /// <returns>`true` if the `obj` parameter is a `System.DateTimeOffset` object and represents the same point in time as the current `System.DateTimeOffset` object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the current `System.DateTimeOffset` object represents the same time and has the same offset as a specified `System.DateTimeOffset` object.</summary>
  /// <param name="other">The object to compare to the current `System.DateTimeOffset` object.</param>
  /// <returns>`true` if the current `System.DateTimeOffset` object and `other` have the same date and time value and the same `System.DateTimeOffset.Offset` value; otherwise, `false`.</returns>
  public bool EqualsExact(DateTimeOffset other);

  /// <summary>Converts the specified Windows file time to an equivalent local time.</summary>
  /// <param name="fileTime">A Windows file time, expressed in ticks.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileTime` is less than zero. -or- `fileTime` is greater than `DateTimeOffset.MaxValue.Ticks`.</exception>
  /// <returns>An object that represents the date and time of `fileTime` with the offset set to the local time offset.</returns>
  public static DateTimeOffset FromFileTime(long fileTime);

  /// <summary>Converts a Unix time expressed as the number of milliseconds that have elapsed since 1970-01-01T00:00:00Z to a `System.DateTimeOffset` value.</summary>
  /// <param name="milliseconds">A Unix time, expressed as the number of milliseconds that have elapsed since 1970-01-01T00:00:00Z (January 1, 1970, at 12:00 AM UTC). For Unix times before this date, its value is negative.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`milliseconds` is less than -62,135,596,800,000. -or- `milliseconds` is greater than 253,402,300,799,999.</exception>
  /// <returns>A date and time value that represents the same moment in time as the Unix time.</returns>
  public static DateTimeOffset FromUnixTimeMilliseconds(long milliseconds);

  /// <summary>Converts a Unix time expressed as the number of seconds that have elapsed since 1970-01-01T00:00:00Z to a `System.DateTimeOffset` value.</summary>
  /// <param name="seconds">A Unix time, expressed as the number of seconds that have elapsed since 1970-01-01T00:00:00Z (January 1, 1970, at 12:00 AM UTC). For Unix times before this date, its value is negative.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`seconds` is less than -62,135,596,800. -or- `seconds` is greater than 253,402,300,799.</exception>
  /// <returns>A date and time value that represents the same moment in time as the Unix time.</returns>
  public static DateTimeOffset FromUnixTimeSeconds(long seconds);

  /// <summary>Returns the hash code for the current `System.DateTimeOffset` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static DateTimeOffset Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the specified span representation of a date and time to its `System.DateTimeOffset` equivalent using the specified culture-specific format information and formatting style.</summary>
  /// <param name="input">A span containing the characters that represent a date and time to convert.</param>
  /// <param name="formatProvider">An object that provides culture-specific format information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <returns>An object that is equivalent to the date and time that is contained in `input` as specified by `formatProvider` and `styles`.</returns>
  public static DateTimeOffset Parse(ReadOnlySpan<char> input, IFormatProvider formatProvider = default, DateTimeStyles styles = 0);

  /// <summary>Converts the specified string representation of a date, time, and offset to its `System.DateTimeOffset` equivalent.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <exception cref="T:System.ArgumentException">The offset is greater than 14 hours or less than -14 hours.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` does not contain a valid string representation of a date and time. -or- `input` contains the string representation of an offset value without a date or time.</exception>
  /// <returns>An object that is equivalent to the date and time that is contained in `input`.</returns>
  public static DateTimeOffset Parse(string input);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTimeOffset` equivalent using the specified culture-specific format information.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <param name="formatProvider">An object that provides culture-specific format information about `input`.</param>
  /// <exception cref="T:System.ArgumentException">The offset is greater than 14 hours or less than -14 hours.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` does not contain a valid string representation of a date and time. -or- `input` contains the string representation of an offset value without a date or time.</exception>
  /// <returns>An object that is equivalent to the date and time that is contained in `input`, as specified by `formatProvider`.</returns>
  public static DateTimeOffset Parse(string input, IFormatProvider formatProvider);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTimeOffset` equivalent using the specified culture-specific format information and formatting style.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <param name="formatProvider">An object that provides culture-specific format information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentException">The offset is greater than 14 hours or less than -14 hours. -or- `styles` is not a valid `System.Globalization.DateTimeStyles` value. -or- `styles` includes an unsupported `System.Globalization.DateTimeStyles` value. -or- `styles` includes `System.Globalization.DateTimeStyles` values that cannot be used together.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` does not contain a valid string representation of a date and time. -or- `input` contains the string representation of an offset value without a date or time.</exception>
  /// <returns>An object that is equivalent to the date and time that is contained in `input` as specified by `formatProvider` and `styles`.</returns>
  public static DateTimeOffset Parse(string input, IFormatProvider formatProvider, DateTimeStyles styles);

  /// <summary>Converts a character span that represents a date and time to its `System.DateTimeOffset` equivalent using the specified format, culture-specific format information, and style. The format of the date and time representation must match the specified format exactly.</summary>
  /// <param name="input">A character span that represents a date and time.</param>
  /// <param name="format">A character span that contains a format specifier that defines the expected format of `input`.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`.</param>
  /// <exception cref="T:System.ArgumentException">The offset is greater than 14 hours or less than -14 hours. -or- The `styles` parameter includes an unsupported value. -or- The `styles` parameter contains `System.Globalization.DateTimeStyles` values that cannot be used together.</exception>
  /// <exception cref="T:System.FormatException">`input` is an empty character span. -or- `input` does not contain a valid string representation of a date and time. -or- `format` is an empty character span. -or- The hour component and the AM/PM designator in `input` do not agree.</exception>
  /// <returns>An object that is equivalent to the date and time that is contained in the `input` parameter, as specified by the `format`, `formatProvider`, and `styles` parameters.</returns>
  public static DateTimeOffset ParseExact(ReadOnlySpan<char> input, ReadOnlySpan<char> format, IFormatProvider formatProvider, DateTimeStyles styles = 0);

  /// <summary>Converts a character span that contains the string representation of a date and time to its `System.DateTimeOffset` equivalent using the specified formats, culture-specific format information, and style. The format of the date and time representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A character span that contains a date and time to convert.</param>
  /// <param name="formats">An array of format specifiers that define the expected formats of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`.</param>
  /// <exception cref="T:System.ArgumentException">The offset is greater than 14 hours or less than -14 hours. -or- `styles` includes an unsupported value. -or- The `styles` parameter contains `System.Globalization.DateTimeStyles` values that cannot be used together.</exception>
  /// <exception cref="T:System.FormatException">`input` is an empty character span. -or- `input` does not contain a valid string representation of a date and time. -or- No element of `formats` contains a valid format specifier. -or- The hour component and the AM/PM designator in `input` do not agree.</exception>
  /// <returns>An object that is equivalent to the date and time that is contained in the `input` parameter, as specified by the `formats`, `formatProvider`, and `styles` parameters.</returns>
  public static DateTimeOffset ParseExact(ReadOnlySpan<char> input, string[] formats, IFormatProvider formatProvider, DateTimeStyles styles = 0);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTimeOffset` equivalent using the specified format and culture-specific format information. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <param name="format">A format specifier that defines the expected format of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information about `input`.</param>
  /// <exception cref="T:System.ArgumentException">The offset is greater than 14 hours or less than -14 hours.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`. -or- `format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` is an empty string (""). -or- `input` does not contain a valid string representation of a date and time. -or- `format` is an empty string. -or- The hour component and the AM/PM designator in `input` do not agree.</exception>
  /// <returns>An object that is equivalent to the date and time that is contained in `input` as specified by `format` and `formatProvider`.</returns>
  public static DateTimeOffset ParseExact(string input, string format, IFormatProvider formatProvider);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTimeOffset` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <param name="format">A format specifier that defines the expected format of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`.</param>
  /// <exception cref="T:System.ArgumentException">The offset is greater than 14 hours or less than -14 hours. -or- The `styles` parameter includes an unsupported value. -or- The `styles` parameter contains `System.Globalization.DateTimeStyles` values that cannot be used together.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`. -or- `format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` is an empty string (""). -or- `input` does not contain a valid string representation of a date and time. -or- `format` is an empty string. -or- The hour component and the AM/PM designator in `input` do not agree.</exception>
  /// <returns>An object that is equivalent to the date and time that is contained in the `input` parameter, as specified by the `format`, `formatProvider`, and `styles` parameters.</returns>
  public static DateTimeOffset ParseExact(string input, string format, IFormatProvider formatProvider, DateTimeStyles styles);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTimeOffset` equivalent using the specified formats, culture-specific format information, and style. The format of the string representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <param name="formats">An array of format specifiers that define the expected formats of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`.</param>
  /// <exception cref="T:System.ArgumentException">The offset is greater than 14 hours or less than -14 hours. -or- `styles` includes an unsupported value. -or- The `styles` parameter contains `System.Globalization.DateTimeStyles` values that cannot be used together.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` is an empty string (""). -or- `input` does not contain a valid string representation of a date and time. -or- No element of `formats` contains a valid format specifier. -or- The hour component and the AM/PM designator in `input` do not agree.</exception>
  /// <returns>An object that is equivalent to the date and time that is contained in the `input` parameter, as specified by the `formats`, `formatProvider`, and `styles` parameters.</returns>
  public static DateTimeOffset ParseExact(string input, string[] formats, IFormatProvider formatProvider, DateTimeStyles styles);

  /// <summary>Subtracts a `System.DateTimeOffset` value that represents a specific date and time from the current `System.DateTimeOffset` object.</summary>
  /// <param name="value">An object that represents the value to subtract.</param>
  /// <returns>An object that specifies the interval between the two `System.DateTimeOffset` objects.</returns>
  public TimeSpan Subtract(DateTimeOffset value);

  /// <summary>Subtracts a specified time interval from the current `System.DateTimeOffset` object.</summary>
  /// <param name="value">The time interval to subtract.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTimeOffset` value is less than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` value is greater than `System.DateTimeOffset.MaxValue`.</exception>
  /// <returns>An object that is equal to the date and time represented by the current `System.DateTimeOffset` object, minus the time interval represented by `value`.</returns>
  public DateTimeOffset Subtract(TimeSpan value);

  /// <summary>Converts the value of the current `System.DateTimeOffset` object to a Windows file time.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting file time would represent a date and time before midnight on January 1, 1601 C.E. Coordinated Universal Time (UTC).</exception>
  /// <returns>The value of the current `System.DateTimeOffset` object, expressed as a Windows file time.</returns>
  public long ToFileTime();

  /// <summary>Converts the current `System.DateTimeOffset` object to a `System.DateTimeOffset` object that represents the local time.</summary>
  /// <returns>An object that represents the date and time of the current `System.DateTimeOffset` object converted to local time.</returns>
  public DateTimeOffset ToLocalTime();

  /// <summary>Converts the value of the current `System.DateTimeOffset` object to the date and time specified by an offset value.</summary>
  /// <param name="offset">The offset to convert the `System.DateTimeOffset` value to.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTimeOffset` object has a `System.DateTimeOffset.DateTime` value earlier than `System.DateTimeOffset.MinValue`. -or- The resulting `System.DateTimeOffset` object has a `System.DateTimeOffset.DateTime` value later than `System.DateTimeOffset.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than -14 hours. -or- `offset` is greater than 14 hours.</exception>
  /// <returns>An object that is equal to the original `System.DateTimeOffset` object (that is, their `System.DateTimeOffset.ToUniversalTime` methods return identical points in time) but whose `System.DateTimeOffset.Offset` property is set to `offset`.</returns>
  public DateTimeOffset ToOffset(TimeSpan offset);

  /// <summary>Converts the value of the current `System.DateTimeOffset` object to its equivalent string representation.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The date and time is outside the range of dates supported by the calendar used by the current culture.</exception>
  /// <returns>A string representation of a `System.DateTimeOffset` object that includes the offset appended at the end of the string.</returns>
  public string ToString();

  /// <summary>Converts the value of the current `System.DateTimeOffset` object to its equivalent string representation using the specified culture-specific formatting information.</summary>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The date and time is outside the range of dates supported by the calendar used by `formatProvider`.</exception>
  /// <returns>A string representation of the value of the current `System.DateTimeOffset` object, as specified by `formatProvider`.</returns>
  public string ToString(IFormatProvider formatProvider);

  /// <summary>Converts the value of the current `System.DateTimeOffset` object to its equivalent string representation using the specified format.</summary>
  /// <param name="format">A format string.</param>
  /// <exception cref="T:System.FormatException">The length of `format` is one, and it is not one of the standard format specifier characters defined for `System.Globalization.DateTimeFormatInfo`. -or- `format` does not contain a valid custom format pattern.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The date and time is outside the range of dates supported by the calendar used by the current culture.</exception>
  /// <returns>A string representation of the value of the current `System.DateTimeOffset` object, as specified by `format`.</returns>
  public string ToString(string format);

  /// <summary>Converts the value of the current `System.DateTimeOffset` object to its equivalent string representation using the specified format and culture-specific format information.</summary>
  /// <param name="format">A format string.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">The length of `format` is one, and it is not one of the standard format specifier characters defined for `System.Globalization.DateTimeFormatInfo`. -or- `format` does not contain a valid custom format pattern.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The date and time is outside the range of dates supported by the calendar used by `formatProvider`.</exception>
  /// <returns>A string representation of the value of the current `System.DateTimeOffset` object, as specified by `format` and `formatProvider`.</returns>
  public string ToString(string format, IFormatProvider formatProvider);

  /// <summary>Converts the current `System.DateTimeOffset` object to a `System.DateTimeOffset` value that represents the Coordinated Universal Time (UTC).</summary>
  /// <returns>An object that represents the date and time of the current `System.DateTimeOffset` object converted to Coordinated Universal Time (UTC).</returns>
  public DateTimeOffset ToUniversalTime();

  /// <summary>Returns the number of milliseconds that have elapsed since 1970-01-01T00:00:00.000Z.</summary>
  /// <returns>The number of milliseconds that have elapsed since 1970-01-01T00:00:00.000Z.</returns>
  public long ToUnixTimeMilliseconds();

  /// <summary>Returns the number of seconds that have elapsed since 1970-01-01T00:00:00Z.</summary>
  /// <returns>The number of seconds that have elapsed since 1970-01-01T00:00:00Z.</returns>
  public long ToUnixTimeSeconds();

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider formatProvider = default);

  /// <summary>Tries to format the value of the current datetime offset instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the charactes that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="formatProvider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider formatProvider = default);

  /// <summary>Tries to convert a specified span representation of a date and time to its `System.DateTimeOffset` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="input">A span containing the characters representing the date and time to convert.</param>
  /// <param name="result">When the method returns, contains the `System.DateTimeOffset` equivalent to the date and time of `input`, if the conversion succeeded, or `System.DateTimeOffset.MinValue`, if the conversion failed. The conversion fails if the `input` parameter is `null` or does not contain a valid string representation of a date and time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the `input` parameter is successfully converted; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> input, out DateTimeOffset result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out DateTimeOffset result);

  /// <summary>Tries to convert a specified span representation of a date and time to its `System.DateTimeOffset` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="input">A span containing the characters representing the date and time to convert.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`.</param>
  /// <param name="result">When the method returns, contains the `System.DateTimeOffset` value equivalent to the date and time of `input`, if the conversion succeeded, or `System.DateTimeOffset.MinValue`, if the conversion failed. The conversion fails if the `input` parameter is `null` or does not contain a valid string representation of a date and time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the `input` parameter is successfully converted; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> input, IFormatProvider formatProvider, DateTimeStyles styles, out DateTimeOffset result);

  /// <summary>Tries to converts a specified string representation of a date and time to its `System.DateTimeOffset` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <param name="result">When the method returns, contains the `System.DateTimeOffset` equivalent to the date and time of `input`, if the conversion succeeded, or `System.DateTimeOffset.MinValue`, if the conversion failed. The conversion fails if the `input` parameter is `null` or does not contain a valid string representation of a date and time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the `input` parameter is successfully converted; otherwise, `false`.</returns>
  public static bool TryParse(string input, out DateTimeOffset result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out DateTimeOffset result);

  /// <summary>Tries to convert a specified string representation of a date and time to its `System.DateTimeOffset` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <param name="formatProvider">An object that provides culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`.</param>
  /// <param name="result">When the method returns, contains the `System.DateTimeOffset` value equivalent to the date and time of `input`, if the conversion succeeded, or `System.DateTimeOffset.MinValue`, if the conversion failed. The conversion fails if the `input` parameter is `null` or does not contain a valid string representation of a date and time. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`styles` includes an undefined `System.Globalization.DateTimeStyles` value. -or- `System.Globalization.DateTimeStyles.NoCurrentDateDefault` is not supported. -or- `styles` includes mutually exclusive `System.Globalization.DateTimeStyles` values.</exception>
  /// <returns>`true` if the `input` parameter is successfully converted; otherwise, `false`.</returns>
  public static bool TryParse(string input, IFormatProvider formatProvider, DateTimeStyles styles, out DateTimeOffset result);

  /// <summary>Converts the representation of a date and time in a character span to its `System.DateTimeOffset` equivalent using the specified format, culture-specific format information, and style. The format of the date and time representation must match the specified format exactly.</summary>
  /// <param name="input">A span containing the characters that represent a date and time to convert.</param>
  /// <param name="format">A format specifier that defines the required format of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When the method returns, contains the `System.DateTimeOffset` equivalent to the date and time of `input`, if the conversion succeeded, or `System.DateTimeOffset.MinValue` if the conversion failed. The conversion fails if the</param>
  /// <exception cref="T:System.ArgumentException">`styles` includes an undefined `System.Globalization.DateTimeStyles` value. -or- `System.Globalization.DateTimeStyles.NoCurrentDateDefault` is not supported. -or- `styles` includes mutually exclusive `System.Globalization.DateTimeStyles` values.</exception>
  /// <returns>`true` if the `input` parameter is successfully converted; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> input, ReadOnlySpan<char> format, IFormatProvider formatProvider, DateTimeStyles styles, out DateTimeOffset result);

  /// <summary>Converts the representation of a date and time in a character span to its `System.DateTimeOffset` equivalent using the specified formats, culture-specific format information, and style. The format of the date and time representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A span containing the characters that represent a date and time to convert.</param>
  /// <param name="formats">A array of standard or custom format strings that define the acceptable formats of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of `input`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When the method returns, contains the `System.DateTimeOffset` equivalent to the date and time of `input`, if the conversion succeeded, or `System.DateTimeOffset.MinValue` if the conversion failed. The conversion fails if the</param>
  /// <exception cref="T:System.ArgumentException">`styles` includes an undefined `System.Globalization.DateTimeStyles` value. -or- `System.Globalization.DateTimeStyles.NoCurrentDateDefault` is not supported. -or- `styles` includes mutually exclusive `System.Globalization.DateTimeStyles` values.</exception>
  /// <returns>`true` if the `input` parameter is successfully converted; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> input, string[] formats, IFormatProvider formatProvider, DateTimeStyles styles, out DateTimeOffset result);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTimeOffset` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <param name="format">A format specifier that defines the required format of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of input. A typical value to specify is `None`.</param>
  /// <param name="result">When the method returns, contains the `System.DateTimeOffset` equivalent to the date and time of `input`, if the conversion succeeded, or `System.DateTimeOffset.MinValue`, if the conversion failed. The conversion fails if the `input` parameter is `null`, or does not contain a valid string representation of a date and time in the expected format defined by `format` and `provider`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`styles` includes an undefined `System.Globalization.DateTimeStyles` value. -or- `System.Globalization.DateTimeStyles.NoCurrentDateDefault` is not supported. -or- `styles` includes mutually exclusive `System.Globalization.DateTimeStyles` values.</exception>
  /// <returns>`true` if the `input` parameter is successfully converted; otherwise, `false`.</returns>
  public static bool TryParseExact(string input, string format, IFormatProvider formatProvider, DateTimeStyles styles, out DateTimeOffset result);

  /// <summary>Converts the specified string representation of a date and time to its `System.DateTimeOffset` equivalent using the specified array of formats, culture-specific format information, and style. The format of the string representation must match one of the specified formats exactly.</summary>
  /// <param name="input">A string that contains a date and time to convert.</param>
  /// <param name="formats">An array that defines the expected formats of `input`.</param>
  /// <param name="formatProvider">An object that supplies culture-specific formatting information about `input`.</param>
  /// <param name="styles">A bitwise combination of enumeration values that indicates the permitted format of input. A typical value to specify is `None`.</param>
  /// <param name="result">When the method returns, contains the `System.DateTimeOffset` equivalent to the date and time of `input`, if the conversion succeeded, or `System.DateTimeOffset.MinValue`, if the conversion failed. The conversion fails if the `input` does not contain a valid string representation of a date and time, or does not contain the date and time in the expected format defined by `formats`, or if `formats` is `null`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`styles` includes an undefined `System.Globalization.DateTimeStyles` value. -or- `System.Globalization.DateTimeStyles.NoCurrentDateDefault` is not supported. -or- `styles` includes mutually exclusive `System.Globalization.DateTimeStyles` values.</exception>
  /// <returns>`true` if the `input` parameter is successfully converted; otherwise, `false`.</returns>
  public static bool TryParseExact(string input, string[] formats, IFormatProvider formatProvider, DateTimeStyles styles, out DateTimeOffset result);
}
