using System.Globalization;

/// <summary>Represents time in divisions, such as weeks, months, and years.</summary>
public class Calendar {

  /// <summary>Represents the current era of the current calendar. The value of this field is 0.</summary>
  public const int CurrentEra;

  /// <summary>Gets a value indicating whether the current calendar is solar-based, lunar-based, or a combination of both.</summary>
  /// <returns>One of the `System.Globalization.CalendarAlgorithmType` values.</returns>
  public CalendarAlgorithmType AlgorithmType { get; }

  /// <summary>When overridden in a derived class, gets the list of eras in the current calendar.</summary>
  /// <returns>An array of integers that represents the eras in the current calendar.</returns>
  public int[] Eras { get; }

  /// <summary>Gets a value indicating whether this `System.Globalization.Calendar` object is read-only.</summary>
  /// <returns>`true` if this `System.Globalization.Calendar` object is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the latest date and time supported by this `System.Globalization.Calendar` object.</summary>
  /// <returns>The latest date and time supported by this calendar. The default is `System.DateTime.MaxValue`.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the earliest date and time supported by this `System.Globalization.Calendar` object.</summary>
  /// <returns>The earliest date and time supported by this calendar. The default is `System.DateTime.MinValue`.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Gets or sets the last year of a 100-year range that can be represented by a 2-digit year.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Globalization.Calendar` object is read-only.</exception>
  /// <returns>The last year of a 100-year range that can be represented by a 2-digit year.</returns>
  public int TwoDigitYearMax { get; set; }

  /// <summary>Returns a `System.DateTime` that is the specified number of days away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add days.</param>
  /// <param name="days">The number of days to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range of this calendar.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`days` is outside the supported range of the `System.DateTime` return value.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of days to the specified `System.DateTime`.</returns>
  public DateTime AddDays(DateTime time, int days);

  /// <summary>Returns a `System.DateTime` that is the specified number of hours away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add hours.</param>
  /// <param name="hours">The number of hours to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range of this calendar.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`hours` is outside the supported range of the `System.DateTime` return value.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of hours to the specified `System.DateTime`.</returns>
  public DateTime AddHours(DateTime time, int hours);

  /// <summary>Returns a `System.DateTime` that is the specified number of milliseconds away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to add milliseconds to.</param>
  /// <param name="milliseconds">The number of milliseconds to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range of this calendar.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`milliseconds` is outside the supported range of the `System.DateTime` return value.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of milliseconds to the specified `System.DateTime`.</returns>
  public DateTime AddMilliseconds(DateTime time, double milliseconds);

  /// <summary>Returns a `System.DateTime` that is the specified number of minutes away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add minutes.</param>
  /// <param name="minutes">The number of minutes to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range of this calendar.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`minutes` is outside the supported range of the `System.DateTime` return value.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of minutes to the specified `System.DateTime`.</returns>
  public DateTime AddMinutes(DateTime time, int minutes);

  /// <summary>When overridden in a derived class, returns a `System.DateTime` that is the specified number of months away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add months.</param>
  /// <param name="months">The number of months to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range of this calendar.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`months` is outside the supported range of the `System.DateTime` return value.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of months to the specified `System.DateTime`.</returns>
  public DateTime AddMonths(DateTime time, int months);

  /// <summary>Returns a `System.DateTime` that is the specified number of seconds away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add seconds.</param>
  /// <param name="seconds">The number of seconds to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range of this calendar.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`seconds` is outside the supported range of the `System.DateTime` return value.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of seconds to the specified `System.DateTime`.</returns>
  public DateTime AddSeconds(DateTime time, int seconds);

  /// <summary>Returns a `System.DateTime` that is the specified number of weeks away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add weeks.</param>
  /// <param name="weeks">The number of weeks to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range of this calendar.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`weeks` is outside the supported range of the `System.DateTime` return value.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of weeks to the specified `System.DateTime`.</returns>
  public DateTime AddWeeks(DateTime time, int weeks);

  /// <summary>When overridden in a derived class, returns a `System.DateTime` that is the specified number of years away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add years.</param>
  /// <param name="years">The number of years to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range of this calendar.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`years` is outside the supported range of the `System.DateTime` return value.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of years to the specified `System.DateTime`.</returns>
  public DateTime AddYears(DateTime time, int years);

  /// <summary>Creates a new object that is a copy of the current `System.Globalization.Calendar` object.</summary>
  /// <returns>A new instance of `System.Object` that is the memberwise clone of the current `System.Globalization.Calendar` object.</returns>
  public object Clone();

