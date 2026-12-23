using System;

/// <summary>Represents dates with values ranging from January 1, 0001 Anno Domini (Common Era) through December 31, 9999 A.D. (C.E.) in the Gregorian calendar.</summary>
public struct DateOnly {

  /// <summary>Gets the day component of the date represented by this instance.</summary>
  /// <returns>The day component, expressed as a value between 1 and 31.</returns>
  public int Day { get; }

  /// <summary>Gets the number of days since January 1, 0001 in the Proleptic Gregorian calendar represented by this instance.</summary>
  /// <returns>The number of days since January 1, 0001 in the Proleptic Gregorian calendar represented by this instance.</returns>
  public int DayNumber { get; }

  /// <summary>Gets the day of the week represented by this instance.</summary>
  /// <returns>A number that represents the day of the week represented by this instance.</returns>
  public DayOfWeek DayOfWeek { get; }

  /// <summary>Gets the day of the year represented by this instance.</summary>
  /// <returns>A number that represents the day of the year represented by this instance.</returns>
  public int DayOfYear { get; }

  /// <summary>Gets the latest possible date that can be created.</summary>
  /// <returns>A `System.DateOnly` representing the latest possible date that can be created.</returns>
  public static DateOnly MaxValue { get; }

  /// <summary>Gets the earliest possible date that can be created.</summary>
  /// <returns>A `System.DateOnly` representing the earliest possible date that can be created.</returns>
  public static DateOnly MinValue { get; }

  /// <summary>Gets the month component of the date represented by this instance.</summary>
  /// <returns>The month component, expressed as a value between 1 and 12.</returns>
  public int Month { get; }

  /// <summary>Gets the year component of the date represented by this instance.</summary>
  /// <returns>The year component, expressed as a value between 1 and 9999.</returns>
  public int Year { get; }

  /// <summary>Creates a new instance of the `System.DateOnly` structure to the specified year, month, and day.</summary>
  /// <param name="year">The year (1 through 9999).</param>
  /// <param name="month">The month (1 through 12).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  public DateOnly(int year, int month, int day);

  /// <summary>Creates a new instance of the `System.DateOnly` structure to the specified year, month, and day for the specified calendar.</summary>
  /// <param name="year">The year (1 through the number of years in calendar).</param>
  /// <param name="month">The month (1 through the number of months in calendar).</param>
  /// <param name="day">The day (1 through the number of days in `month`).</param>
  /// <param name="calendar">The calendar that is used to interpret year, month, and day.`month`.</param>
  public DateOnly(int year, int month, int day, Calendar calendar);

  /// <summary>Adds the specified number of days to the value of this instance.</summary>
  /// <param name="value">The number of days to add. To subtract days, specify a negative number.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting value is greater than `System.DateOnly.MaxValue`.</exception>
  /// <returns>An instance whose value is the sum of the date represented by this instance and the number of days represented by value.</returns>
  public DateOnly AddDays(int value);

  /// <summary>Adds the specified number of months to the value of this instance.</summary>
  /// <param name="value">A number of months. The months parameter can be negative or positive.</param>
  /// <returns>An object whose value is the sum of the date represented by this instance and months.</returns>
  public DateOnly AddMonths(int value);

  /// <summary>Adds the specified number of years to the value of this instance.</summary>
  /// <param name="value">A number of years. The value parameter can be negative or positive.</param>
  /// <returns>An object whose value is the sum of the date represented by this instance and the number of years represented by value.</returns>
  public DateOnly AddYears(int value);

  /// <summary>Compares the value of this instance to a specified `System.DateOnly` value and returns an integer that indicates whether this instance is earlier than, the same as, or later than the specified `System.DateOnly` value.</summary>
  /// <param name="value">The object to compare to the current instance.</param>
  /// <returns>Less than zero if this instance is earlier than value. Greater than zero if this instance is later than value. Zero if this instance is the same as value.</returns>
  public int CompareTo(DateOnly value);

