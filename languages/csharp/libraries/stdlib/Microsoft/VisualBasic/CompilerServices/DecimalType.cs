using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated as of Visual Basic 2005.</summary>
public class DecimalType {

  /// <summary>Returns a `Decimal` value that corresponds to the specified `Boolean` value.</summary>
  /// <param name="Value">Required. `Boolean` value to convert to a `Decimal` value.</param>
  /// <returns>The `Decimal` value that corresponds to `Value`.</returns>
  public static decimal FromBoolean(bool Value);

  /// <summary>Returns a `Decimal` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to a `Decimal` value.</param>
  /// <returns>The `Decimal` value that corresponds to `Value`.</returns>
  public static decimal FromObject(object Value);

  /// <summary>Returns a `Decimal` value that corresponds to the specified object and number format information.</summary>
  /// <param name="Value">Required. Object to convert to a `Decimal` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `Decimal` value that corresponds to `Value`.</returns>
  public static decimal FromObject(object Value, NumberFormatInfo NumberFormat);

  /// <summary>Returns a `Decimal` value that corresponds to the specified string.</summary>
  /// <param name="Value">Required. String to convert to a `Decimal` value.</param>
  /// <returns>The `Decimal` value that corresponds to `Value`.</returns>
  public static decimal FromString(string Value);

  /// <summary>Returns a `Decimal` value that corresponds to the specified string and number format information.</summary>
  /// <param name="Value">Required. String to convert to a `Decimal` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `Decimal` value that corresponds to `Value`.</returns>
  public static decimal FromString(string Value, NumberFormatInfo NumberFormat);

  /// <summary>Returns a `Decimal` value that corresponds to the specified string and number format information.</summary>
  /// <param name="Value">Required. String to convert to a `Decimal` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `Decimal` value that corresponds to `Value`.</returns>
  public static decimal Parse(string Value, NumberFormatInfo NumberFormat);
}
