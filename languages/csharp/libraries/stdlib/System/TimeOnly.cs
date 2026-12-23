using System;

/// <summary>Represents a time of day, as would be read from a clock, within the range 00:00:00 to 23:59:59.9999999.</summary>
public struct TimeOnly {

  /// <summary>Gets the hour component of the time represented by this instance.</summary>
  public int Hour { get; }

  /// <summary>Gets the largest possible value of `System.TimeOnly`.</summary>
  /// <returns>The largest possible value of `System.TimeOnly`, which is 23:59:59.9999999.</returns>
  public static TimeOnly MaxValue { get; }

  /// <summary>Gets the microsecond component of the time represented by this instance.</summary>
  public int Microsecond { get; }

  /// <summary>Gets the millisecond component of the time represented by this instance.</summary>
  /// <returns>A number representing the millisecond component of this `System.TimeOnly`.</returns>
  public int Millisecond { get; }

  /// <summary>Gets the minute component of the time represented by this instance.</summary>
  /// <returns>A number representing the minute component of this `System.TimeOnly`.</returns>
  public int Minute { get; }

  /// <summary>Gets the smallest possible value of `System.TimeOnly`.</summary>
  /// <returns>The smallest possible value of `System.TimeOnly`, which is 00:00:00 (midnight).</returns>
  public static TimeOnly MinValue { get; }

  /// <summary>Gets the nanosecond component of the time represented by this instance.</summary>
  public int Nanosecond { get; }

  /// <summary>Gets the seconds component of the time represented by this instance.</summary>
  /// <returns>A number representing the seconds component of this instance.</returns>
  public int Second { get; }

  /// <summary>Gets the number of ticks that represent the time of this instance.</summary>
  /// <returns>A number representing the number of ticks of this instance.</returns>
  public long Ticks { get; }

  /// <summary>Initializes a new instance of the `System.TimeOnly` structure to the specified hour and the minute.</summary>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  public TimeOnly(int hour, int minute);

  /// <summary>Initializes a new instance of the `System.TimeOnly` structure to the specified hour, minute, and second.</summary>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  public TimeOnly(int hour, int minute, int second);

  /// <summary>Initializes a new instance of the `System.TimeOnly` structure to the specified hour, minute, second, and millisecond.</summary>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The millisecond (0 through 999).</param>
  public TimeOnly(int hour, int minute, int second, int millisecond);

  /// <summary>Initializes a new instance of the `System.TimeOnly` structure to the specified hour, minute, second, millisecond, and microsecond.</summary>
  /// <param name="hour">The hours (0 through 23).</param>
  /// <param name="minute">The minutes (0 through 59).</param>
  /// <param name="second">The seconds (0 through 59).</param>
  /// <param name="millisecond">The millisecond (0 through 999).</param>
  /// <param name="microsecond">The microsecond (0 through 999).</param>
  public TimeOnly(int hour, int minute, int second, int millisecond, int microsecond);

  /// <summary>Initializes a new instance of the `System.TimeOnly` structure using a specified number of ticks.</summary>
  /// <param name="ticks">A time of day expressed in the number of 100-nanosecond units since 00:00:00.0000000.</param>
  public TimeOnly(long ticks);

  /// <summary>Returns a new `System.TimeOnly` that adds the value of the specified time span to the value of this instance.</summary>
  /// <param name="value">A positive or negative time interval.</param>
  /// <returns>An object whose value is the sum of the time represented by this instance and the time interval represented by value.</returns>
  public TimeOnly Add(TimeSpan value);

  /// <summary>Returns a new `System.TimeOnly` that adds the value of the specified time span to the value of this instance. If the result wraps past the end of the day, this method returns the number of excess days as an out parameter.</summary>
  /// <param name="value">A positive or negative time interval.</param>
  /// <param name="wrappedDays">When this method returns, contains the number of excess days, if any, that resulted from wrapping during this addition operation.</param>
  /// <returns>An object whose value is the sum of the time represented by this instance and the time interval represented by value.</returns>
  public TimeOnly Add(TimeSpan value, out int wrappedDays);

