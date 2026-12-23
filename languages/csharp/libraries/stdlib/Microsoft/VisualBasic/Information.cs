using Microsoft.VisualBasic;

/// <summary>The `Information` module contains the procedures used to return, test for, or verify information.</summary>
public class Information {

  /// <summary>Returns an integer indicating the line number of the last executed statement. Read-only.</summary>
  /// <returns>Returns an integer indicating the line number of the last executed statement. Read-only.</returns>
  public static int Erl();

  /// <summary>Contains information about run-time errors.</summary>
  /// <returns>Contains information about run-time errors.</returns>
  public static ErrObject Err();

  /// <summary>Returns a `Boolean` value indicating whether a variable points to an array.</summary>
  /// <param name="VarName">Required. `Object` variable.</param>
  /// <returns>Returns a `Boolean` value indicating whether a variable points to an array.</returns>
  public static bool IsArray(object VarName);

  /// <summary>Returns a `Boolean` value indicating whether an expression represents a valid `Date` value.</summary>
  /// <param name="Expression">Required. `Object` expression.</param>
  /// <returns>Returns a `Boolean` value indicating whether an expression represents a valid `Date` value.</returns>
  public static bool IsDate(object Expression);

  /// <summary>Returns a `Boolean` value indicating whether an expression evaluates to the `System.DBNull` class.</summary>
  /// <param name="Expression">Required. `Object` expression.</param>
  /// <returns>Returns a `Boolean` value indicating whether an expression evaluates to the `System.DBNull` class.</returns>
  public static bool IsDBNull(object Expression);

  /// <summary>Returns a `Boolean` value indicating whether an expression is an exception type.</summary>
  /// <param name="Expression">Required. `Object` expression.</param>
  /// <returns>Returns a `Boolean` value indicating whether an expression is an exception type.</returns>
  public static bool IsError(object Expression);

  /// <summary>Returns a `Boolean` value indicating whether an expression has no object assigned to it.</summary>
  /// <param name="Expression">Required. `Object` expression.</param>
  /// <returns>Returns a `Boolean` value indicating whether an expression has no object assigned to it.</returns>
  public static bool IsNothing(object Expression);

  /// <summary>Returns a `Boolean` value indicating whether an expression can be evaluated as a number.</summary>
  /// <param name="Expression">Required. `Object` expression.</param>
  /// <returns>Returns a `Boolean` value indicating whether an expression can be evaluated as a number.</returns>
  public static bool IsNumeric(object Expression);

  /// <summary>Returns a `Boolean` value indicating whether an expression evaluates to a reference type.</summary>
  /// <param name="Expression">Required. `Object` expression.</param>
  /// <returns>Returns a `Boolean` value indicating whether an expression evaluates to a reference type.</returns>
  public static bool IsReference(object Expression);

  /// <summary>Returns the lowest available subscript for the indicated dimension of an array.</summary>
  /// <param name="Array">Required. Array of any data type. The array in which you want to find the lowest possible subscript of a dimension.</param>
  /// <param name="Rank">Optional. `Integer`. The dimension for which the lowest possible subscript is to be returned. Use 1 for the first dimension, 2 for the second, and so on. If `Rank` is omitted, 1 is assumed.</param>
  /// <exception cref="T:System.ArgumentNullException">`Array` is `Nothing`.</exception>
  /// <exception cref="T:System.RankException">`Rank` less than 1, or `Rank` is greater than the rank of `Array`.</exception>
  /// <returns>`Integer`. The lowest value the subscript for the specified dimension can contain. `LBound` always returns 0 as long as `Array` has been initialized, even if it has no elements, for example if it is a zero-length string. If `Array` is `Nothing`, `LBound` throws an `System.ArgumentNullException`.</returns>
  public static int LBound(Array Array, int Rank = 1);

  /// <summary>Returns an `Integer` value representing the RGB color code corresponding to the specified color number.</summary>
  /// <param name="Color">Required. A whole number in the range 0-15.</param>
  /// <exception cref="T:System.ArgumentException">`Color` is outside of range 0 to 15, inclusive.</exception>
  /// <returns>Returns an `Integer` value representing the RGB color code corresponding to the specified color number.</returns>
  public static int QBColor(int Color);

  /// <summary>Returns an `Integer` value representing an RGB color value from a set of red, green and blue color components.</summary>
  /// <param name="Red">Required. `Integer` in the range 0-255, inclusive, that represents the intensity of the red component of the color.</param>
  /// <param name="Green">Required. `Integer` in the range 0-255, inclusive, that represents the intensity of the green component of the color.</param>
  /// <param name="Blue">Required. `Integer` in the range 0-255, inclusive, that represents the intensity of the blue component of the color.</param>
  /// <exception cref="T:System.ArgumentException">`Green`, `Blue`, or `Red` is outside of range 0 to 255, inclusive.</exception>
  /// <returns>Returns an `Integer` value representing an RGB color value from a set of red, green and blue color components.</returns>
  public static int RGB(int Red, int Green, int Blue);

  /// <summary>Returns a `String` value containing the system data type name of a variable.</summary>
  /// <param name="VbName">Required. A `String` variable containing a Visual Basic type name.</param>
  /// <returns>Returns a `String` value containing the system data type name of a variable.</returns>
  public static string SystemTypeName(string VbName);

  /// <summary>Returns a `String` value containing data-type information about a variable.</summary>
  /// <param name="VarName">Required. `Object` variable. If `Option Strict` is `Off`, you can pass a variable of any data type except a structure.</param>
  /// <returns>Returns a `String` value containing data-type information about a variable.</returns>
  public static string TypeName(object VarName);

  /// <summary>Returns the highest available subscript for the indicated dimension of an array.</summary>
  /// <param name="Array">Required. Array of any data type. The array in which you want to find the highest possible subscript of a dimension.</param>
  /// <param name="Rank">Optional. `Integer`. The dimension for which the highest possible subscript is to be returned. Use 1 for the first dimension, 2 for the second, and so on. If `Rank` is omitted, 1 is assumed.</param>
  /// <exception cref="T:System.ArgumentNullException">`Array` is `Nothing`.</exception>
  /// <exception cref="T:System.RankException">`Rank` is less than 1, or `Rank` is greater than the rank of `Array`.</exception>
  /// <returns>`Integer`. The highest value the subscript for the specified dimension can contain. If `Array` has only one element, `UBound` returns 0. If `Array` has no elements, for example if it is a zero-length string, `UBound` returns -1.</returns>
  public static int UBound(Array Array, int Rank = 1);

  /// <summary>Returns an `Integer` value containing the data type classification of a variable.</summary>
  /// <param name="VarName">Required. `Object` variable. If `Option Strict` is `Off`, you can pass a variable of any data type except a structure.</param>
  /// <returns>Returns an `Integer` value containing the data type classification of a variable.</returns>
  public static VariantType VarType(object VarName);

  /// <summary>Returns a `String` value containing the Visual Basic data type name of a variable.</summary>
  /// <param name="UrtName">Required. `String` variable containing a type name used by the common language runtime.</param>
  /// <returns>Returns a `String` value containing the Visual Basic data type name of a variable.</returns>
  public static string VbTypeName(string UrtName);
}
