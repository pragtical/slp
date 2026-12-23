using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated as of Visual Basic 2005.</summary>
public class StringType {

  /// <summary>Returns a `String` value that corresponds to the specified `Boolean`.</summary>
  /// <param name="Value">Required. `Boolean` to convert to a `String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromBoolean(bool Value);

  /// <summary>Returns a `String` value that corresponds to the specified `Byte`.</summary>
  /// <param name="Value">Required. `Byte` to convert to a `String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromByte(byte Value);

  /// <summary>Returns a `String` value that corresponds to the specified `Char`.</summary>
  /// <param name="Value">Required. `Char` to convert to a `String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromChar(char Value);

  /// <summary>Returns a `String` value that corresponds to the specified date.</summary>
  /// <param name="Value">Required. Date to convert to a `String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromDate(DateTime Value);

  /// <summary>Returns a `String` value that corresponds to the specified `Decimal`.</summary>
  /// <param name="Value">Required. `Decimal` to convert to a `String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromDecimal(decimal Value);

  /// <summary>Returns a `String` value that corresponds to a specified `Decimal` and number format information.</summary>
  /// <param name="Value">Required. `Decimal` to convert to a `String` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromDecimal(decimal Value, NumberFormatInfo NumberFormat);

  /// <summary>Returns a string value that corresponds to a specified `System.Double`.</summary>
  /// <param name="Value">Required. `System.Double` to convert to a `System.String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromDouble(double Value);

  /// <summary>Returns a string that corresponds to a specified `System.Double` and number format information.</summary>
  /// <param name="Value">Required. `System.Double` to convert to a `System.String` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The string representation of `Value`.</returns>
  public static string FromDouble(double Value, NumberFormatInfo NumberFormat);

  /// <summary>Returns a `String` value that corresponds to a specified `Integer`.</summary>
  /// <param name="Value">Required. `Integer` to convert to a `String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromInteger(int Value);

  /// <summary>Returns a `String` value that corresponds to a specified `System.Int64` (64-bit integer).</summary>
  /// <param name="Value">Required. `System.Int64` to convert to a `String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromLong(long Value);

  /// <summary>Returns a `String` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to a `String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromObject(object Value);

  /// <summary>Returns a `String` value that corresponds to a specified `System.Int16` (16-bit integer).</summary>
  /// <param name="Value">Required. `Int616` to convert to a `String` value.</param>
  /// <returns>The `String` value corresponding to `Value`.</returns>
  public static string FromShort(short Value);

  /// <summary>Returns a string value that corresponds to a specified `System.Single`.</summary>
  /// <param name="Value">Required. `System.Single` to convert to a `String` value.</param>
  /// <returns>The string value corresponding to `Value`.</returns>
  public static string FromSingle(float Value);

  /// <summary>Returns a string value that corresponds to a specified `System.Single` and number format information.</summary>
  /// <param name="Value">Required. `System.Single` to convert to a `String` value.</param>
  /// <param name="NumberFormat">A `System.Globalization.NumberFormatInfo` object that defines how numeric values are formatted and displayed, depending on the culture.</param>
  /// <returns>The string value corresponding to `Value`.</returns>
  public static string FromSingle(float Value, NumberFormatInfo NumberFormat);

  /// <summary>Overwrites the `sDest` parameter with the contents of the `sInsert` parameter.</summary>
  /// <param name="sDest">Required. String variable to modify.</param>
  /// <param name="StartPosition">Required. Location in the `sDest` parameter to begin overwriting from. The index is 1-based.</param>
  /// <param name="MaxInsertLength">Required. Maximum number of characters from the `sInsert` parameter to use, starting from the first character.</param>
  /// <param name="sInsert">Required. String value to overwrite the `sDest` parameter with.</param>
  public static void MidStmtStr(ref string sDest, int StartPosition, int MaxInsertLength, string sInsert);

  /// <summary>Compares two strings.</summary>
  /// <param name="sLeft">Required. String to compare with `sRight`.</param>
  /// <param name="sRight">Required. String to compare with `sLeft`.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive comparison; otherwise `False`.</param>
  /// <returns>``` Value`` Condition```` zero`` The two strings are equal.```` less than zero```sLeft` is less than `sRight`.```` greater than zero```sLeft` is greater than `sRight`.```</returns>
  public static int StrCmp(string sLeft, string sRight, bool TextCompare);

  /// <summary>Compares the parameters `Source` and `Pattern` and returns the same results as the `Like` operator.</summary>
  /// <param name="Source">Required. Any `String` expression.</param>
  /// <param name="Pattern">Any `String` expression conforming to the pattern-matching conventions described in Like Operator.</param>
  /// <param name="CompareOption">Specifies how to compare strings to patterns, according to the `Microsoft.VisualBasic.CompareMethod`. Can be `vbBinaryCompare` for binary comparison or `vbTextCompare` for comparison based on a case-insensitive text sort order determined by your system's `LocaleID` value.</param>
  /// <returns>A `Boolean` value indicating whether or not the string satisfies the pattern. If the value in string satisfies the pattern contained in pattern, result is `True`. If the string does not satisfy the pattern, result is `False`. If both string and pattern are empty strings, the result is `True`.</returns>
  public static bool StrLike(string Source, string Pattern, CompareMethod CompareOption);

  /// <summary>Compares the parameters `Source` and `Pattern` and returns the same results as the `Like` operator, using binary comparison.</summary>
  /// <param name="Source">Required. Any `String` expression.</param>
  /// <param name="Pattern">Required. Any `String` expression conforming to the pattern-matching conventions described in Like Operator.</param>
  /// <returns>A `Boolean` value indicating whether or not the string satisfies the pattern. If the value in string satisfies the pattern contained in pattern, result is `True`. If the string does not satisfy the pattern, result is `False`. If both string and pattern are empty strings, the result is `True`.</returns>
  public static bool StrLikeBinary(string Source, string Pattern);

  /// <summary>Compares the parameters `Source` and `Pattern` and returns the same results as the `Like` operator, using text comparison.</summary>
  /// <param name="Source">Required. Any `String` expression.</param>
  /// <param name="Pattern">Required. Any `String` expression conforming to the pattern-matching conventions described in Like Operator.</param>
  /// <returns>A `Boolean` value indicating whether or not the string satisfies the pattern. If the value in string satisfies the pattern contained in pattern, result is `True`. If the string does not satisfy the pattern, result is `False`. If both string and pattern are empty strings, the result is `True`.</returns>
  public static bool StrLikeText(string Source, string Pattern);
}
