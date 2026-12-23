using System.Globalization;

/// <summary>Represents the Hebrew calendar.</summary>
public class HebrewCalendar : Calendar {

  /// <summary>Represents the current era. This field is constant.</summary>
  public static int HebrewEra;

  /// <summary>Gets a value that indicates whether the current calendar is solar-based, lunar-based, or a combination of both.</summary>
  /// <returns>Always returns `System.Globalization.CalendarAlgorithmType.LunisolarCalendar`.</returns>
  public CalendarAlgorithmType AlgorithmType { get; }

  /// <summary>Gets the list of eras in the `System.Globalization.HebrewCalendar`.</summary>
  /// <returns>An array of integers that represents the eras in the `System.Globalization.HebrewCalendar` type. The return value is always an array containing one element equal to `System.Globalization.HebrewCalendar.HebrewEra`.</returns>
  public int[] Eras { get; }

  /// <summary>Gets the latest date and time supported by the `System.Globalization.HebrewCalendar` type.</summary>
  /// <returns>The latest date and time supported by the `System.Globalization.HebrewCalendar` type, which is equivalent to the last moment of September, 29, 2239 C.E. in the Gregorian calendar.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the earliest date and time supported by the `System.Globalization.HebrewCalendar` type.</summary>
  /// <returns>The earliest date and time supported by the `System.Globalization.HebrewCalendar` type, which is equivalent to the first moment of January, 1, 1583 C.E. in the Gregorian calendar.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Gets or sets the last year of a 100-year range that can be represented by a 2-digit year.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Globalization.HebrewCalendar` object is read-only.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">In a set operation, the Hebrew calendar year value is less than 5343 but is not 99, or the year value is greater than 5999.</exception>
  /// <returns>The last year of a 100-year range that can be represented by a 2-digit year.</returns>
  public int TwoDigitYearMax { get; set; }

  /// <summary>Initializes a new instance of the `System.Globalization.HebrewCalendar` class.</summary>
  public HebrewCalendar();

  /// <summary>Returns a `System.DateTime` that is the specified number of months away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add `months`.</param>
  /// <param name="months">The number of months to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`months` is less than -120,000 or greater than 120,000.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of months to the specified `System.DateTime`.</returns>
  public DateTime AddMonths(DateTime time, int months);

  /// <summary>Returns a `System.DateTime` that is the specified number of years away from the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to which to add `years`.</param>
  /// <param name="years">The number of years to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range.</exception>
  /// <returns>The `System.DateTime` that results from adding the specified number of years to the specified `System.DateTime`.</returns>
  public DateTime AddYears(DateTime time, int years);

  /// <summary>Returns the day of the month in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 to 30 that represents the day of the month in the specified `System.DateTime`.</returns>
  public int GetDayOfMonth(DateTime time);

  /// <summary>Returns the day of the week in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>A `System.DayOfWeek` value that represents the day of the week in the specified `System.DateTime`.</returns>
  public DayOfWeek GetDayOfWeek(DateTime time);

  /// <summary>Returns the day of the year in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is earlier than September 17, 1583 in the Gregorian calendar, or greater than `System.Globalization.HebrewCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>An integer from 1 to 385 that represents the day of the year in the specified `System.DateTime`.</returns>
  public int GetDayOfYear(DateTime time);

  /// <summary>Returns the number of days in the specified month in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 13 that represents the month.</param>
  /// <param name="era">An integer that represents the era. Specify either `System.Globalization.HebrewCalendar.HebrewEra` or `Calendar.Eras[Calendar.CurrentEra]`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, or `era` is outside the range supported by the current `System.Globalization.HebrewCalendar` object.</exception>
  /// <returns>The number of days in the specified month in the specified year in the specified era.</returns>
  public int GetDaysInMonth(int year, int month, int era);

  /// <summary>Returns the number of days in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era. Specify either `System.Globalization.HebrewCalendar.HebrewEra` or `HebrewCalendar.Eras[Calendar.CurrentEra]`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by the current `System.Globalization.HebrewCalendar` object.</exception>
  /// <returns>The number of days in the specified year in the specified era.</returns>
  public int GetDaysInYear(int year, int era);

  /// <summary>Returns the era in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer that represents the era in the specified `System.DateTime`. The return value is always `System.Globalization.HebrewCalendar.HebrewEra`.</returns>
  public int GetEra(DateTime time);

