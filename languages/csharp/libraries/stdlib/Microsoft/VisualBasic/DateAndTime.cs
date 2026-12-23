using Microsoft.VisualBasic;

/// <summary>The `DateAndTime` module contains the procedures and properties used in date and time operations.</summary>
public class DateAndTime {

  /// <summary>Returns or sets a string value representing the current date according to your system.</summary>
  /// <exception cref="T:System.InvalidCastException">Invalid format used to set the value of `Microsoft.VisualBasic.DateAndTime.DateString`.</exception>
  /// <returns>Returns or sets a string value representing the current date according to your system.</returns>
  public static string DateString { get; set; }

  /// <summary>Returns a value containing the current date and time according to your system.</summary>
  /// <returns>The current date and time according to your system.</returns>
  public static DateTime Now { get; }

  /// <summary>Returns or sets a `Date` value containing the current time of day according to your system.</summary>
  /// <returns>Returns or sets a `Date` value containing the current time of day according to your system.</returns>
  public static DateTime TimeOfDay { get; set; }

  /// <summary>Returns a `System.Double` value representing the number of seconds elapsed since midnight.</summary>
  /// <returns>A value representing the number of seconds elapsed since midnight.</returns>
  public static double Timer { get; }

  /// <summary>Returns or sets a string value representing the current time of day according to your system.</summary>
  /// <exception cref="T:System.InvalidCastException">Invalid format used to set the value of `TimeString`.</exception>
  /// <returns>Returns or sets a string value representing the current time of day according to your system.</returns>
  public static string TimeString { get; set; }

  /// <summary>Returns or sets a `Date` value containing the current date according to your system.</summary>
  /// <returns>Returns or sets a `Date` value containing the current date according to your system.</returns>
  public static DateTime Today { get; set; }

  /// <summary>Returns a value containing a date and time value to which a specified time interval has been added.</summary>
  /// <param name="Interval">Required. A `Microsoft.VisualBasic.DateInterval` enumeration value or a string expression representing the time interval you want to add.</param>
  /// <param name="Number">Required. Floating-point expression representing the number of intervals you want to add. It can be positive (to get date/time values in the future) or negative (to get date/time values in the past). It can contain a fractional part when `Interval` specifies hours, minutes, or seconds. For other values of `Interval`, any fractional part of `Number` is ignored.</param>
  /// <param name="DateValue">Required. An expression representing the date and time to which the interval is to be added. `DateValue` itself is not changed in the calling program.</param>
  /// <exception cref="T:System.InvalidCastException">`DateValue` is not coercible to `Date`.</exception>
  /// <exception cref="T:System.ArgumentException">`Interval` is not valid.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Calculated date is before 00:00:00 on January 1 of the year 1, or later than 23:59:59 on December 31, 9999.</exception>
  /// <returns>A value containing a date and time value to which a specified time interval has been added.</returns>
  public static DateTime DateAdd(DateInterval Interval, double Number, DateTime DateValue);

  /// <summary>Returns a value containing a date and time value to which a specified time interval has been added.</summary>
  /// <param name="Interval">Required. A `Microsoft.VisualBasic.DateInterval` enumeration value or a string expression representing the time interval you want to add.</param>
  /// <param name="Number">Required. Floating-point expression representing the number of intervals you want to add. `Number` can be positive (to get date/time values in the future) or negative (to get date/time values in the past). It can contain a fractional part when `Interval` specifies hours, minutes, or seconds. For other values of `Interval`, any fractional part of `Number` is ignored.</param>
  /// <param name="DateValue">Required. An expression representing the date and time to which the interval is to be added. `DateValue` itself is not changed in the calling program.</param>
  /// <exception cref="T:System.InvalidCastException">`DateValue` is not coercible to `Date`.</exception>
  /// <exception cref="T:System.ArgumentException">`Interval` is not valid.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Calculated date is before 00:00:00 on January 1 of the year 1, or later than 23:59:59 on December 31, 9999.</exception>
  /// <returns>A value containing a date and time value to which a specified time interval has been added.</returns>
  public static DateTime DateAdd(string Interval, double Number, object DateValue);

