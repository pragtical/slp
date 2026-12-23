using System.Globalization;

/// <summary>Provides static members to support the ISO week date that is part of the ISO 8601 date and time standard issued by the International Organization for Standardization (ISO).</summary>
public class ISOWeek {

  /// <summary>Calculates the ISO week number of a given Gregorian date.</summary>
  /// <param name="date">A date in the Gregorian calendar.</param>
  /// <returns>A number between 1 and 53 representing the ISO week number of the given Gregorian date.</returns>
  public static int GetWeekOfYear(DateOnly date);

  /// <summary>Calculates the ISO week number of a given Gregorian date.</summary>
  /// <param name="date">A date in the Gregorian calendar.</param>
  /// <returns>A number between 1 and 53 representing the ISO week number of the given Gregorian date.</returns>
  public static int GetWeekOfYear(DateTime date);

  /// <summary>calculates the number of weeks in a given ISO week-numbering year.</summary>
  /// <param name="year">An ISO week-numbering year (also called an ISO year informally).</param>
  /// <returns>The number of ISO weeks in the year. Returns either 52 or 53.</returns>
  public static int GetWeeksInYear(int year);

  /// <summary>Calculates the ISO week-numbering year (also called ISO year informally) mapped to the input Gregorian date.</summary>
  /// <param name="date">A date in the Gregorian calendar.</param>
  /// <returns>The ISO week-numbering year, between 1 and 9999</returns>
  public static int GetYear(DateOnly date);

  /// <summary>Calculates the ISO week-numbering year (also called ISO year informally) mapped to the input Gregorian date.</summary>
  /// <param name="date">A date in the Gregorian calendar.</param>
  /// <returns>The ISO week-numbering year, between 1 and 9999</returns>
  public static int GetYear(DateTime date);

  /// <summary>Calculates the Gregorian date at which the week-numbering year will end.</summary>
  /// <param name="year">An ISO week-numbering year (also called an ISO year informally).</param>
  /// <returns>The Gregorian date at which the week-numbering year will end.</returns>
  public static DateTime GetYearEnd(int year);

  /// <summary>Calculates the Gregorian date at which the week-numbering year will start.</summary>
  /// <param name="year">An ISO week-numbering year (also called an ISO year informally).</param>
  /// <returns>The Gregorian date at which the week-numbering year will start.</returns>
  public static DateTime GetYearStart(int year);

  /// <summary>Maps the ISO week date represented by a specified ISO year, week number, and day of week to the equivalent Gregorian date.</summary>
  /// <param name="year">An ISO week-numbering year (also called an ISO year informally).</param>
  /// <param name="week">The ISO week number in the given ISO week-numbering year.</param>
  /// <param name="dayOfWeek">The day of week inside the given ISO week.</param>
  /// <returns>The Gregorian date equivalent to the input ISO week date.</returns>
  public static DateOnly ToDateOnly(int year, int week, DayOfWeek dayOfWeek);

  /// <summary>Maps the ISO week date represented by a specified ISO year, week number, and day of week to the equivalent Gregorian date.</summary>
  /// <param name="year">An ISO week-numbering year (also called an ISO year informally).</param>
  /// <param name="week">The ISO week number in the given ISO week-numbering year.</param>
  /// <param name="dayOfWeek">The day of week inside the given ISO week.</param>
  /// <returns>The Gregorian date equivalent to the input ISO week date.</returns>
  public static DateTime ToDateTime(int year, int week, DayOfWeek dayOfWeek);
}
