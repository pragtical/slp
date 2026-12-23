using System.Globalization;

/// <summary>Represents the Saudi Hijri (Um Al Qura) calendar.</summary>
public class UmAlQuraCalendar : Calendar {

  /// <summary>Represents the current era. This field is constant.</summary>
  public const int UmAlQuraEra;

  /// <summary>Gets a value indicating whether the current calendar is solar-based, lunar-based, or a combination of both.</summary>
  /// <returns>Always returns `System.Globalization.CalendarAlgorithmType.LunarCalendar`.</returns>
  public CalendarAlgorithmType AlgorithmType { get; }

  /// <summary>Gets a list of the eras that are supported by the current `System.Globalization.UmAlQuraCalendar`.</summary>
  /// <returns>An array that consists of a single element having a value that is `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</returns>
  public int[] Eras { get; }

  /// <summary>Gets the latest date and time supported by this calendar.</summary>
  /// <returns>The latest date and time supported by the `System.Globalization.UmAlQuraCalendar` class, which is equivalent to the last moment of November 16, 2077 C.E. in the Gregorian calendar.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the earliest date and time supported by this calendar.</summary>
  /// <returns>The earliest date and time supported by the `System.Globalization.UmAlQuraCalendar` class, which is equivalent to the first moment of April 30, 1900 C.E. in the Gregorian calendar.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Gets or sets the last year of a 100-year range that can be represented by a 2-digit year.</summary>
  /// <exception cref="T:System.InvalidOperationException">This calendar is read-only.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">In a set operation, the Um Al Qura calendar year value is less than 1318 but not 99, or is greater than 1450.</exception>
  /// <returns>The last year of a 100-year range that can be represented by a 2-digit year.</returns>
  public int TwoDigitYearMax { get; set; }

  /// <summary>Initializes a new instance of the `System.Globalization.UmAlQuraCalendar` class.</summary>
  public UmAlQuraCalendar();

  /// <summary>Calculates a date that is a specified number of months away from a specified initial date.</summary>
  /// <param name="time">The date to which to add months. The `System.Globalization.UmAlQuraCalendar` class supports only dates from 04/30/1900 00.00.00 (Gregorian date) through 11/16/2077 23:59:59 (Gregorian date).</param>
  /// <param name="months">The positive or negative number of months to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting date is outside the range supported by the `System.Globalization.UmAlQuraCalendar` class.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`months` is less than -120,000 or greater than 120,000. -or- `time` is outside the range supported by this calendar.</exception>
  /// <returns>The date yielded by adding the number of months specified by the `months` parameter to the date specified by the `time` parameter.</returns>
  public DateTime AddMonths(DateTime time, int months);

  /// <summary>Calculates a date that is a specified number of years away from a specified initial date.</summary>
  /// <param name="time">The date to which to add years. The `System.Globalization.UmAlQuraCalendar` class supports only dates from 04/30/1900 00.00.00 (Gregorian date) through 11/16/2077 23:59:59 (Gregorian date).</param>
  /// <param name="years">The positive or negative number of years to add.</param>
  /// <exception cref="T:System.ArgumentException">The resulting date is outside the range supported by the `System.Globalization.UmAlQuraCalendar` class.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`years` is less than -10,000 or greater than 10,000. -or- `time` is outside the range supported by this calendar.</exception>
  /// <returns>The date yielded by adding the number of years specified by the `years` parameter to the date specified by the `time` parameter.</returns>
  public DateTime AddYears(DateTime time, int years);

  /// <summary>Calculates the day of the month on which a specified date occurs.</summary>
  /// <param name="time">The date value to read. The `System.Globalization.UmAlQuraCalendar` class supports only dates from 04/30/1900 00.00.00 (Gregorian date) through 11/16/2077 23:59:59 (Gregorian date).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is outside the range supported by this calendar.</exception>
  /// <returns>An integer from 1 through 30 that represents the day of the month specified by the `time` parameter.</returns>
  public int GetDayOfMonth(DateTime time);