  /// <summary>Returns a new `System.TimeOnly` that adds the specified number of hours to the value of this instance.</summary>
  /// <param name="value">A number of whole and fractional hours. The value parameter can be negative or positive.</param>
  /// <returns>An object whose value is the sum of the time represented by this instance and the number of hours represented by value.</returns>
  public TimeOnly AddHours(double value);

  /// <summary>Returns a new `System.TimeOnly` that adds the specified number of hours to the value of this instance. If the result wraps past the end of the day, this method returns the number of excess days as an out parameter.</summary>
  /// <param name="value">A number of whole and fractional hours. The value parameter can be negative or positive.</param>
  /// <param name="wrappedDays">When this method returns, contains the number of excess days, if any, that resulted from wrapping during this addition operation.</param>
  /// <returns>An object whose value is the sum of the time represented by this instance and the number of hours represented by value.</returns>
  public TimeOnly AddHours(double value, out int wrappedDays);

  /// <summary>Returns a new `System.TimeOnly` that adds the specified number of minutes to the value of this instance.</summary>
  /// <param name="value">A number of whole and fractional minutes. The value parameter can be negative or positive.</param>
  /// <returns>An object whose value is the sum of the time represented by this instance and the number of minutes represented by value.</returns>
  public TimeOnly AddMinutes(double value);

  /// <summary>Returns a new `System.TimeOnly` that adds the specified number of minutes to the value of this instance. If the result wraps past the end of the day, this method returns the number of excess days as an out parameter.</summary>
  /// <param name="value">A number of whole and fractional minutes. The value parameter can be negative or positive.</param>
  /// <param name="wrappedDays">When this method returns, contains the number of excess days, if any, that resulted from wrapping during this addition operation.</param>
  /// <returns>An object whose value is the sum of the time represented by this instance and the number of minutes represented by value.</returns>
  public TimeOnly AddMinutes(double value, out int wrappedDays);

  /// <summary>Compares the value of this instance to a specified object that contains a specified `System.TimeOnly` value, and returns an integer that indicates whether this instance is earlier than, the same as, or later than the specified `System.TimeOnly` value.</summary>
  /// <param name="value">A boxed object to compare, or `null`.</param>
  /// <returns>A signed number indicating the relative values of this instance and the value parameter. Less than zero if this instance is earlier than value. Zero if this instance is the same as value. Greater than zero if this instance is later than value.</returns>
  public int CompareTo(object value);

  /// <summary>Compares the value of this instance to a specified `System.TimeOnly` value and indicates whether this instance is earlier than, the same as, or later than the specified `System.TimeOnly` value.</summary>
  /// <param name="value">The object to compare to the current instance.</param>
  /// <returns>A signed number indicating the relative values of this instance and the value parameter. - Less than zero if this instance is earlier than value. - Zero if this instance is the same as value. - Greater than zero if this instance is later than value.</returns>
  public int CompareTo(TimeOnly value);

  /// <summary>Deconstructs this `System.TimeOnly` instance into `System.TimeOnly.Hour` and `System.TimeOnly.Minute`.</summary>
  /// <param name="hour">When this method returns, contains the `System.TimeOnly.Hour` value for this `System.TimeOnly` instance.</param>
  /// <param name="minute">When this method returns, contains the `System.TimeOnly.Minute` value for this `System.TimeOnly` instance.</param>
  public void Deconstruct(out int hour, out int minute);

  /// <summary>Deconstructs this `System.TimeOnly` instance into `System.TimeOnly.Hour`, `System.TimeOnly.Minute`, and `System.TimeOnly.Second`.</summary>
  /// <param name="hour">When this method returns, contains the `System.TimeOnly.Hour` value for this `System.TimeOnly` instance.</param>
  /// <param name="minute">When this method returns, contains the `System.TimeOnly.Minute` value for this `System.TimeOnly` instance.</param>
  /// <param name="second">When this method returns, contains the `System.TimeOnly.Second` value for this `System.TimeOnly` instance.</param>
  public void Deconstruct(out int hour, out int minute, out int second);

