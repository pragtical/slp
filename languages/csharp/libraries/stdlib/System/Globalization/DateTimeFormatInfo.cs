using System.Globalization;

/// <summary>Provides culture-specific information about the format of date and time values.</summary>
public class DateTimeFormatInfo {

  /// <summary>Gets or sets a one-dimensional array of type `System.String` containing the culture-specific abbreviated names of the days of the week.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set to an array that is multidimensional or that has a length that is not exactly 7.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>A one-dimensional array of type `System.String` containing the culture-specific abbreviated names of the days of the week. The array for `System.Globalization.DateTimeFormatInfo.InvariantInfo` contains "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", and "Sat".</returns>
  public string[] AbbreviatedDayNames { get; set; }

  /// <summary>Gets or sets a string array of abbreviated month names associated with the current `System.Globalization.DateTimeFormatInfo` object.</summary>
  /// <exception cref="T:System.ArgumentException">In a set operation, the array is multidimensional or has a length that is not exactly 13.</exception>
  /// <exception cref="T:System.ArgumentNullException">In a set operation, the array or one of the elements of the array is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">In a set operation, the current `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>An array of abbreviated month names.</returns>
  public string[] AbbreviatedMonthGenitiveNames { get; set; }

  /// <summary>Gets or sets a one-dimensional string array that contains the culture-specific abbreviated names of the months.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set to an array that is multidimensional or that has a length that is not exactly 13.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>A one-dimensional string array with 13 elements that contains the culture-specific abbreviated names of the months. For 12-month calendars, the 13th element of the array is an empty string. The array for `System.Globalization.DateTimeFormatInfo.InvariantInfo` contains "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec", and "".</returns>
  public string[] AbbreviatedMonthNames { get; set; }

  /// <summary>Gets or sets the string designator for hours that are "ante meridiem" (before noon).</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The string designator for hours that are ante meridiem. The default for `System.Globalization.DateTimeFormatInfo.InvariantInfo` is "AM".</returns>
  public string AMDesignator { get; set; }

  /// <summary>Gets or sets the calendar to use for the current culture.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a `System.Globalization.Calendar` object that is not valid for the current culture.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The calendar to use for the current culture. The default for `System.Globalization.DateTimeFormatInfo.InvariantInfo` is a `System.Globalization.GregorianCalendar` object.</returns>
  public Calendar Calendar { get; set; }

  /// <summary>Gets or sets a value that specifies which rule is used to determine the first calendar week of the year.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is not a valid `System.Globalization.CalendarWeekRule` value.</exception>
  /// <exception cref="T:System.InvalidOperationException">In a set operation, the current `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>A value that determines the first calendar week of the year. The default for `System.Globalization.DateTimeFormatInfo.InvariantInfo` is `System.Globalization.CalendarWeekRule.FirstDay`.</returns>
  public CalendarWeekRule CalendarWeekRule { get; set; }

  /// <summary>Gets a read-only `System.Globalization.DateTimeFormatInfo` object that formats values based on the current culture.</summary>
  /// <returns>A read-only `System.Globalization.DateTimeFormatInfo` object based on the `System.Globalization.CultureInfo` object for the current thread.</returns>
  public static DateTimeFormatInfo CurrentInfo { get; }

  /// <summary>Gets or sets the string that separates the components of a date, that is, the year, month, and day.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The string that separates the components of a date, that is, the year, month, and day. The default for `System.Globalization.DateTimeFormatInfo.InvariantInfo` is "/".</returns>
  public string DateSeparator { get; set; }

  /// <summary>Gets or sets a one-dimensional string array that contains the culture-specific full names of the days of the week.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set to an array that is multidimensional or that has a length that is not exactly 7.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>A one-dimensional string array that contains the culture-specific full names of the days of the week. The array for `System.Globalization.DateTimeFormatInfo.InvariantInfo` contains "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", and "Saturday".</returns>
  public string[] DayNames { get; set; }

  /// <summary>Gets or sets the first day of the week.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is not a valid `System.DayOfWeek` value.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>An enumeration value that represents the first day of the week. The default for `System.Globalization.DateTimeFormatInfo.InvariantInfo` is `System.DayOfWeek.Sunday`.</returns>
  public DayOfWeek FirstDayOfWeek { get; set; }

  /// <summary>Gets or sets the custom format string for a long date and long time value.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The custom format string for a long date and long time value.</returns>
  public string FullDateTimePattern { get; set; }

  /// <summary>Gets the default read-only `System.Globalization.DateTimeFormatInfo` object that is culture-independent (invariant).</summary>
  /// <returns>A read-only object that is culture-independent (invariant).</returns>
  public static DateTimeFormatInfo InvariantInfo { get; }

  /// <summary>Gets a value indicating whether the `System.Globalization.DateTimeFormatInfo` object is read-only.</summary>
  /// <returns>`true` if the `System.Globalization.DateTimeFormatInfo` object is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the custom format string for a long date value.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The custom format string for a long date value.</returns>
  public string LongDatePattern { get; set; }

  /// <summary>Gets or sets the custom format string for a long time value.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The format pattern for a long time value.</returns>
  public string LongTimePattern { get; set; }