  /// <summary>Subtracts `Date1` from `Date2` to give a long value specifying the number of time intervals between the two `Date` values.</summary>
  /// <param name="Interval">Required. A `Microsoft.VisualBasic.DateInterval` enumeration value or a string expression representing the time interval you want to use as the unit of difference between `Date1` and `Date2`.</param>
  /// <param name="Date1">Required. The first date/time value you want to use in the calculation.</param>
  /// <param name="Date2">Required. The second date/time value you want to use in the calculation.</param>
  /// <param name="DayOfWeek">Optional. A value chosen from the `Microsoft.VisualBasic.FirstDayOfWeek` enumeration that specifies the first day of the week. If not specified, `Microsoft.VisualBasic.FirstDayOfWeek.Sunday` is used.</param>
  /// <param name="WeekOfYear">Optional. A value chosen from the `Microsoft.VisualBasic.FirstWeekOfYear` enumeration that specifies the first week of the year. If not specified, `Microsoft.VisualBasic.FirstWeekOfYear.Jan1` is used.</param>
  /// <exception cref="T:System.ArgumentException">`Date1`, `Date2`, or `DayofWeek` is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">`Date1` or `Date2` is of an invalid type.</exception>
  /// <returns>A long value specifying the number of time intervals between two `Date` values.</returns>
  public static long DateDiff(DateInterval Interval, DateTime Date1, DateTime Date2, FirstDayOfWeek DayOfWeek = 1, FirstWeekOfYear WeekOfYear = 1);

  /// <summary>Subtracts `Date1` from `Date2` to give a long value specifying the number of time intervals between the two `Date` values.</summary>
  /// <param name="Interval">Required. A `Microsoft.VisualBasic.DateInterval` enumeration value or a string expression representing the time interval you want to use as the unit of difference between `Date1` and `Date2`.</param>
  /// <param name="Date1">Required. The first date/time value you want to use in the calculation.</param>
  /// <param name="Date2">Required. The second date/time value you want to use in the calculation.</param>
  /// <param name="DayOfWeek">Optional. A value chosen from the `Microsoft.VisualBasic.FirstDayOfWeek` enumeration that specifies the first day of the week. If not specified, `Microsoft.VisualBasic.FirstDayOfWeek.Sunday` is used.</param>
  /// <param name="WeekOfYear">Optional. A value chosen from the `Microsoft.VisualBasic.FirstWeekOfYear` enumeration that specifies the first week of the year. If not specified, `Microsoft.VisualBasic.FirstWeekOfYear.Jan1` is used.</param>
  /// <exception cref="T:System.ArgumentException">`Date1`, `Date2`, or `DayofWeek` is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">`Date1` or `Date2` is of an invalid type.</exception>
  /// <returns>A long value specifying the number of time intervals between two `Date` values.</returns>
  public static long DateDiff(string Interval, object Date1, object Date2, FirstDayOfWeek DayOfWeek = 1, FirstWeekOfYear WeekOfYear = 1);

  /// <summary>Returns an integer value containing the specified component of a given `Date` value.</summary>
  /// <param name="Interval">Required. A `Microsoft.VisualBasic.DateInterval` enumeration value or a string expression representing the part of the date/time value you want to return.</param>
  /// <param name="DateValue">Required. The `Date` value that you want to evaluate.</param>
  /// <param name="FirstDayOfWeekValue">Optional. A value chosen from the `Microsoft.VisualBasic.FirstDayOfWeek` enumeration that specifies the first day of the week. If not specified, `Microsoft.VisualBasic.FirstDayOfWeek.Sunday` is used.</param>
  /// <param name="FirstWeekOfYearValue">Optional. A value chosen from the `Microsoft.VisualBasic.FirstWeekOfYear` enumeration that specifies the first week of the year. If not specified, `Microsoft.VisualBasic.FirstWeekOfYear.Jan1` is used.</param>
  /// <exception cref="T:System.ArgumentException">`Interval` is not valid.</exception>
  /// <exception cref="T:System.InvalidCastException">`DateValue` is not coercible to `Date`.</exception>
  /// <returns>An integer value containing the specified component of a given `Date` value.</returns>
  public static int DatePart(DateInterval Interval, DateTime DateValue, FirstDayOfWeek FirstDayOfWeekValue = 1, FirstWeekOfYear FirstWeekOfYearValue = 1);