  /// <summary>Calculates the day of the week on which a specified date occurs.</summary>
  /// <param name="time">The date value to read. The `System.Globalization.UmAlQuraCalendar` class supports only dates from 04/30/1900 00.00.00 (Gregorian date) through 11/16/2077 23:59:59 (Gregorian date).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is outside the range supported by this calendar.</exception>
  /// <returns>A `System.DayOfWeek` value that represents the day of the week specified by the `time` parameter.</returns>
  public DayOfWeek GetDayOfWeek(DateTime time);

  /// <summary>Calculates the day of the year on which a specified date occurs.</summary>
  /// <param name="time">The date value to read. The `System.Globalization.UmAlQuraCalendar` class supports only dates from 04/30/1900 00.00.00 (Gregorian date) through 11/16/2077 23:59:59 (Gregorian date).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is outside the range supported by this calendar.</exception>
  /// <returns>An integer from 1 through 355 that represents the day of the year specified by the `time` parameter.</returns>
  public int GetDayOfYear(DateTime time);

  /// <summary>Calculates the number of days in the specified month of the specified year and era.</summary>
  /// <param name="year">A year.</param>
  /// <param name="month">An integer from 1 through 12 that represents a month.</param>
  /// <param name="era">An era. Specify `UmAlQuraCalendar.Eras[UmAlQuraCalendar.CurrentEra]` or `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, or `era` is outside the range supported by the `System.Globalization.UmAlQuraCalendar` class.</exception>
  /// <returns>The number of days in the specified month in the specified year and era. The return value is 29 in a common year and 30 in a leap year.</returns>
  public int GetDaysInMonth(int year, int month, int era);

  /// <summary>Calculates the number of days in the specified year of the specified era.</summary>
  /// <param name="year">A year.</param>
  /// <param name="era">An era. Specify `UmAlQuraCalendar.Eras[UmAlQuraCalendar.CurrentEra]` or `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by the `System.Globalization.UmAlQuraCalendar` class.</exception>
  /// <returns>The number of days in the specified year and era. The number of days is 354 in a common year or 355 in a leap year.</returns>
  public int GetDaysInYear(int year, int era);

  /// <summary>Calculates the era in which a specified date occurs.</summary>
  /// <param name="time">The date value to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is outside the range supported by this calendar.</exception>
  /// <returns>Always returns the `System.Globalization.UmAlQuraCalendar.UmAlQuraEra` value.</returns>
  public int GetEra(DateTime time);

  /// <summary>Calculates the leap month for a specified year and era.</summary>
  /// <param name="year">A year.</param>
  /// <param name="era">An era. Specify `UmAlQuraCalendar.Eras[UmAlQuraCalendar.CurrentEra]` or `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1318 or greater than 1450. -or- `era` is not `UmAlQuraCalendar.Eras[UmAlQuraCalendar.CurrentEra]` or `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</exception>
  /// <returns>Always 0 because the `System.Globalization.UmAlQuraCalendar` class does not support leap months.</returns>
  public int GetLeapMonth(int year, int era);

  /// <summary>Calculates the month in which a specified date occurs.</summary>
  /// <param name="time">The date value to read. The `System.Globalization.UmAlQuraCalendar` class supports only dates from 04/30/1900 00.00.00 (Gregorian date) through 11/16/2077 23:59:59 (Gregorian date).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is outside the range supported by this calendar.</exception>
  /// <returns>An integer from 1 through 12 that represents the month in the date specified by the `time` parameter.</returns>
  public int GetMonth(DateTime time);

  /// <summary>Calculates the number of months in the specified year of the specified era.</summary>
  /// <param name="year">A year.</param>
  /// <param name="era">An era. Specify `UmAlQuaraCalendar.Eras[UmAlQuraCalendar.CurrentEra]` or `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by this calendar.</exception>
  /// <exception cref="T:System.ArgumentException">`era` is outside the range supported by this calendar.</exception>
  /// <returns>Always 12.</returns>
  public int GetMonthsInYear(int year, int era);