  /// <summary>Deconstructs this `System.TimeOnly` instance into `System.TimeOnly.Hour`, `System.TimeOnly.Minute`, `System.TimeOnly.Second`, and `System.TimeOnly.Millisecond`.</summary>
  /// <param name="hour">When this method returns, contains the `System.TimeOnly.Hour` value for this `System.TimeOnly` instance.</param>
  /// <param name="minute">When this method returns, contains the `System.TimeOnly.Minute` value for this `System.TimeOnly` instance.</param>
  /// <param name="second">When this method returns, contains the `System.TimeOnly.Second` value for this `System.TimeOnly` instance.</param>
  /// <param name="millisecond">When this method returns, contains the `System.TimeOnly.Millisecond` value for this `System.TimeOnly` instance.</param>
  public void Deconstruct(out int hour, out int minute, out int second, out int millisecond);

  /// <summary>Deconstructs this `System.TimeOnly` instance into `System.TimeOnly.Hour`, `System.TimeOnly.Minute`, `System.TimeOnly.Second`, `System.TimeOnly.Millisecond`, and `System.TimeOnly.Microsecond`.</summary>
  /// <param name="hour">When this method returns, contains the `System.TimeOnly.Hour` value for this `System.TimeOnly` instance.</param>
  /// <param name="minute">When this method returns, contains the `System.TimeOnly.Minute` value for this `System.TimeOnly` instance.</param>
  /// <param name="second">When this method returns, contains the `System.TimeOnly.Second` value for this `System.TimeOnly` instance.</param>
  /// <param name="millisecond">When this method returns, contains the `System.TimeOnly.Millisecond` value for this `System.TimeOnly` instance.</param>
  /// <param name="microsecond">When this method returns, contains the `System.TimeOnly.Microsecond` value for this `System.TimeOnly` instance.</param>
  public void Deconstruct(out int hour, out int minute, out int second, out int millisecond, out int microsecond);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="value">The object to compare to this instance.</param>
  /// <returns>`true` if value is an instance of `System.TimeOnly` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns a value indicating whether the value of this instance is equal to the value of the specified `System.TimeOnly` instance.</summary>
  /// <param name="value">The object to compare to this instance.</param>
  /// <returns>`true` if the value parameter equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(TimeOnly value);

  /// <summary>Constructs a `System.TimeOnly` object from a `System.DateTime` representing the time of the day in this `System.DateTime` object.</summary>
  /// <param name="dateTime">The `System.DateTime` object to extract the time of the day from.</param>
  /// <returns>A `System.TimeOnly` object representing time of the day specified in the `System.DateTime` object.</returns>
  public static TimeOnly FromDateTime(DateTime dateTime);

  /// <summary>Constructs a `System.TimeOnly` object from a time span representing the time elapsed since midnight.</summary>
  /// <param name="timeSpan">The time interval measured since midnight. This value has to be positive and not exceeding the time of the day.</param>
  /// <returns>A `System.TimeOnly` object representing the time elapsed since midnight using the specified time span value.</returns>
  public static TimeOnly FromTimeSpan(TimeSpan timeSpan);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Determines if a time falls within the range provided. Supports both "normal" ranges such as 10:00-12:00, and ranges that span midnight such as 23:00-01:00.</summary>
  /// <param name="start">The starting time of day, inclusive.</param>
  /// <param name="end">The ending time of day, exclusive.</param>
  /// <returns>`true`, if the time falls within the range, `false` otherwise.</returns>
  public bool IsBetween(TimeOnly start, TimeOnly end);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">A span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static TimeOnly Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts a memory span that contains string representation of a time to its `System.TimeOnly` equivalent by using culture-specific format information and a formatting style.</summary>
  /// <param name="s">The memory span that contains the time to parse.</param>
  /// <param name="provider">The culture-specific format information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A `System.TimeOnly` instance.</returns>
  public static TimeOnly Parse(ReadOnlySpan<char> s, IFormatProvider provider = default, DateTimeStyles style = 0);

  /// <summary>Converts the string representation of a time to its `System.TimeOnly` equivalent by using the conventions of the current culture.</summary>
  /// <param name="s">The string to parse.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A `System.TimeOnly` instance.</returns>
  public static TimeOnly Parse(string s);

  /// <summary>Parses a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static TimeOnly Parse(string s, IFormatProvider provider);