  /// <summary>Compares the value of this instance to a specified object that contains a specified `System.DateOnly` value, and returns an integer that indicates whether this instance is earlier than, the same as, or later than the specified `System.DateOnly` value.</summary>
  /// <param name="value">A boxed object to compare, or `null`.</param>
  /// <returns>Less than zero if this instance is earlier than value. Greater than zero if this instance is later than value. Zero if this instance is the same as value.</returns>
  public int CompareTo(object value);

  /// <summary>Deconstructs `System.DateOnly` by `System.DateOnly.Year`, `System.DateOnly.Month`, and `System.DateOnly.Day`.</summary>
  /// <param name="year">When this method returns, represents the `System.DateOnly.Year` value of this `System.DateOnly` instance.</param>
  /// <param name="month">When this method returns, represents the `System.DateOnly.Month` value of this `System.DateOnly` instance.</param>
  /// <param name="day">When this method returns, represents the `System.DateOnly.Day` value of this `System.DateOnly` instance.</param>
  public void Deconstruct(out int year, out int month, out int day);

  /// <summary>Returns a value indicating whether the value of this instance is equal to the value of the specified `System.DateOnly` instance.</summary>
  /// <param name="value">The object to compare to this instance.</param>
  /// <returns>`true` if the value parameter equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(DateOnly value);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="value">The object to compare to this instance.</param>
  /// <returns>`true` if value is an instance of DateOnly and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns a `System.DateOnly` instance that is set to the date part of the specified `dateTime`.</summary>
  /// <param name="dateTime">The `System.DateTime` instance.</param>
  /// <returns>The `System.DateOnly` instance composed of the date part of the specified input time `dateTime` instance.</returns>
  public static DateOnly FromDateTime(DateTime dateTime);

  /// <summary>Creates a new instance of the `System.DateOnly` structure to the specified number of days.</summary>
  /// <param name="dayNumber">The number of days since January 1, 0001 in the Proleptic Gregorian calendar.</param>
  /// <returns>A `System.DateOnly` structure instance to the specified number of days.</returns>
  public static DateOnly FromDayNumber(int dayNumber);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static DateOnly Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts a memory span that contains string representation of a date to its `System.DateOnly` equivalent by using culture-specific format information and a formatting style.</summary>
  /// <param name="s">The memory span that contains the string to parse.</param>
  /// <param name="provider">An object that supplies culture-specific format information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date.</exception>
  /// <returns>An object that is equivalent to the date contained in `s`, as specified by provider and styles.</returns>
  public static DateOnly Parse(ReadOnlySpan<char> s, IFormatProvider provider = default, DateTimeStyles style = 0);

  /// <summary>Converts a string that contains string representation of a date to its `System.DateOnly` equivalent by using the conventions of the current culture.</summary>
  /// <param name="s">The string that contains the string to parse.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date.</exception>
  /// <returns>An object that is equivalent to the date contained in `s`.</returns>
  public static DateOnly Parse(string s);

  /// <summary>Parses a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static DateOnly Parse(string s, IFormatProvider provider);

