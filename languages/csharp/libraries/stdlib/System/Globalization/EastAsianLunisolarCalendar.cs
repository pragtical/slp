using System.Globalization;

/// <summary>Represents a calendar that divides time into months, days, years, and eras, and has dates that are based on cycles of the sun and the moon.</summary>
public class EastAsianLunisolarCalendar : Calendar {

  /// <summary>Gets a value indicating whether the current calendar is solar-based, lunar-based, or a combination of both.</summary>
  /// <returns>Always returns `System.Globalization.CalendarAlgorithmType.LunisolarCalendar`.</returns>
  public CalendarAlgorithmType AlgorithmType { get; }

  /// <summary>Gets or sets the last year of a 100-year range that can be represented by a 2-digit year.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Globalization.EastAsianLunisolarCalendar` is read-only.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value in a set operation is less than 99 or greater than the maximum supported year in the current calendar.</exception>
  /// <returns>The last year of a 100-year range that can be represented by a 2-digit year.</returns>
  public int TwoDigitYearMax { get; set; }

  /// <summary>Calculates the date that is the specified number of months away from the specified date.</summary>
  /// <param name="time">The `System.DateTime` to which to add `months`.</param>
  /// <param name="months">The number of months to add.</param>
  /// <exception cref="T:System.ArgumentException">The result is outside the supported range of a `System.DateTime`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`months` is less than -120000 or greater than 120000. -or- `time` is less than `System.Globalization.Calendar.MinSupportedDateTime` or greater than `System.Globalization.Calendar.MaxSupportedDateTime`.</exception>
  /// <returns>A new `System.DateTime` that results from adding the specified number of months to the `time` parameter.</returns>
  public DateTime AddMonths(DateTime time, int months);

  /// <summary>Calculates the date that is the specified number of years away from the specified date.</summary>
  /// <param name="time">The `System.DateTime` to which to add `years`.</param>
  /// <param name="years">The number of years to add.</param>
  /// <exception cref="T:System.ArgumentException">The result is outside the supported range of a `System.DateTime`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is less than `System.Globalization.Calendar.MinSupportedDateTime` or greater than `System.Globalization.Calendar.MaxSupportedDateTime`.</exception>
  /// <returns>A new `System.DateTime` that results from adding the specified number of years to the `time` parameter.</returns>
  public DateTime AddYears(DateTime time, int years);

  /// <summary>Calculates the celestial stem of the specified year in the sexagenary (60-year) cycle.</summary>
  /// <param name="sexagenaryYear">An integer from 1 through 60 that represents a year in the sexagenary cycle.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sexagenaryYear` is less than 1 or greater than 60.</exception>
  /// <returns>A number from 1 through 10.</returns>
  public int GetCelestialStem(int sexagenaryYear);

  /// <summary>Calculates the day of the month in the specified date.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 through 31 that represents the day of the month specified in the `time` parameter.</returns>
  public int GetDayOfMonth(DateTime time);

  /// <summary>Calculates the day of the week in the specified date.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is less than `System.Globalization.Calendar.MinSupportedDateTime` or greater than `System.Globalization.Calendar.MaxSupportedDateTime`.</exception>
  /// <returns>One of the `System.DayOfWeek` values that represents the day of the week specified in the `time` parameter.</returns>
  public DayOfWeek GetDayOfWeek(DateTime time);

  /// <summary>Calculates the day of the year in the specified date.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 through 354 in a common year, or 1 through 384 in a leap year, that represents the day of the year specified in the `time` parameter.</returns>
  public int GetDayOfYear(DateTime time);

  /// <summary>Calculates the number of days in the specified month of the specified year and era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 through 12 in a common year, or 1 through 13 in a leap year, that represents the month.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>The number of days in the specified month of the specified year and era.</returns>
  public int GetDaysInMonth(int year, int month, int era);

  /// <summary>Calculates the number of days in the specified year and era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by this calendar.</exception>
  /// <returns>The number of days in the specified year and era.</returns>
  public int GetDaysInYear(int year, int era);

  /// <summary>Calculates the leap month for the specified year and era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <returns>A positive integer from 1 through 13 that indicates the leap month in the specified year and era. -or- Zero if this calendar does not support a leap month, or if the `year` and `era` parameters do not specify a leap year.</returns>
  public int GetLeapMonth(int year, int era);

  /// <summary>Returns the month in the specified date.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 to 13 that represents the month specified in the `time` parameter.</returns>
  public int GetMonth(DateTime time);

  /// <summary>Calculates the number of months in the specified year and era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by this calendar.</exception>
  /// <returns>The number of months in the specified year in the specified era. The return value is 12 months in a common year or 13 months in a leap year.</returns>
  public int GetMonthsInYear(int year, int era);

  /// <summary>Calculates the year in the sexagenary (60-year) cycle that corresponds to the specified date.</summary>
  /// <param name="time">A `System.DateTime` to read.</param>
  /// <returns>A number from 1 through 60 in the sexagenary cycle that corresponds to the `time` parameter.</returns>
  public int GetSexagenaryYear(DateTime time);

  /// <summary>Calculates the terrestrial branch of the specified year in the sexagenary (60-year) cycle.</summary>
  /// <param name="sexagenaryYear">An integer from 1 through 60 that represents a year in the sexagenary cycle.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sexagenaryYear` is less than 1 or greater than 60.</exception>
  /// <returns>An integer from 1 through 12.</returns>
  public int GetTerrestrialBranch(int sexagenaryYear);

  /// <summary>Returns the year in the specified date.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer that represents the year in the specified `System.DateTime`.</returns>
  public int GetYear(DateTime time);

  /// <summary>Determines whether the specified date in the specified era is a leap day.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 through 13 that represents the month.</param>
  /// <param name="day">An integer from 1 through 31 that represents the day.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, `day`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>`true` if the specified day is a leap day; otherwise, `false`.</returns>
  public bool IsLeapDay(int year, int month, int day, int era);

  /// <summary>Determines whether the specified month in the specified year and era is a leap month.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 through 13 that represents the month.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>`true` if the `month` parameter is a leap month; otherwise, `false`.</returns>
  public bool IsLeapMonth(int year, int month, int era);

  /// <summary>Determines whether the specified year in the specified era is a leap year.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by this calendar.</exception>
  /// <returns>`true` if the specified year is a leap year; otherwise, `false`.</returns>
  public bool IsLeapYear(int year, int era);

  /// <summary>Returns a `System.DateTime` that is set to the specified date, time, and era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 through 13 that represents the month.</param>
  /// <param name="day">An integer from 1 through 31 that represents the day.</param>
  /// <param name="hour">An integer from 0 through 23 that represents the hour.</param>
  /// <param name="minute">An integer from 0 through 59 that represents the minute.</param>
  /// <param name="second">An integer from 0 through 59 that represents the second.</param>
  /// <param name="millisecond">An integer from 0 through 999 that represents the millisecond.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, `day`, `hour`, `minute`, `second`, `millisecond`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>A `System.DateTime` that is set to the specified date, time, and era.</returns>
  public DateTime ToDateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int era);

  /// <summary>Converts the specified year to a four-digit year.</summary>
  /// <param name="year">A two-digit or four-digit integer that represents the year to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by this calendar.</exception>
  /// <returns>An integer that contains the four-digit representation of the `year` parameter.</returns>
  public int ToFourDigitYear(int year);
}