  /// <summary>When overridden in a derived class, returns the day of the month in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>A positive integer that represents the day of the month in the `time` parameter.</returns>
  public int GetDayOfMonth(DateTime time);

  /// <summary>When overridden in a derived class, returns the day of the week in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>A `System.DayOfWeek` value that represents the day of the week in the `time` parameter.</returns>
  public DayOfWeek GetDayOfWeek(DateTime time);

  /// <summary>When overridden in a derived class, returns the day of the year in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>A positive integer that represents the day of the year in the `time` parameter.</returns>
  public int GetDayOfYear(DateTime time);

  /// <summary>Returns the number of days in the specified month and year of the current era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">A positive integer that represents the month.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar.</exception>
  /// <returns>The number of days in the specified month in the specified year in the current era.</returns>
  public int GetDaysInMonth(int year, int month);

  /// <summary>When overridden in a derived class, returns the number of days in the specified month, year, and era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">A positive integer that represents the month.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>The number of days in the specified month in the specified year in the specified era.</returns>
  public int GetDaysInMonth(int year, int month, int era);

  /// <summary>Returns the number of days in the specified year of the current era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar.</exception>
  /// <returns>The number of days in the specified year in the current era.</returns>
  public int GetDaysInYear(int year);

  /// <summary>When overridden in a derived class, returns the number of days in the specified year and era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>The number of days in the specified year in the specified era.</returns>
  public int GetDaysInYear(int year, int era);

  /// <summary>When overridden in a derived class, returns the era of the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer that represents the era of `time`.</returns>
  public int GetEra(DateTime time);

  /// <summary>Returns the hours value in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 0 to 23 that represents the hour in `time`.</returns>
  public int GetHour(DateTime time);

  /// <summary>Calculates the leap month for a specified year.</summary>
  /// <param name="year">A year.</param>
  /// <returns>A positive integer that indicates the leap month in the specified year. -or- Zero if this calendar does not support a leap month or if the `year` parameter does not represent a leap year.</returns>
  public int GetLeapMonth(int year);

  /// <summary>Calculates the leap month for a specified year and era.</summary>
  /// <param name="year">A year.</param>
  /// <param name="era">An era.</param>
  /// <returns>A positive integer that indicates the leap month in the specified year and era. -or- Zero if this calendar does not support a leap month or if the `year` and `era` parameters do not specify a leap year.</returns>
  public int GetLeapMonth(int year, int era);

  /// <summary>Returns the milliseconds value in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>A double-precision floating-point number from 0 to 999 that represents the milliseconds in the `time` parameter.</returns>
  public double GetMilliseconds(DateTime time);

  /// <summary>Returns the minutes value in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 0 to 59 that represents the minutes in `time`.</returns>
  public int GetMinute(DateTime time);

  /// <summary>When overridden in a derived class, returns the month in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>A positive integer that represents the month in `time`.</returns>
  public int GetMonth(DateTime time);

  /// <summary>Returns the number of months in the specified year in the current era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar.</exception>
  /// <returns>The number of months in the specified year in the current era.</returns>
  public int GetMonthsInYear(int year);

  /// <summary>When overridden in a derived class, returns the number of months in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>The number of months in the specified year in the specified era.</returns>
  public int GetMonthsInYear(int year, int era);

  /// <summary>Returns the seconds value in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 0 to 59 that represents the seconds in `time`.</returns>
  public int GetSecond(DateTime time);

  /// <summary>Returns the week of the year that includes the date in the specified `System.DateTime` value.</summary>
  /// <param name="time">A date and time value.</param>
  /// <param name="rule">An enumeration value that defines a calendar week.</param>
  /// <param name="firstDayOfWeek">An enumeration value that represents the first day of the week.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is earlier than `System.Globalization.Calendar.MinSupportedDateTime` or later than `System.Globalization.Calendar.MaxSupportedDateTime`. -or- `firstDayOfWeek` is not a valid `System.DayOfWeek` value. -or- `rule` is not a valid `System.Globalization.CalendarWeekRule` value.</exception>
  /// <returns>A positive integer that represents the week of the year that includes the date in the `time` parameter.</returns>
  public int GetWeekOfYear(DateTime time, CalendarWeekRule rule, DayOfWeek firstDayOfWeek);

  /// <summary>When overridden in a derived class, returns the year in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer that represents the year in `time`.</returns>
  public int GetYear(DateTime time);