  /// <summary>Calculates the leap month for a specified year and era.</summary>
  /// <param name="year">A year.</param>
  /// <param name="era">An era. Specify either `System.Globalization.HebrewCalendar.HebrewEra` or `HebrewCalendar.Eras[Calendar.CurrentEra]`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` is not `System.Globalization.HebrewCalendar.HebrewEra` or `HebrewCalendar.Eras[Calendar.CurrentEra]`. -or- `year` is less than the Hebrew calendar year 5343 or greater than the Hebrew calendar year 5999.</exception>
  /// <returns>A positive integer that indicates the leap month in the specified year and era. The return value is 7 if the `year` and `era` parameters specify a leap year, or 0 if the year is not a leap year.</returns>
  public int GetLeapMonth(int year, int era);

  /// <summary>Returns the month in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is less than `System.Globalization.HebrewCalendar.MinSupportedDateTime` or greater than `System.Globalization.HebrewCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>An integer from 1 to 13 that represents the month in the specified `System.DateTime`.</returns>
  public int GetMonth(DateTime time);

  /// <summary>Returns the number of months in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era. Specify either `System.Globalization.HebrewCalendar.HebrewEra` or `HebrewCalendar.Eras[Calendar.CurrentEra]`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by the current `System.Globalization.HebrewCalendar` object.</exception>
  /// <returns>The number of months in the specified year in the specified era. The return value is either 12 in a common year, or 13 in a leap year.</returns>
  public int GetMonthsInYear(int year, int era);

  /// <summary>Returns the year in the specified `System.DateTime` value.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is outside the range supported by the current `System.Globalization.HebrewCalendar` object.</exception>
  /// <returns>An integer that represents the year in the specified `System.DateTime` value.</returns>
  public int GetYear(DateTime time);

  /// <summary>Determines whether the specified date in the specified era is a leap day.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 13 that represents the month.</param>
  /// <param name="day">An integer from 1 to 30 that represents the day.</param>
  /// <param name="era">An integer that represents the era. Specify either `System.Globalization.HebrewCalendar.HebrewEra` or `HebrewCalendar.Eras[Calendar.CurrentEra]`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, `day`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>`true` if the specified day is a leap day; otherwise, `false`.</returns>
  public bool IsLeapDay(int year, int month, int day, int era);

  /// <summary>Determines whether the specified month in the specified year in the specified era is a leap month.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 13 that represents the month.</param>
  /// <param name="era">An integer that represents the era. Specify either `System.Globalization.HebrewCalendar.HebrewEra` or `HebrewCalendar.Eras[Calendar.CurrentEra]`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>`true` if the specified month is a leap month; otherwise, `false`.</returns>
  public bool IsLeapMonth(int year, int month, int era);

  /// <summary>Determines whether the specified year in the specified era is a leap year.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era. Specify either `System.Globalization.HebrewCalendar.HebrewEra` or `HebrewCalendar.Eras[Calendar.CurrentEra]`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by this calendar.</exception>
  /// <returns>`true` if the specified year is a leap year; otherwise, `false`.</returns>
  public bool IsLeapYear(int year, int era);

  /// <summary>Returns a `System.DateTime` that is set to the specified date and time in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 13 that represents the month.</param>
  /// <param name="day">An integer from 1 to 30 that represents the day.</param>
  /// <param name="hour">An integer from 0 to 23 that represents the hour.</param>
  /// <param name="minute">An integer from 0 to 59 that represents the minute.</param>
  /// <param name="second">An integer from 0 to 59 that represents the second.</param>
  /// <param name="millisecond">An integer from 0 to 999 that represents the millisecond.</param>
  /// <param name="era">An integer that represents the era. Specify either `System.Globalization.HebrewCalendar.HebrewEra` or `HebrewCalendar.Eras[Calendar.CurrentEra]`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, `day` or `era` is outside the range supported by the current `System.Globalization.HebrewCalendar` object. -or- `hour` is less than 0 or greater than 23. -or- `minute` is less than 0 or greater than 59. -or- `second` is less than 0 or greater than 59. -or- `millisecond` is less than 0 or greater than 999.</exception>
  /// <returns>The `System.DateTime` that is set to the specified date and time in the current era.</returns>
  public DateTime ToDateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int era);

  /// <summary>Converts the specified year to a 4-digit year by using the `System.Globalization.HebrewCalendar.TwoDigitYearMax` property to determine the appropriate century.</summary>
  /// <param name="year">A 2-digit year from 0 through 99, or a 4-digit Hebrew calendar year from 5343 through 5999.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 0. -or- `year` is less than `System.Globalization.HebrewCalendar.MinSupportedDateTime` or greater than `System.Globalization.HebrewCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>If the `year` parameter is a 2-digit year, the return value is the corresponding 4-digit year. If the `year` parameter is a 4-digit year, the return value is the unchanged `year` parameter.</returns>
  public int ToFourDigitYear(int year);
}
