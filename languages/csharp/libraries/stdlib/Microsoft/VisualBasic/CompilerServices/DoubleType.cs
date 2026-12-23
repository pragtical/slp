using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated as of Visual Basic 2005.</summary>
public class DoubleType {

  /// <summary>Returns a `System.Double` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to a `System.Double` value.</param>
  /// <returns>The `System.Double` value corresponding to `Value`.</returns>
  public static double FromObject(object Value);

  /// <summary>Returns a `System.Double` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to a `System.Double` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `System.Double` value corresponding to `Value`.</returns>
  public static double FromObject(object Value, NumberFormatInfo NumberFormat);

  /// <summary>Returns a `System.Double` value that corresponds to the specified string.</summary>
  /// <param name="Value">Required. String to convert to a `System.Double` value.</param>
  /// <returns>The `System.Double` value corresponding to `Value`.</returns>
  public static double FromString(string Value);

  /// <summary>Returns a `System.Double` value that corresponds to the specified string and number format information.</summary>
  /// <param name="Value">Required. String to convert to a `System.Double` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `System.Double` value corresponding to `Value`.</returns>
  public static double FromString(string Value, NumberFormatInfo NumberFormat);

  /// <summary>Returns a `System.Double` value that corresponds to the specified string.</summary>
  /// <param name="Value">Required. String to convert to a `System.Double` value.</param>
  /// <returns>The `System.Double` value corresponding to `Value`.</returns>
  public static double Parse(string Value);

  /// <summary>Returns a `System.Double` value that corresponds to the specified string and number format information.</summary>
  /// <param name="Value">Required. String to convert to a `System.Double` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `System.Double` value corresponding to `Value`.</returns>
  public static double Parse(string Value, NumberFormatInfo NumberFormat);
}
