using System.Runtime.Serialization;

/// <summary>Specifies date-time format options.</summary>
public class DateTimeFormat {

  /// <summary>Gets or sets the formatting options that customize string parsing for some date and time parsing methods.</summary>
  /// <returns>The formatting options that customize string parsing for some date and time parsing methods.</returns>
  public DateTimeStyles DateTimeStyles { get; set; }

  /// <summary>Gets an object that controls formatting.</summary>
  public IFormatProvider FormatProvider { get; }

  /// <summary>Gets the format strings to control the formatting produced when a date or time is represented as a string.</summary>
  /// <returns>The format strings to control the formatting produced when a date or time is represented as a string.</returns>
  public string FormatString { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DateTimeFormat` class using the format string.</summary>
  /// <param name="formatString">The format string.</param>
  public DateTimeFormat(string formatString);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DateTimeFormat` class using the format string and format provider.</summary>
  /// <param name="formatString">The format sting.</param>
  /// <param name="formatProvider">The format provider.</param>
  public DateTimeFormat(string formatString, IFormatProvider formatProvider);
}