  /// <summary>Converts the string representation of a time to its `System.TimeOnly` equivalent by using culture-specific format information and a formatting style.</summary>
  /// <param name="s">The string containing the time to parse.</param>
  /// <param name="provider">The culture-specific format information about `s`.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in s for the parse operation to succeed, and that defines how to interpret the parsed date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A`System.TimeOnly` instance.</returns>
  public static TimeOnly Parse(string s, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Converts the specified span representation of a time to its `System.TimeOnly` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the time to convert.</param>
  /// <param name="format">The format specifier that defines the required format of `s`.</param>
  /// <param name="provider">The culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A `System.TimeOnly` instance.</returns>
  public static TimeOnly ParseExact(ReadOnlySpan<char> s, ReadOnlySpan<char> format, IFormatProvider provider = default, DateTimeStyles style = 0);

  /// <summary>Converts the specified span to its `System.TimeOnly` equivalent using the specified array of formats. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the time to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A `System.TimeOnly` instance.</returns>
  public static TimeOnly ParseExact(ReadOnlySpan<char> s, string[] formats);

  /// <summary>Converts the specified span representation of a time to its `System.TimeOnly` equivalent using the specified array of formats, culture-specific format information, and style. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the time to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">The culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A `System.TimeOnly` instance.</returns>
  public static TimeOnly ParseExact(ReadOnlySpan<char> s, string[] formats, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Converts the specified string representation of a time to its `System.TimeOnly` equivalent using the specified format. The format of the string representation must match the specified format exactly or an exception is thrown.</summary>
  /// <param name="s">A string containing a time to convert.</param>
  /// <param name="format">A format specifier that defines the required format of `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A `System.TimeOnly` instance.</returns>
  public static TimeOnly ParseExact(string s, string format);

  /// <summary>Converts the specified string representation of a time to its `System.TimeOnly` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly or an exception is thrown.</summary>
  /// <param name="s">A string containing the time to convert.</param>
  /// <param name="format">The format specifier that defines the required format of `s`.</param>
  /// <param name="provider">The culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of the enumeration values that provides additional information about `s`, about style elements that may be present in `s`, or about the conversion from `s` to a `System.TimeOnly` value. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A `System.TimeOnly` instance.</returns>
  public static TimeOnly ParseExact(string s, string format, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Converts the specified span to a `System.TimeOnly` equivalent using the specified array of formats. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A span containing the time to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A `System.TimeOnly` instance.</returns>
  public static TimeOnly ParseExact(string s, string[] formats);

  /// <summary>Converts the specified string representation of a time to its `System.TimeOnly` equivalent using the specified array of formats, culture-specific format information, and style. The format of the string representation must match at least one of the specified formats exactly or an exception is thrown.</summary>
  /// <param name="s">A string containing the time to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">The culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not contain a valid string representation of a time.</exception>
  /// <returns>A `System.TimeOnly` instance.</returns>
  public static TimeOnly ParseExact(string s, string[] formats, IFormatProvider provider, DateTimeStyles style = 0);

  /// <summary>Converts the value of the current `System.TimeOnly` instance to its equivalent long date string representation.</summary>
  /// <returns>The long time string representation of the current instance.</returns>
  public string ToLongTimeString();

  /// <summary>Converts the current `System.TimeOnly` instance to its equivalent short time string representation.</summary>
  /// <returns>The short time string representation of the current instance.</returns>
  public string ToShortTimeString();

  /// <summary>Converts the current `System.TimeOnly` instance to its equivalent short time string representation using the formatting conventions of the current culture.</summary>
  /// <returns>The short time string representation of the current instance.</returns>
  public string ToString();

  /// <summary>Converts the value of the current `System.TimeOnly` instance to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="provider">The culture-specific formatting information.</param>
  /// <returns>A string representation of the current instance as specified by the provider.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the current `System.TimeOnly` instance to its equivalent string representation using the specified format and the formatting conventions of the current culture.</summary>
  /// <param name="format">A standard or custom time format string.</param>
  /// <returns>A string representation of the current instance with the specified format and the formatting conventions of the current culture.</returns>
  public string ToString(string format);

  /// <summary>Converts the value of the current `System.TimeOnly` instance to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="format">A standard or custom time format string.</param>
  /// <param name="provider">The culture-specific formatting information.</param>
  /// <returns>A string representation of value of the current instance.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Convert the current `System.TimeOnly` instance to a `System.TimeSpan` object.</summary>
  /// <returns>A `System.TimeSpan` object spanning to the time specified in the current `System.TimeOnly` instance.</returns>
  public TimeSpan ToTimeSpan();

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current TimeOnly instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Converts the specified span representation of a time to its `System.TimeOnly` equivalent using the specified array of formats, culture-specific format information and style, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing the characters that represent a time to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a valid string representation of a date. This parameter is passed uninitialized.</param>
  /// <returns>`true` if`s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, DateTimeStyles style, out TimeOnly result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">A span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is the empty string or does not contain a valid string representation of a time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out TimeOnly result);

  /// <summary>Converts the specified span representation of a time to its TimeOnly equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing the time to convert.</param>
  /// <param name="result">When this method returns, contains the TimeOnly value equivalent to the time contained in `s`, if the conversion succeeded, or MinValue if the conversion failed. The conversion fails if `s` is the empty string or does not contain a valid string representation of a time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out TimeOnly result);

  /// <summary>Converts the specified string representation of a time to its `System.TimeOnly` equivalent using the specified array of formats, culture-specific format information and style, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing the time to convert.</param>
  /// <param name="provider">The culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a valid string representation of a time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, DateTimeStyles style, out TimeOnly result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">A string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is the empty string or does not contain a valid string representation of a time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was parsed successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out TimeOnly result);

  /// <summary>Converts the specified string representation of a time to its `System.TimeOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing the time to convert.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a valid string representation of a time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out TimeOnly result);

  /// <summary>Converts the specified span representation of a time to its `System.TimeOnly` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the time to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of one or more enumeration values that indicate the permitted format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a time that corresponds to the pattern specified in format. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, ReadOnlySpan<char> format, IFormatProvider provider, DateTimeStyles style, out TimeOnly result);

  /// <summary>Converts the specified span representation of a time to its `System.TimeOnly` equivalent using the specified format and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the time to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a time that corresponds to the pattern specified in `format`. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, ReadOnlySpan<char> format, out TimeOnly result);

  /// <summary>Converts the specified character span of a time to its `System.TimeOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The span containing the time to parse.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that defines how to interpret the parsed time. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a valid string representation of a time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, string[] formats, IFormatProvider provider, DateTimeStyles style, out TimeOnly result);

  /// <summary>Converts the specified character span of a time to its `System.TimeOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The span containing the time to convert.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if the `s` parameter is an empty string or does not contain a valid string representation of a time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> s, string[] formats, out TimeOnly result);

  /// <summary>Converts the specified span representation of a time to its `System.TimeOnly` equivalent using the specified format, culture-specific format information, and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing a time to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of one or more enumeration values that indicate the permitted format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a time that corresponds to the pattern specified in format. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string format, IFormatProvider provider, DateTimeStyles style, out TimeOnly result);

  /// <summary>Converts the specified string representation of a time to its `System.TimeOnly` equivalent using the specified format and style. The format of the string representation must match the specified format exactly. The method returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing the time to convert.</param>
  /// <param name="format">The required format of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a time that corresponds to the pattern specified in format. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string format, out TimeOnly result);

  /// <summary>Converts the specified string representation of a time to its `System.TimeOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The string containing the time to parse.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="style">A bitwise combination of enumeration values that defines how to interpret the parsed date. A typical value to specify is `System.Globalization.DateTimeStyles.None`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a valid string representation of a time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string[] formats, IFormatProvider provider, DateTimeStyles style, out TimeOnly result);

  /// <summary>Converts the specified string representation of a time to its `System.TimeOnly` equivalent and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The string containing the time to parse.</param>
  /// <param name="formats">An array of allowable formats of `s`.</param>
  /// <param name="result">When this method returns, contains the `System.TimeOnly` value equivalent to the time contained in `s`, if the conversion succeeded, or `System.TimeOnly.MinValue` if the conversion failed. The conversion fails if `s` is an empty string or does not contain a valid string representation of a time. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParseExact(string s, string[] formats, out TimeOnly result);
}
