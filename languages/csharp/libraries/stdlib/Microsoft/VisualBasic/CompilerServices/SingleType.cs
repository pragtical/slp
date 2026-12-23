using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated as of Visual Basic 2005.</summary>
public class SingleType {

  /// <summary>Returns a `System.Single` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to a `System.Single` value.</param>
  /// <returns>The `System.Single` value corresponding to `Value`.</returns>
  public static float FromObject(object Value);

  /// <summary>Returns a `System.Single` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to a `System.Single` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `System.Single` value corresponding to `Value`.</returns>
  public static float FromObject(object Value, NumberFormatInfo NumberFormat);

  /// <summary>Returns a `System.Single` value that corresponds to the specified string.</summary>
  /// <param name="Value">Required. String to convert to a `System.Single` value.</param>
  /// <returns>The `System.Single` value that corresponds to `Value`.</returns>
  public static float FromString(string Value);

  /// <summary>Returns a `System.Single` value that corresponds to the specified string and number format information.</summary>
  /// <param name="Value">Required. String to convert to a `System.Single` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `System.Single` value corresponding to `Value`.</returns>
  public static float FromString(string Value, NumberFormatInfo NumberFormat);
}