  /// <summary>Calculates the year of a date represented by a specified `System.DateTime`.</summary>
  /// <param name="time">The date value to read. The `System.Globalization.UmAlQuraCalendar` class supports only dates from 04/30/1900 00.00.00 (Gregorian date) through 11/16/2077 23:59:59 (Gregorian date).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is outside the range supported by this calendar.</exception>
  /// <returns>An integer that represents the year specified by the `time` parameter.</returns>
  public int GetYear(DateTime time);

  /// <summary>Determines whether the specified date is a leap day.</summary>
  /// <param name="year">A year.</param>
  /// <param name="month">An integer from 1 through 12 that represents a month.</param>
  /// <param name="day">An integer from 1 through 30 that represents a day.</param>
  /// <param name="era">An era. Specify `UmAlQuraCalendar.Eras[UmAlQuraCalendar.CurrentEra]` or `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, `day`, or `era` is outside the range supported by the `System.Globalization.UmAlQuraCalendar` class.</exception>
  /// <returns>`true` if the specified day is a leap day; otherwise, `false`. The return value is always `false` because the `System.Globalization.UmAlQuraCalendar` class does not support leap days.</returns>
  public bool IsLeapDay(int year, int month, int day, int era);

  /// <summary>Determines whether the specified month in the specified year and era is a leap month.</summary>
  /// <param name="year">A year.</param>
  /// <param name="month">An integer from 1 through 12 that represents a month.</param>
  /// <param name="era">An era. Specify `UmAlQuraCalendar.Eras[UmAlQuraCalendar.CurrentEra]` or `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, or `era` is outside the range supported by the `System.Globalization.UmAlQuraCalendar` class.</exception>
  /// <returns>Always `false` because the `System.Globalization.UmAlQuraCalendar` class does not support leap months.</returns>
  public bool IsLeapMonth(int year, int month, int era);

  /// <summary>Determines whether the specified year in the specified era is a leap year.</summary>
  /// <param name="year">A year.</param>
  /// <param name="era">An era. Specify `UmAlQuraCalendar.Eras[UmAlQuraCalendar.CurrentEra]` or `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` or `era` is outside the range supported by the `System.Globalization.UmAlQuraCalendar` class.</exception>
  /// <returns>`true` if the specified year is a leap year; otherwise, `false`.</returns>
  public bool IsLeapYear(int year, int era);

  /// <summary>Returns a `System.DateTime` that is set to the specified date, time, and era.</summary>
  /// <param name="year">A year.</param>
  /// <param name="month">An integer from 1 through 12 that represents a month.</param>
  /// <param name="day">An integer from 1 through 29 that represents a day.</param>
  /// <param name="hour">An integer from 0 through 23 that represents an hour.</param>
  /// <param name="minute">An integer from 0 through 59 that represents a minute.</param>
  /// <param name="second">An integer from 0 through 59 that represents a second.</param>
  /// <param name="millisecond">An integer from 0 through 999 that represents a millisecond.</param>
  /// <param name="era">An era. Specify `UmAlQuraCalendar.Eras[UmAlQuraCalendar.CurrentEra]` or `System.Globalization.UmAlQuraCalendar.UmAlQuraEra`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year`, `month`, `day`, or `era` is outside the range supported by the `System.Globalization.UmAlQuraCalendar` class. -or- `hour` is less than zero or greater than 23. -or- `minute` is less than zero or greater than 59. -or- `second` is less than zero or greater than 59. -or- `millisecond` is less than zero or greater than 999.</exception>
  /// <returns>The `System.DateTime` that is set to the specified date and time in the current era.</returns>
  public DateTime ToDateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int era);

  /// <summary>Converts the specified year to a four-digit year by using the `System.Globalization.UmAlQuraCalendar.TwoDigitYearMax` property to determine the appropriate century.</summary>
  /// <param name="year">A 2-digit year from 0 through 99, or a 4-digit Um Al Qura calendar year from 1318 through 1450.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by this calendar.</exception>
  /// <returns>If the `year` parameter is a 2-digit year, the return value is the corresponding 4-digit year. If the `year` parameter is a 4-digit year, the return value is the unchanged `year` parameter.</returns>
  public int ToFourDigitYear(int year);
}