  /// <summary>Gets or sets the custom format string for a month and day value.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The custom format string for a month and day value.</returns>
  public string MonthDayPattern { get; set; }

  /// <summary>Gets or sets a string array of month names associated with the current `System.Globalization.DateTimeFormatInfo` object.</summary>
  /// <exception cref="T:System.ArgumentException">In a set operation, the array is multidimensional or has a length that is not exactly 13.</exception>
  /// <exception cref="T:System.ArgumentNullException">In a set operation, the array or one of its elements is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">In a set operation, the current `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>A string array of month names.</returns>
  public string[] MonthGenitiveNames { get; set; }

  /// <summary>Gets or sets a one-dimensional array of type `System.String` containing the culture-specific full names of the months.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set to an array that is multidimensional or that has a length that is not exactly 13.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>A one-dimensional array of type `System.String` containing the culture-specific full names of the months. In a 12-month calendar, the 13th element of the array is an empty string. The array for `System.Globalization.DateTimeFormatInfo.InvariantInfo` contains "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December", and "".</returns>
  public string[] MonthNames { get; set; }

  /// <summary>Gets the native name of the calendar associated with the current `System.Globalization.DateTimeFormatInfo` object.</summary>
  /// <returns>The native name of the calendar used in the culture associated with the current `System.Globalization.DateTimeFormatInfo` object if that name is available, or the empty string ("") if the native calendar name is not available.</returns>
  public string NativeCalendarName { get; }

  /// <summary>Gets or sets the string designator for hours that are "post meridiem" (after noon).</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The string designator for hours that are "post meridiem" (after noon). The default for `System.Globalization.DateTimeFormatInfo.InvariantInfo` is "PM".</returns>
  public string PMDesignator { get; set; }

  /// <summary>Gets the custom format string for a time value that is based on the Internet Engineering Task Force (IETF) Request for Comments (RFC) 1123 specification.</summary>
  /// <returns>The custom format string for a time value that is based on the IETF RFC 1123 specification.</returns>
  public string RFC1123Pattern { get; }

  /// <summary>Gets or sets the custom format string for a short date value.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The custom format string for a short date value.</returns>
  public string ShortDatePattern { get; set; }

  /// <summary>Gets or sets a string array of the shortest abbreviated day names associated with the current `System.Globalization.DateTimeFormatInfo` object.</summary>
  /// <exception cref="T:System.ArgumentException">In a set operation, the array does not have exactly seven elements.</exception>
  /// <exception cref="T:System.ArgumentNullException">In a set operation, the value array or one of the elements of the value array is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">In a set operation, the current `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>A string array of day names.</returns>
  public string[] ShortestDayNames { get; set; }

  /// <summary>Gets or sets the custom format string for a short time value.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The custom format string for a short time value.</returns>
  public string ShortTimePattern { get; set; }

  /// <summary>Gets the custom format string for a sortable date and time value.</summary>
  /// <returns>The custom format string for a sortable date and time value.</returns>
  public string SortableDateTimePattern { get; }

  /// <summary>Gets or sets the string that separates the components of time, that is, the hour, minutes, and seconds.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The string that separates the components of time. The default for `System.Globalization.DateTimeFormatInfo.InvariantInfo` is ":".</returns>
  public string TimeSeparator { get; set; }

  /// <summary>Gets the custom format string for a universal, sortable date and time string, as defined by ISO 8601.</summary>
  /// <returns>The custom format string for a universal, sortable date and time string.</returns>
  public string UniversalSortableDateTimePattern { get; }

  /// <summary>Gets or sets the custom format string for a year and month value.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  /// <returns>The custom format string for a year and month value.</returns>
  public string YearMonthPattern { get; set; }

  /// <summary>Initializes a new writable instance of the `System.Globalization.DateTimeFormatInfo` class that is culture-independent (invariant).</summary>
  public DateTimeFormatInfo();

  /// <summary>Creates a shallow copy of the `System.Globalization.DateTimeFormatInfo`.</summary>
  /// <returns>A new `System.Globalization.DateTimeFormatInfo` object copied from the original `System.Globalization.DateTimeFormatInfo`.</returns>
  public object Clone();

  /// <summary>Returns the culture-specific abbreviated name of the specified day of the week based on the culture associated with the current `System.Globalization.DateTimeFormatInfo` object.</summary>
  /// <param name="dayofweek">A `System.DayOfWeek` value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`dayofweek` is not a valid `System.DayOfWeek` value.</exception>
  /// <returns>The culture-specific abbreviated name of the day of the week represented by `dayofweek`.</returns>
  public string GetAbbreviatedDayName(DayOfWeek dayofweek);

  /// <summary>Returns the string containing the abbreviated name of the specified era, if an abbreviation exists.</summary>
  /// <param name="era">The integer representing the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` does not represent a valid era in the calendar specified in the `System.Globalization.DateTimeFormatInfo.Calendar` property.</exception>
  /// <returns>A string containing the abbreviated name of the specified era, if an abbreviation exists. -or- A string containing the full name of the era, if an abbreviation does not exist.</returns>
  public string GetAbbreviatedEraName(int era);

