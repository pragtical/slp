using System.Globalization;

/// <summary>Represents the Persian calendar.</summary>
public class PersianCalendar : Calendar {

  /// <summary>Represents the current era. This field is constant.</summary>
  public static int PersianEra;

  /// <summary>Gets a value indicating whether the current calendar is solar-based, lunar-based, or lunisolar-based.</summary>
  /// <returns>Always returns `System.Globalization.CalendarAlgorithmType.SolarCalendar`.</returns>
  public CalendarAlgorithmType AlgorithmType { get; }

  /// <summary>Gets the list of eras in a `System.Globalization.PersianCalendar` object.</summary>
  /// <returns>An array of integers that represents the eras in a `System.Globalization.PersianCalendar` object. The array consists of a single element having a value of `System.Globalization.PersianCalendar.PersianEra`.</returns>
  public int[] Eras { get; }

  /// <summary>Gets the latest date and time supported by the `System.Globalization.PersianCalendar` class.</summary>
  /// <returns>The latest date and time supported by the `System.Globalization.PersianCalendar` class.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the earliest date and time supported by the `System.Globalization.PersianCalendar` class.</summary>
  /// <returns>The earliest date and time supported by the `System.Globalization.PersianCalendar` class.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Gets or sets the last year of a 100-year range that can be represented by a 2-digit year.</summary>
  /// <exception cref="T:System.InvalidOperationException">This calendar is read-only.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value in a set operation is less than 100 or greater than 9378.</exception>
  /// <returns>The last year of a 100-year range that can be represented by a 2-digit year.</returns>
  public int TwoDigitYearMax { get; set; }

  /// <summary>Initializes a new instance of the `System.Globalization.PersianCalendar` class.</summary>
  public PersianCalendar();

  /// <summary>Returns a `System.DateTime` object that is offset the specified number of months from the specified `System.DateTime` object.</summary>
  /// <param name="time">The `System.DateTime` to which to add months.</param>
  /// <param name="months">The positive or negative number of months to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`months` is less than -120,000 or greater than 120,000.</exception>
  /// <returns>A `System.DateTime` object that represents the date yielded by adding the number of months specified by the `months` parameter to the date specified by the `time` parameter.</returns>
  public DateTime AddMonths(DateTime time, int months);

  /// <summary>Returns a `System.DateTime` object that is offset the specified number of years from the specified `System.DateTime` object.</summary>
  /// <param name="time">The `System.DateTime` to which to add years.</param>
  /// <param name="years">The positive or negative number of years to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting `System.DateTime` is outside the supported range.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`years` is less than -10,000 or greater than 10,000.</exception>
  /// <returns>The `System.DateTime` object that results from adding the specified number of years to the specified `System.DateTime` object.</returns>
  public DateTime AddYears(DateTime time, int years);

  /// <summary>Returns the day of the month in the specified `System.DateTime` object.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `time` parameter represents a date less than `System.Globalization.PersianCalendar.MinSupportedDateTime` or greater than `System.Globalization.PersianCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>An integer from 1 through 31 that represents the day of the month in the specified `System.DateTime` object.</returns>
  public int GetDayOfMonth(DateTime time);

  /// <summary>Returns the day of the week in the specified `System.DateTime` object.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>A `System.DayOfWeek` value that represents the day of the week in the specified `System.DateTime` object.</returns>
  public DayOfWeek GetDayOfWeek(DateTime time);

  /// <summary>Returns the day of the year in the specified `System.DateTime` object.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `time` parameter represents a date less than `System.Globalization.PersianCalendar.MinSupportedDateTime` or greater than `System.Globalization.PersianCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>An integer from 1 through 366 that represents the day of the year in the specified `System.DateTime` object.</returns>
  public int GetDayOfYear(DateTime time);

  /// <summary>Returns the number of days in the specified month of the specified year and era.</summary>
  /// <param name="year">An integer from 1 through 9378 that represents the year.</param>
  /// <param name="month">An integer that represents the month, and ranges from 1 through 12 if `year` is not 9378, or 1 through 10 if `year` is 9378.</param>
  /// <param name="era">An integer from 0 through 1 that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>The number of days in the specified month of the specified year and era.</returns>
  public int GetDaysInMonth(int year, int month, int era);

  /// <summary>Returns the number of days in the specified year of the specified era.</summary>
  /// <param name="year">An integer from 1 through 9378 that represents the year.</param>
  /// <param name="era">An integer from 0 through 1 that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by this calendar.</exception>
  /// <returns>The number of days in the specified year and era. The number of days is 365 in a common year or 366 in a leap year.</returns>
  public int GetDaysInYear(int year, int era);

