using System.Globalization;

/// <summary>Represents the Japanese calendar.</summary>
public class JapaneseCalendar : Calendar {

  /// <summary>Gets a value that indicates whether the current calendar is solar-based, lunar-based, or a combination of both.</summary>
  /// <returns>Always returns `System.Globalization.CalendarAlgorithmType.SolarCalendar`.</returns>
  public CalendarAlgorithmType AlgorithmType { get; }

  /// <summary>Gets the list of eras in the `System.Globalization.JapaneseCalendar`.</summary>
  /// <returns>An array of integers that represents the eras in the `System.Globalization.JapaneseCalendar`.</returns>
  public int[] Eras { get; }

  /// <summary>Gets the latest date and time supported by the current `System.Globalization.JapaneseCalendar` object.</summary>
  /// <returns>The latest date and time supported by the `System.Globalization.JapaneseCalendar` type, which is equivalent to the last moment of December 31, 9999 C.E. in the Gregorian calendar.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the earliest date and time supported by the current `System.Globalization.JapaneseCalendar` object.</summary>
  /// <returns>The earliest date and time supported by the `System.Globalization.JapaneseCalendar` type, which is equivalent to the first moment of September 8, 1868 C.E. in the Gregorian calendar.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Gets or sets the last year of a 100-year range that can be represented by a 2-digit year.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified in a set operation is less than 99. -or- The value specified in a set operation is greater than 8011 (or `MaxSupportedDateTime.Year`).</exception>
  /// <exception cref="T:System.InvalidOperationException">In a set operation, the current instance is read-only.</exception>
  /// <returns>The last year of a 100-year range that can be represented by a 2-digit year.</returns>
  public int TwoDigitYearMax { get; set; }

  /// <summary>Initializes a new instance of the `System.Globalization.JapaneseCalendar` class.</summary>
  /// <exception cref="T:System.TypeInitializationException">Unable to initialize a `System.Globalization.JapaneseCalendar` object because of missing culture information.</exception>
  public JapaneseCalendar();

  /// <summary>Returns a `System.DateTime` that is the specified number of months away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add months.</param>
  /// <param name="months">The number of months to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`months` is less than -120000. -or- `months` is greater than 120000.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of months to the specified `System.DateTime`.</returns>
  public DateTime AddMonths(DateTime time, int months);

  /// <summary>Returns a `System.DateTime` that is the specified number of years away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add years.</param>
  /// <param name="years">The number of years to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is outside the supported range of the `System.Globalization.JapaneseCalendar` type. -or- `years` is less than -10,000 or greater than 10,000.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of years to the specified `System.DateTime`.</returns>
  public DateTime AddYears(DateTime time, int years);

  /// <summary>Returns the day of the month in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 to 31 that represents the day of the month in the specified `System.DateTime`.</returns>
  public int GetDayOfMonth(DateTime time);

  /// <summary>Returns the day of the week in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>A `System.DayOfWeek` value that represents the day of the week in the specified `System.DateTime`.</returns>
  public DayOfWeek GetDayOfWeek(DateTime time);

  /// <summary>Returns the day of the year in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 to 366 that represents the day of the year in the specified `System.DateTime`.</returns>
  public int GetDayOfYear(DateTime time);

  /// <summary>Returns the number of days in the specified month in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 12 that represents the month.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>The number of days in the specified month in the specified year in the specified era.</returns>
  public int GetDaysInMonth(int year, int month, int era);

  /// <summary>Returns the number of days in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>The number of days in the specified year in the specified era.</returns>
  public int GetDaysInYear(int year, int era);

  /// <summary>Returns the era in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting `System.DateTime` is outside the supported range.</exception>
  /// <returns>An integer that represents the era in the specified `System.DateTime`.</returns>
  public int GetEra(DateTime time);

  /// <summary>Calculates the leap month for a specified year and era.</summary>
  /// <param name="year">A year.</param>
  /// <param name="era">An era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by the `System.Globalization.JapaneseCalendar` type.</exception>
  /// <returns>The return value is always 0 because the `System.Globalization.JapaneseCalendar` type does not support the notion of a leap month.</returns>
  public int GetLeapMonth(int year, int era);

  /// <summary>Returns the month in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 to 12 that represents the month in the specified `System.DateTime`.</returns>
  public int GetMonth(DateTime time);

  /// <summary>Returns the number of months in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>The return value is always 12.</returns>
  public int GetMonthsInYear(int year, int era);

  /// <summary>Returns the week of the year that includes the date in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <param name="rule">One of the `System.Globalization.CalendarWeekRule` values that defines a calendar week.</param>
  /// <param name="firstDayOfWeek">One of the `System.DayOfWeek` values that represents the first day of the week.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` or `firstDayOfWeek` is outside the range supported by the calendar. -or- `rule` is not a valid `System.Globalization.CalendarWeekRule` value.</exception>
  /// <returns>A 1-based integer that represents the week of the year that includes the date in the `time` parameter.</returns>
  public int GetWeekOfYear(DateTime time, CalendarWeekRule rule, DayOfWeek firstDayOfWeek);

  /// <summary>Returns the year in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer that represents the year in the specified `System.DateTime`.</returns>
  public int GetYear(DateTime time);

  /// <summary>Determines whether the specified date in the specified era is a leap day.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 12 that represents the month.</param>
  /// <param name="day">An integer from 1 to 31 that represents the day.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `day` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>`true`, if the specified day is a leap day; otherwise, `false`.</returns>
  public bool IsLeapDay(int year, int month, int day, int era);

  /// <summary>Determines whether the specified month in the specified year in the specified era is a leap month.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 12 that represents the month.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>This method always returns `false`, unless overridden by a derived class.</returns>
  public bool IsLeapMonth(int year, int month, int era);

  /// <summary>Determines whether the specified year in the specified era is a leap year.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>`true`, if the specified year is a leap year; otherwise, `false`.</returns>
  public bool IsLeapYear(int year, int era);

  /// <summary>Returns a `System.DateTime` that is set to the specified date and time in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 12 that represents the month.</param>
  /// <param name="day">An integer from 1 to 31 that represents the day.</param>
  /// <param name="hour">An integer from 0 to 23 that represents the hour.</param>
  /// <param name="minute">An integer from 0 to 59 that represents the minute.</param>
  /// <param name="second">An integer from 0 to 59 that represents the second.</param>
  /// <param name="millisecond">An integer from 0 to 999 that represents the millisecond.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `day` is outside the range supported by the calendar. -or- `hour` is less than zero or greater than 23. -or- `minute` is less than zero or greater than 59. -or- `second` is less than zero or greater than 59. -or- `millisecond` is less than zero or greater than 999. -or- `era` is outside the range supported by the calendar.</exception>
  /// <returns>The `System.DateTime` that is set to the specified date and time in the current era.</returns>
  public DateTime ToDateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int era);

  /// <summary>Converts the specified year to a four-digit year by using the `System.Globalization.JapaneseCalendar.TwoDigitYearMax` property to determine the appropriate century.</summary>
  /// <param name="year">An integer (usually two digits) that represents the year to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar.</exception>
  /// <returns>An integer that contains the four-digit representation of `year`.</returns>
  public int ToFourDigitYear(int year);
}