  /// <summary>Returns the culture-specific abbreviated name of the specified month based on the culture associated with the current `System.Globalization.DateTimeFormatInfo` object.</summary>
  /// <param name="month">An integer from 1 through 13 representing the name of the month to retrieve.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`month` is less than 1 or greater than 13.</exception>
  /// <returns>The culture-specific abbreviated name of the month represented by `month`.</returns>
  public string GetAbbreviatedMonthName(int month);

  /// <summary>Returns all the standard patterns in which date and time values can be formatted.</summary>
  /// <returns>An array that contains the standard patterns in which date and time values can be formatted.</returns>
  public string[] GetAllDateTimePatterns();

  /// <summary>Returns all the patterns in which date and time values can be formatted using the specified standard format string.</summary>
  /// <param name="format">A standard format string.</param>
  /// <exception cref="T:System.ArgumentException">`format` is not a valid standard format string.</exception>
  /// <returns>An array containing the standard patterns in which date and time values can be formatted using the specified format string.</returns>
  public string[] GetAllDateTimePatterns(char format);

  /// <summary>Returns the culture-specific full name of the specified day of the week based on the culture associated with the current `System.Globalization.DateTimeFormatInfo` object.</summary>
  /// <param name="dayofweek">A `System.DayOfWeek` value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`dayofweek` is not a valid `System.DayOfWeek` value.</exception>
  /// <returns>The culture-specific full name of the day of the week represented by `dayofweek`.</returns>
  public string GetDayName(DayOfWeek dayofweek);

  /// <summary>Returns the integer representing the specified era.</summary>
  /// <param name="eraName">The string containing the name of the era.</param>
  /// <exception cref="T:System.ArgumentNullException">`eraName` is `null`.</exception>
  /// <returns>The integer representing the era, if `eraName` is valid; otherwise, -1.</returns>
  public int GetEra(string eraName);

  /// <summary>Returns the string containing the name of the specified era.</summary>
  /// <param name="era">The integer representing the era.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`era` does not represent a valid era in the calendar specified in the `System.Globalization.DateTimeFormatInfo.Calendar` property.</exception>
  /// <returns>A string containing the name of the era.</returns>
  public string GetEraName(int era);

  /// <summary>Returns an object of the specified type that provides a date and time formatting service.</summary>
  /// <param name="formatType">The type of the required formatting service.</param>
  /// <returns>The current object, if `formatType` is the same as the type of the current `System.Globalization.DateTimeFormatInfo`; otherwise, `null`.</returns>
  public object GetFormat(Type formatType);

  /// <summary>Returns the `System.Globalization.DateTimeFormatInfo` object associated with the specified `System.IFormatProvider`.</summary>
  /// <param name="provider">The `System.IFormatProvider` that gets the `System.Globalization.DateTimeFormatInfo` object. -or- `null` to get `System.Globalization.DateTimeFormatInfo.CurrentInfo`.</param>
  /// <returns>A `System.Globalization.DateTimeFormatInfo` object associated with `System.IFormatProvider`.</returns>
  public static DateTimeFormatInfo GetInstance(IFormatProvider provider);

  /// <summary>Returns the culture-specific full name of the specified month based on the culture associated with the current `System.Globalization.DateTimeFormatInfo` object.</summary>
  /// <param name="month">An integer from 1 through 13 representing the name of the month to retrieve.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`month` is less than 1 or greater than 13.</exception>
  /// <returns>The culture-specific full name of the month represented by `month`.</returns>
  public string GetMonthName(int month);

  /// <summary>Obtains the shortest abbreviated day name for a specified day of the week associated with the current `System.Globalization.DateTimeFormatInfo` object.</summary>
  /// <param name="dayOfWeek">One of the `System.DayOfWeek` values.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`dayOfWeek` is not a value in the `System.DayOfWeek` enumeration.</exception>
  /// <returns>The abbreviated name of the week that corresponds to the `dayOfWeek` parameter.</returns>
  public string GetShortestDayName(DayOfWeek dayOfWeek);

  /// <summary>Returns a read-only `System.Globalization.DateTimeFormatInfo` wrapper.</summary>
  /// <param name="dtfi">The `System.Globalization.DateTimeFormatInfo` object to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`dtfi` is `null`.</exception>
  /// <returns>A read-only `System.Globalization.DateTimeFormatInfo` wrapper.</returns>
  public static DateTimeFormatInfo ReadOnly(DateTimeFormatInfo dtfi);

  /// <summary>Sets the custom date and time format strings that correspond to a specified standard format string.</summary>
  /// <param name="patterns">An array of custom format strings.</param>
  /// <param name="format">The standard format string associated with the custom format strings specified in the `patterns` parameter.</param>
  /// <exception cref="T:System.ArgumentException">`patterns` is `null` or a zero-length array. -or- `format` is not a valid standard format string or is a standard format string whose patterns cannot be set.</exception>
  /// <exception cref="T:System.ArgumentNullException">`patterns` has an array element whose value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Globalization.DateTimeFormatInfo` object is read-only.</exception>
  public void SetAllDateTimePatterns(string[] patterns, char format);
}