  /// <summary>Returns the era in the specified `System.DateTime` object.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `time` parameter represents a date less than `System.Globalization.PersianCalendar.MinSupportedDateTime` or greater than `System.Globalization.PersianCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>Always returns `System.Globalization.PersianCalendar.PersianEra`.</returns>
  public int GetEra(DateTime time);

  /// <summary>Returns the leap month for a specified year and era.</summary>
  /// <param name="year">An integer from 1 through 9378 that represents the year to convert.</param>
  /// <param name="era">An integer from 0 through 1 that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by this calendar.</exception>
  /// <returns>The return value is always 0.</returns>
  public int GetLeapMonth(int year, int era);

  /// <summary>Returns the month in the specified `System.DateTime` object.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `time` parameter represents a date less than `System.Globalization.PersianCalendar.MinSupportedDateTime` or greater than `System.Globalization.PersianCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>An integer from 1 through 12 that represents the month in the specified `System.DateTime` object.</returns>
  public int GetMonth(DateTime time);

  /// <summary>Returns the number of months in the specified year of the specified era.</summary>
  /// <param name="year">An integer from 1 through 9378 that represents the year.</param>
  /// <param name="era">An integer from 0 through 1 that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by this calendar.</exception>
  /// <returns>Returns 10 if the `year` parameter is 9378; otherwise, always returns 12.</returns>
  public int GetMonthsInYear(int year, int era);

  /// <summary>Returns the year in the specified `System.DateTime` object.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `time` parameter represents a date less than `System.Globalization.PersianCalendar.MinSupportedDateTime` or greater than `System.Globalization.PersianCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>An integer from 1 through 9378 that represents the year in the specified `System.DateTime`.</returns>
  public int GetYear(DateTime time);

  /// <summary>Determines whether the specified date is a leap day.</summary>
  /// <param name="year">An integer from 1 through 9378 that represents the year.</param>
  /// <param name="month">An integer that represents the month and ranges from 1 through 12 if `year` is not 9378, or 1 through 10 if `year` is 9378.</param>
  /// <param name="day">An integer from 1 through 31 that represents the day.</param>
  /// <param name="era">An integer from 0 through 1 that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, `day`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>`true` if the specified day is a leap day; otherwise, `false`.</returns>
  public bool IsLeapDay(int year, int month, int day, int era);

  /// <summary>Determines whether the specified month in the specified year and era is a leap month.</summary>
  /// <param name="year">An integer from 1 through 9378 that represents the year.</param>
  /// <param name="month">An integer that represents the month and ranges from 1 through 12 if `year` is not 9378, or 1 through 10 if `year` is 9378.</param>
  /// <param name="era">An integer from 0 through 1 that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>Always returns `false` because the `System.Globalization.PersianCalendar` class does not support the notion of a leap month.</returns>
  public bool IsLeapMonth(int year, int month, int era);

  /// <summary>Determines whether the specified year in the specified era is a leap year.</summary>
  /// <param name="year">An integer from 1 through 9378 that represents the year.</param>
  /// <param name="era">An integer from 0 through 1 that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by this calendar.</exception>
  /// <returns>`true` if the specified year is a leap year; otherwise, `false`.</returns>
  public bool IsLeapYear(int year, int era);

  /// <summary>Returns a `System.DateTime` object that is set to the specified date, time, and era.</summary>
  /// <param name="year">An integer from 1 through 9378 that represents the year.</param>
  /// <param name="month">An integer from 1 through 12 that represents the month.</param>
  /// <param name="day">An integer from 1 through 31 that represents the day.</param>
  /// <param name="hour">An integer from 0 through 23 that represents the hour.</param>
  /// <param name="minute">An integer from 0 through 59 that represents the minute.</param>
  /// <param name="second">An integer from 0 through 59 that represents the second.</param>
  /// <param name="millisecond">An integer from 0 through 999 that represents the millisecond.</param>
  /// <param name="era">An integer from 0 through 1 that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, `day`, `hour`, `minute`, `second`, `millisecond`, or `era` is outside the range supported by this calendar.</exception>
  /// <returns>A `System.DateTime` object that is set to the specified date and time in the current era.</returns>
  public DateTime ToDateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int era);

  /// <summary>Converts the specified year to a four-digit year representation.</summary>
  /// <param name="year">An integer from 1 through 9378 that represents the year to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 0 or greater than 9378.</exception>
  /// <returns>An integer that contains the four-digit representation of `year`.</returns>
  public int ToFourDigitYear(int year);
}