  /// <summary>Returns an value containing the specified component of a given `Date` value.</summary>
  /// <param name="Interval">Required. A `Microsoft.VisualBasic.DateInterval` enumeration value or a string expression representing the part of the date/time value you want to return.</param>
  /// <param name="DateValue">Required. A `Date` value that you want to evaluate.</param>
  /// <param name="DayOfWeek">Optional. A value chosen from the `Microsoft.VisualBasic.FirstDayOfWeek` enumeration that specifies the first day of the week. If not specified, `Microsoft.VisualBasic.FirstDayOfWeek.Sunday` is used.</param>
  /// <param name="WeekOfYear">Optional. A value chosen from the `Microsoft.VisualBasic.FirstWeekOfYear` enumeration that specifies the first week of the year. If not specified, `Microsoft.VisualBasic.FirstWeekOfYear.Jan1` is used.</param>
  /// <exception cref="T:System.ArgumentException">`Interval` is invalid.</exception>
  /// <exception cref="T:System.InvalidCastException">`DateValue` is not coercible to `Date`.</exception>
  /// <returns>An integer value containing the specified component of a given `Date` value.</returns>
  public static int DatePart(string Interval, object DateValue, FirstDayOfWeek DayOfWeek = 1, FirstWeekOfYear WeekOfYear = 1);

  /// <summary>Returns a `Date` value representing the specified year, month, and day, with the time information set to midnight (00:00:00).</summary>
  /// <param name="Year">Required. Integer expression from 1 through 9999. However, values below this range are also accepted. If `Year` is 0 through 99, it is interpreted as being between 1930 and 2029, as explained in the "Remarks" section. If `Year` is less than 1, it is subtracted from the current year.</param>
  /// <param name="Month">Required. Integer expression from 1 through 12. However, values outside this range are also accepted. The value of `Month` is offset by 1 and applied to January of the calculated year. In other words, (`Month` - 1) is added to January. The year is recalculated if necessary. The following results illustrate this effect: If `Month` is 1, the result is January of the calculated year. If `Month` is 0, the result is December of the previous year. If `Month` is -1, the result is November of the previous year. If `Month` is 13, the result is January of the following year.</param>
  /// <param name="Day">Required. Integer expression from 1 through 31. However, values outside this range are also accepted. The value of `Day` is offset by 1 and applied to the first day of the calculated month. In other words, (`Day` - 1) is added to the first of the month. The month and year are recalculated if necessary. The following results illustrate this effect: If `Day` is 1, the result is the first day of the calculated month. If `Day` is 0, the result is the last day of the previous month. If `Day` is -1, the result is the penultimate day of the previous month. If `Day` is past the end of the current month, the result is the appropriate day of the following month. For example, if `Month` is 4 and `Day` is 31, the result is May 1.</param>
  /// <returns>A value that represents the specified year, month, and day, with the time information set to midnight (00:00:00).</returns>
  public static DateTime DateSerial(int Year, int Month, int Day);

  /// <summary>Returns a `Date` value containing the date information represented by a string, with the time information set to midnight (00:00:00).</summary>
  /// <param name="StringDate">Required. string expression representing a date/time value from 00:00:00 on January 1 of the year 1 through 23:59:59 on December 31, 9999.</param>
  /// <exception cref="T:System.InvalidCastException">`StringDate` includes invalid time information.</exception>
  /// <returns>A `Date` value containing the date information represented by a string, with the time information set to midnight (00:00:00).</returns>
  public static DateTime DateValue(string StringDate);

  /// <summary>Returns an integer value from 1 through 31 representing the day of the month.</summary>
  /// <param name="DateValue">Required. A `Date` value from which you want to extract the day.</param>
  /// <returns>An integer value from 1 through 31 representing the day of the month.</returns>
  public static int Day(DateTime DateValue);

  /// <summary>Returns an integer value from 0 through 23 representing the hour of the day.</summary>
  /// <param name="TimeValue">Required. A `Date` value from which you want to extract the hour.</param>
  /// <returns>An integer value from 0 through 23 representing the hour of the day.</returns>
  public static int Hour(DateTime TimeValue);

  /// <summary>Returns an integer value from 0 through 59 representing the minute of the hour.</summary>
  /// <param name="TimeValue">Required. A `Date` value from which you want to extract the minute.</param>
  /// <returns>An integer value from 0 through 59 representing the minute of the hour.</returns>
  public static int Minute(DateTime TimeValue);

  /// <summary>Returns an integer value from 1 through 12 representing the month of the year.</summary>
  /// <param name="DateValue">Required. A `Date` value from which you want to extract the month.</param>
  /// <returns>An integer value from 1 through 12 representing the month of the year.</returns>
  public static int Month(DateTime DateValue);

