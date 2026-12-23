using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated as of Visual Basic 2005.</summary>
public class DateType {

  /// <summary>Returns a `Date` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to a `Date` value.</param>
  /// <returns>The `Date` value that corresponds to `Value`.</returns>
  public static DateTime FromObject(object Value);

  /// <summary>Returns a `Date` value that corresponds to the specified string.</summary>
  /// <param name="Value">Required. String to convert to a `Date` value.</param>
  /// <returns>The `Date` value that corresponds to `Value`.</returns>
  public static DateTime FromString(string Value);

  /// <summary>Returns a `Date` value that corresponds to the specified string and culture information.</summary>
  /// <param name="Value">Required. String to convert to a `Date` value.</param>
  /// <param name="culture">Required. A `System.Globalization.CultureInfo` object that defines how date values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `Date` value that corresponds to `Value`.</returns>
  public static DateTime FromString(string Value, CultureInfo culture);
}