  /// <summary>Determines whether the specified date in the current era is a leap day.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">A positive integer that represents the month.</param>
  /// <param name="day">A positive integer that represents the day.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `day` is outside the range supported by the calendar.</exception>
  /// <returns>`true` if the specified day is a leap day; otherwise, `false`.</returns>
  public bool IsLeapDay(int year, int month, int day);

  /// <summary>When overridden in a derived class, determines whether the specified date in the specified era is a leap day.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">A positive integer that represents the month.</param>
  /// <param name="day">A positive integer that represents the day.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `day` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>`true` if the specified day is a leap day; otherwise, `false`.</returns>
  public bool IsLeapDay(int year, int month, int day, int era);

  /// <summary>Determines whether the specified month in the specified year in the current era is a leap month.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">A positive integer that represents the month.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar.</exception>
  /// <returns>`true` if the specified month is a leap month; otherwise, `false`.</returns>
  public bool IsLeapMonth(int year, int month);

  /// <summary>When overridden in a derived class, determines whether the specified month in the specified year in the specified era is a leap month.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">A positive integer that represents the month.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>`true` if the specified month is a leap month; otherwise, `false`.</returns>
  public bool IsLeapMonth(int year, int month, int era);

  /// <summary>Determines whether the specified year in the current era is a leap year.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar.</exception>
  /// <returns>`true` if the specified year is a leap year; otherwise, `false`.</returns>
  public bool IsLeapYear(int year);

  /// <summary>When overridden in a derived class, determines whether the specified year in the specified era is a leap year.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>`true` if the specified year is a leap year; otherwise, `false`.</returns>
  public bool IsLeapYear(int year, int era);

  /// <summary>Returns a read-only version of the specified `System.Globalization.Calendar` object.</summary>
  /// <param name="calendar">A `System.Globalization.Calendar` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`calendar` is `null`.</exception>
  /// <returns>The `System.Globalization.Calendar` object specified by the `calendar` parameter, if `calendar` is read-only. -or- A read-only memberwise clone of the `System.Globalization.Calendar` object specified by `calendar`, if `calendar` is not read-only.</returns>
  public static Calendar ReadOnly(Calendar calendar);

  /// <summary>Returns a `System.DateTime` that is set to the specified date and time in the current era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">A positive integer that represents the month.</param>
  /// <param name="day">A positive integer that represents the day.</param>
  /// <param name="hour">An integer from 0 to 23 that represents the hour.</param>
  /// <param name="minute">An integer from 0 to 59 that represents the minute.</param>
  /// <param name="second">An integer from 0 to 59 that represents the second.</param>
  /// <param name="millisecond">An integer from 0 to 999 that represents the millisecond.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `day` is outside the range supported by the calendar. -or- `hour` is less than zero or greater than 23. -or- `minute` is less than zero or greater than 59. -or- `second` is less than zero or greater than 59. -or- `millisecond` is less than zero or greater than 999.</exception>
  /// <returns>The `System.DateTime` that is set to the specified date and time in the current era.</returns>
  public DateTime ToDateTime(int year, int month, int day, int hour, int minute, int second, int millisecond);

  /// <summary>When overridden in a derived class, returns a `System.DateTime` that is set to the specified date and time in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">A positive integer that represents the month.</param>
  /// <param name="day">A positive integer that represents the day.</param>
  /// <param name="hour">An integer from 0 to 23 that represents the hour.</param>
  /// <param name="minute">An integer from 0 to 59 that represents the minute.</param>
  /// <param name="second">An integer from 0 to 59 that represents the second.</param>
  /// <param name="millisecond">An integer from 0 to 999 that represents the millisecond.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `day` is outside the range supported by the calendar. -or- `hour` is less than zero or greater than 23. -or- `minute` is less than zero or greater than 59. -or- `second` is less than zero or greater than 59. -or- `millisecond` is less than zero or greater than 999. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>The `System.DateTime` that is set to the specified date and time in the current era.</returns>
  public DateTime ToDateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int era);

  /// <summary>Converts the specified year to a four-digit year by using the `System.Globalization.Calendar.TwoDigitYearMax` property to determine the appropriate century.</summary>
  /// <param name="year">A two-digit or four-digit integer that represents the year to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar.</exception>
  /// <returns>An integer that contains the four-digit representation of `year`.</returns>
  public int ToFourDigitYear(int year);
}