  /// <summary>Converts a string that contains string representation of a date to its `System.DateOnly` equivalent by using culture-specific format information and a formatting style.</summary>
  /// <param name="s">The string that contains the string to parse.</param>
  /// <param name="provider">An object that supplies culture-specific format information about `s`.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s` for the parse operation to succeed, and that defines how to interpret the parsed date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date.</exception>
  /// <returns>An object that is equivalent to the date contained in `s`, as specified by provider and styles.</returns>
  public static DateOnly Parse(string s, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Converts the specified span representation of a date to its `System.DateOnly` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the characters that represent a date to convert.</param>
  /// <param name="format">A span containing the characters that represent a format specifier that defines the required format of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date.</exception>
  /// <returns>An object that is equivalent to the date contained in `s`, as specified by format, provider, and style.</returns>
  public static DateOnly ParseExact(ReadOnlySpan<char> s, ReadOnlySpan<char> format, IFormatProvider provider = default, DateTimeStyles style = 0);

  /// <summary>Converts the specified span representation of a date to its `System.DateOnly` equivalent using the specified array of formats. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the characters that represent a date to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date.</exception>
  /// <returns>An object that is equivalent to the date contained in `s`, as specified by format, provider, and style.</returns>
  public static DateOnly ParseExact(ReadOnlySpan<char> s, string[] formats);

  /// <summary>Converts the specified span representation of a date to its `System.DateOnly` equivalent using the specified array of formats, culture-specific format information, and style. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the characters that represent a date to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <returns>An object that is equivalent to the date contained in `s`, as specified by format, provider, and style.</returns>
  public static DateOnly ParseExact(ReadOnlySpan<char> s, string[] formats, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Converts the specified string representation of a date to its `System.DateOnly` equivalent using the specified format. The format of the string representation must match the specified format exactly or an exception is thrown.</summary>
  /// <param name="s">A string containing the characters that represent a date to convert.</param>
  /// <param name="format">A string that represent a format specifier that defines the required format of `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date.</exception>
  /// <returns>An object that is equivalent to the date contained in `s`, as specified by format.</returns>
  public static DateOnly ParseExact(string s, string format);

  /// <summary>Converts the specified string representation of a date to its `System.DateOnly` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly or an exception is thrown.</summary>
  /// <param name="s">A string containing the characters that represent a date to convert.</param>
  /// <param name="format">A string containing the characters that represent a format specifier that defines the required format of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of the enumeration values that provides additional information about `s`, about style elements that may be present in `s`, or about the conversion from `s` to a `System.DateOnly` value. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date.</exception>
  /// <returns>An object that is equivalent to the date contained in `s`, as specified by format, provider, and style.</returns>
  public static DateOnly ParseExact(string s, string format, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Converts the specified span representation of a date to its `System.DateOnly` equivalent using the specified array of formats. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the characters that represent a date to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date.</exception>
  /// <returns>An object that is equivalent to the date contained in `s`, as specified by format, provider, and style.</returns>
  public static DateOnly ParseExact(string s, string[] formats);

  /// <summary>Converts the specified string representation of a date to its `System.DateOnly` equivalent using the specified array of formats, culture-specific format information, and style. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A string containing the characters that represent a date to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a date.</exception>
  /// <returns>An object that is equivalent to the date contained in `s`, as specified by format, provider, and style.</returns>
  public static DateOnly ParseExact(string s, string[] formats, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Returns a `System.DateTime` that is set to the date of this `System.DateOnly` instance and the time of specified input time.</summary>
  /// <param name="time">The time of the day.</param>
  /// <returns>The `System.DateTime` instance composed of the date of the current `System.DateOnly` instance and the time specified by the input time.</returns>
  public DateTime ToDateTime(TimeOnly time);

  /// <summary>Returns a `System.DateTime` instance with the specified input kind that is set to the date of this `System.DateOnly` instance and the time of specified input time.</summary>
  /// <param name="time">The time of the day.</param>
  /// <param name="kind">One of the enumeration values that indicates whether ticks specifies a local time, Coordinated Universal Time (UTC), or neither.</param>
  /// <returns>The `System.DateTime` instance composed of the date of the current `System.DateOnly` instance and the time specified by the input time.</returns>
  public DateTime ToDateTime(TimeOnly time, DateTimeKind kind);

  /// <summary>Converts the value of the current `System.DateOnly` object to its equivalent long date string representation.</summary>
  /// <returns>A string that contains the long date string representation of the current `System.DateOnly` object.</returns>
  public string ToLongDateString();

  /// <summary>Converts the value of the current `System.DateOnly` object to its equivalent short date string representation.</summary>
  /// <returns>A string that contains the short date string representation of the current `System.DateOnly` object.</returns>
  public string ToShortDateString();

  /// <summary>Converts the value of the current `System.DateOnly` object to its equivalent string representation using the formatting conventions of the current culture. The `System.DateOnly` object will be formatted in short form.</summary>
  /// <returns>A string that contains the short date string representation of the current `System.DateOnly` object.</returns>
  public string ToString();

  /// <summary>Converts the value of the current `System.DateOnly` object to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>A string representation of value of the current `System.DateOnly` object as specified by provider.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the value of the current `System.DateOnly` object to its equivalent string representation using the specified format and the formatting conventions of the current culture.</summary>
  /// <param name="format">A standard or custom date format string.</param>
  /// <returns>A string representation of value of the current `System.DateOnly` object as specified by format.</returns>
  public string ToString(string format);

  /// <summary>Converts the value of the current `System.DateOnly` object to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="format">A standard or custom date format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>A string representation of value of the current `System.DateOnly` object as specified by format and provider.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current `System.DateOnly` instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Converts the specified span representation of a date to its `System.DateOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing the date to convert.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if the `s` parameter is empty string, or does not contain a valid string representation of a date. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out DateOnly result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out DateOnly result);

  /// <summary>Converts the specified span representation of a date to its `System.DateOnly` equivalent using the specified array of formats, culture-specific format information, and style. And returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing the characters that represent a date to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if the `s` parameter is empty string, or does not contain a valid string representation of a date. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, DateTimeStyles style, out DateOnly result);

  /// <summary>Converts the specified string representation of a date to its `System.DateOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing the characters representing the date to convert.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if the `s` parameter is empty string, or does not contain a valid string representation of a date. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryParse(string s, out DateOnly result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out DateOnly result);

  /// <summary>Converts the specified string representation of a date to its `System.DateOnly` equivalent using the specified array of formats, culture-specific format information, and style. And returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing the characters that represent a date to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if the `s` parameter is empty string, or does not contain a valid string representation of a date. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, DateTimeStyles style, out DateOnly result);

  /// <summary>Converts the specified span representation of a date to its `System.DateOnly` equivalent using the specified format and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing a date to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if the `s` is an empty string, or does not contain a date that correspond to the pattern specified in format. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, ReadOnlySpan<char> format, out DateOnly result);

  /// <summary>Converts the specified span representation of a date to its `System.DateOnly`equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing a date to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of one or more enumeration values that indicate the permitted format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if the `s` is an empty string, or does not contain a date that correspond to the pattern specified in format. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, ReadOnlySpan<char> format, IFormatProvider provider, DateTimeStyles style, out DateOnly result);

  /// <summary>Converts the specified char span of a date to its `System.DateOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The span containing the string to parse.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if the `s` parameter is an empty string, or does not contain a valid string representation of a date. This parameter is passed uninitialized.</param>
  /// <returns>`true` if`s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, string[] formats, out DateOnly result);

  /// <summary>Converts the specified char span of a date to its `System.DateOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The span containing the string to parse.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that defines how to interpret the parsed date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string, or does not contain a valid string representation of a date. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, string[] formats, IFormatProvider provider, DateTimeStyles style, out DateOnly result);

  /// <summary>Converts the specified string representation of a date to its `System.DateOnly` equivalent using the specified format and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing the characters representing a date to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string, or does not contain a date that correspond to the pattern specified in format. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string format, out DateOnly result);

  /// <summary>Converts the specified span representation of a date to its `System.DateOnly` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing a date to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of one or more enumeration values that indicate the permitted format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string, or does not contain a date that correspond to the pattern specified in format. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string format, IFormatProvider provider, DateTimeStyles style, out DateOnly result);

  /// <summary>Converts the specified string of a date to its `System.DateOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The string containing date to parse.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string, or does not contain a valid string representation of a date. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string[] formats, out DateOnly result);

  /// <summary>Converts the specified string of a date to its `System.DateOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The string containing the date to parse.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that defines how to interpret the parsed date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.DateOnly` value equivalent to the date contained in `s`, if the conversion succeeded, or `System.DateOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string, or does not contain a valid string representation of a date. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string[] formats, IFormatProvider provider, DateTimeStyles style, out DateOnly result);
}
