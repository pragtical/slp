using System.Globalization;

/// <summary>Represents the Gregorian calendar.</summary>
public class GregorianCalendar : Calendar {

  /// <summary>Represents the current era. This field is constant.</summary>
  public const int ADEra;

  /// <summary>Gets a value that indicates whether the current calendar is solar-based, lunar-based, or a combination of both.</summary>
  /// <returns>Always returns `System.Globalization.CalendarAlgorithmType.SolarCalendar`.</returns>
  public CalendarAlgorithmType AlgorithmType { get; }

  /// <summary>Gets or sets the `System.Globalization.GregorianCalendarTypes` value that denotes the language version of the current `System.Globalization.GregorianCalendar`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified in a set operation is not a member of the `System.Globalization.GregorianCalendarTypes` enumeration.</exception>
  /// <exception cref="T:System.InvalidOperationException">In a set operation, the current instance is read-only.</exception>
  /// <returns>A `System.Globalization.GregorianCalendarTypes` value that denotes the language version of the current `System.Globalization.GregorianCalendar`.</returns>
  public GregorianCalendarTypes CalendarType { get; set; }

  /// <summary>Gets the list of eras in the `System.Globalization.GregorianCalendar`.</summary>
  /// <returns>An array of integers that represents the eras in the `System.Globalization.GregorianCalendar`.</returns>
  public int[] Eras { get; }

  /// <summary>Gets the latest date and time supported by the `System.Globalization.GregorianCalendar` type.</summary>
  /// <returns>The latest date and time supported by the `System.Globalization.GregorianCalendar` type, which is the last moment of December 31, 9999 C.E. and is equivalent to `System.DateTime.MaxValue`.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the earliest date and time supported by the `System.Globalization.GregorianCalendar` type.</summary>
  /// <returns>The earliest date and time supported by the `System.Globalization.GregorianCalendar` type, which is the first moment of January 1, 0001 C.E. and is equivalent to `System.DateTime.MinValue`.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Gets or sets the last year of a 100-year range that can be represented by a 2-digit year.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified in a set operation is less than 99. -or- The value specified in a set operation is greater than `MaxSupportedDateTime.Year`.</exception>
  /// <exception cref="T:System.InvalidOperationException">In a set operation, the current instance is read-only.</exception>
  /// <returns>The last year of a 100-year range that can be represented by a 2-digit year.</returns>
  public int TwoDigitYearMax { get; set; }

  /// <summary>Initializes a new instance of the `System.Globalization.GregorianCalendar` class using the default `System.Globalization.GregorianCalendarTypes` value.</summary>
  public GregorianCalendar();

  /// <summary>Initializes a new instance of the `System.Globalization.GregorianCalendar` class using the specified `System.Globalization.GregorianCalendarTypes` value.</summary>
  /// <param name="type">The `System.Globalization.GregorianCalendarTypes` value that denotes which language version of the calendar to create.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`type` is not a member of the `System.Globalization.GregorianCalendarTypes` enumeration.</exception>
  public GregorianCalendar(GregorianCalendarTypes type);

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
  /// <returns>The `System.DateTime` that results from adding the specified number of years to the specified `System.DateTime`.</returns>
  public DateTime AddYears(DateTime time, int years);

  /// <summary>Returns the day of the month in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 to 31 that represents the day of the month in `time`.</returns>
  public int GetDayOfMonth(DateTime time);

  /// <summary>Returns the day of the week in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>A `System.DayOfWeek` value that represents the day of the week in `time`.</returns>
  public DayOfWeek GetDayOfWeek(DateTime time);

  /// <summary>Returns the day of the year in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 to 366 that represents the day of the year in `time`.</returns>
  public int GetDayOfYear(DateTime time);

  /// <summary>Returns the number of days in the specified month in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 12 that represents the month.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` is outside the range supported by the calendar. -or- `year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar.</exception>
  /// <returns>The number of days in the specified month in the specified year in the specified era.</returns>
  public int GetDaysInMonth(int year, int month, int era);

  /// <summary>Returns the number of days in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` is outside the range supported by the calendar. -or- `year` is outside the range supported by the calendar.</exception>
  /// <returns>The number of days in the specified year in the specified era.</returns>
  public int GetDaysInYear(int year, int era);

  /// <summary>Returns the era in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer that represents the era in `time`.</returns>
  public int GetEra(DateTime time);

  /// <summary>Calculates the leap month for a specified year and era.</summary>
  /// <param name="year">A year.</param>
  /// <param name="era">An era. Specify either `System.Globalization.GregorianCalendar.ADEra` or `GregorianCalendar.Eras[Calendar.CurrentEra]`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than the Gregorian calendar year 1 or greater than the Gregorian calendar year 9999. -or- `era` is not `System.Globalization.GregorianCalendar.ADEra` or `GregorianCalendar.Eras[Calendar.CurrentEra]`.</exception>
  /// <returns>Always 0 because the Gregorian calendar does not recognize leap months.</returns>
  public int GetLeapMonth(int year, int era);

  /// <summary>Returns the month in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer from 1 to 12 that represents the month in `time`.</returns>
  public int GetMonth(DateTime time);

  /// <summary>Returns the number of months in the specified year in the specified era.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` is outside the range supported by the calendar. -or- `year` is outside the range supported by the calendar.</exception>
  /// <returns>The number of months in the specified year in the specified era.</returns>
  public int GetMonthsInYear(int year, int era);

  /// <summary>Returns the year in the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer that represents the year in `time`.</returns>
  public int GetYear(DateTime time);

  /// <summary>Determines whether the specified date in the specified era is a leap day.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 12 that represents the month.</param>
  /// <param name="day">An integer from 1 to 31 that represents the day.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` is outside the range supported by the calendar. -or- `year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `day` is outside the range supported by the calendar.</exception>
  /// <returns>`true` if the specified day is a leap day; otherwise, `false`.</returns>
  public bool IsLeapDay(int year, int month, int day, int era);

  /// <summary>Determines whether the specified month in the specified year in the specified era is a leap month.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="month">An integer from 1 to 12 that represents the month.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` is outside the range supported by the calendar. -or- `year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar.</exception>
  /// <returns>This method always returns `false`, unless overridden by a derived class.</returns>
  public bool IsLeapMonth(int year, int month, int era);

  /// <summary>Determines whether the specified year in the specified era is a leap year.</summary>
  /// <param name="year">An integer that represents the year.</param>
  /// <param name="era">An integer that represents the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` is outside the range supported by the calendar. -or- `year` is outside the range supported by the calendar.</exception>
  /// <returns>`true` if the specified year is a leap year; otherwise, `false`.</returns>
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
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` is outside the range supported by the calendar. -or- `year` is outside the range supported by the calendar. -or- `month` is outside the range supported by the calendar. -or- `day` is outside the range supported by the calendar. -or- `hour` is less than zero or greater than 23. -or- `minute` is less than zero or greater than 59. -or- `second` is less than zero or greater than 59. -or- `millisecond` is less than zero or greater than 999.</exception>
  /// <returns>The `System.DateTime` that is set to the specified date and time in the current era.</returns>
  public DateTime ToDateTime(int year, int month, int day, int hour, int minute, int second, int millisecond, int era);

  /// <summary>Converts the specified year to a four-digit year by using the `System.Globalization.GregorianCalendar.TwoDigitYearMax` property to determine the appropriate century.</summary>
  /// <param name="year">A two-digit or four-digit integer that represents the year to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is outside the range supported by the calendar.</exception>
  /// <returns>An integer that contains the four-digit representation of `year`.</returns>
  public int ToFourDigitYear(int year);
}