  /// <summary>Returns a string value containing the name of the specified month.</summary>
  /// <param name="Month">Required. The numeric designation of the month, from 1 through 13; 1 indicates January and 12 indicates December. You can use the value 13 with a 13-month calendar. If your system is using a 12-month calendar and `Month` is 13, `MonthName` returns an empty string.</param>
  /// <param name="Abbreviate">Optional. `True` to abbreviate the month name; otherwise, `False`. The default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">`Month` is less than 1 or greater than 13.</exception>
  /// <returns>A string value containing the name of the specified month.</returns>
  public static string MonthName(int Month, bool Abbreviate = false);

  /// <summary>Returns an integer value from 0 through 59 representing the second of the minute.</summary>
  /// <param name="TimeValue">Required. A `Date` value from which you want to extract the second.</param>
  /// <returns>An integer value from 0 through 59 representing the second of the minute.</returns>
  public static int Second(DateTime TimeValue);

  /// <summary>Returns a `Date` value representing a specified hour, minute, and second, with the date information set relative to January 1 of the year 1.</summary>
  /// <param name="Hour">Required. Integer expression from 0 through 23. However, values outside this range are also accepted.</param>
  /// <param name="Minute">Required. Integer expression from 0 through 59. However, values outside this range are also accepted. The value of `Minute` is added to the calculated hour, so a negative value specifies minutes before that hour.</param>
  /// <param name="Second">Required. Integer expression from 0 through 59. However, values outside this range are also accepted. The value of `Second` is added to the calculated minute, so a negative value specifies seconds before that minute.</param>
  /// <exception cref="T:System.ArgumentException">An argument is outside the range -2,147,483,648 through 2,147,483,647</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Calculated time is less than negative 24 hours.</exception>
  /// <returns>A `Date` value representing a specified hour, minute, and second, with the date information set relative to January 1 of the year 1.</returns>
  public static DateTime TimeSerial(int Hour, int Minute, int Second);

  /// <summary>Returns a `Date` value containing the time information represented by a string, with the date information set to January 1 of the year 1.</summary>
  /// <param name="StringTime">Required. A string expression representing a date/time value from 00:00:00 on January 1 of the year 1 through 23:59:59 on December 31, 9999.</param>
  /// <exception cref="T:System.InvalidCastException">`StringTime` includes invalid date information.</exception>
  /// <returns>A `Date` value containing the time information represented by a string, with the date information set to January 1 of the year 1.</returns>
  public static DateTime TimeValue(string StringTime);

  /// <summary>Returns an integer value containing a number representing the day of the week.</summary>
  /// <param name="DateValue">Required. A `Date` value for which you want to determine the day of the week.</param>
  /// <param name="DayOfWeek">Optional. A value chosen from the `Microsoft.VisualBasic.FirstDayOfWeek` enumeration that specifies the first day of the week. If not specified, `Microsoft.VisualBasic.FirstDayOfWeek.Sunday` is used.</param>
  /// <exception cref="T:System.ArgumentException">`DayOfWeek` is less than 0 or more than 7.</exception>
  /// <returns>An integer value containing a number representing the day of the week.</returns>
  public static int Weekday(DateTime DateValue, FirstDayOfWeek DayOfWeek = 1);

  /// <summary>Returns a string value containing the name of the specified weekday.</summary>
  /// <param name="Weekday">Required. Integer. The numeric designation for the weekday, from 1 through 7; 1 indicates the first day of the week and 7 indicates the last day of the week. The identities of the first and last days depend on the setting of `FirstDayOfWeekValue`.</param>
  /// <param name="Abbreviate">Optional. `Boolean` value that indicates if the weekday name is to be abbreviated. If omitted, the default is `False`, which means the weekday name is not abbreviated.</param>
  /// <param name="FirstDayOfWeekValue">Optional. A value chosen from the `Microsoft.VisualBasic.FirstDayOfWeek` enumeration that specifies the first day of the week. If not specified, `FirstDayOfWeek.System` is used.</param>
  /// <exception cref="T:System.ArgumentException">`Weekday` is less than 1 or greater than 7, or `FirstDayOfWeekValue` is less than 0 or greater than 7.</exception>
  /// <returns>A string value containing the name of the specified weekday.</returns>
  public static string WeekdayName(int Weekday, bool Abbreviate = false, FirstDayOfWeek FirstDayOfWeekValue = 0);

  /// <summary>Returns an integer value from 1 through 9999 representing the year.</summary>
  /// <param name="DateValue">Required. A `Date` value from which you want to extract the year.</param>
  /// <returns>An integer value from 1 through 9999 representing the year.</returns>
  public static int Year(DateTime DateValue);
}
