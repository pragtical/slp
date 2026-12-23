using Microsoft.VisualBasic;

/// <summary>The `Conversion` module contains the procedures used to perform various conversion operations.</summary>
public class Conversion {

  /// <summary>Converts an object to the specified type.</summary>
  /// <param name="Expression">The object to convert.</param>
  /// <param name="TargetType">The type to which to convert the object.</param>
  /// <returns>An object whose type at run time is the requested target type.</returns>
  public static object CTypeDynamic(object Expression, Type TargetType);

  /// <summary>Converts an object to the specified generic type.</summary>
  /// <param name="Expression">The object to convert.</param>
  /// <returns>An object statically typed as the requested generic type.</returns>
  public static TargetType CTypeDynamic<TargetType>(object Expression);

  /// <summary>Returns the error message that corresponds to a given error number.</summary>
  /// <exception cref="T:System.ArgumentException">`ErrorNumber` is out of range.</exception>
  /// <returns>The error message that corresponds to the most recent run-time error.</returns>
  public static string ErrorToString();

  /// <summary>Returns the error message that corresponds to a given error number.</summary>
  /// <param name="ErrorNumber">Optional. Any valid error number.</param>
  /// <exception cref="T:System.ArgumentException">`ErrorNumber` is out of range.</exception>
  /// <returns>The error message that corresponds to a given error number.</returns>
  public static string ErrorToString(int ErrorNumber);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Decimal` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static decimal Fix(decimal Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `System.Double` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static double Fix(double Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Short` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static short Fix(short Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Integer` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static int Fix(int Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Long` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static long Fix(long Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Object` or any valid numeric expression. If `Number` contains `Nothing`, `Nothing` is returned.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static object Fix(object Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `System.Single` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static float Fix(float Number);

  /// <summary>Returns a string representing the hexadecimal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the hexadecimal value of a number.</returns>
  public static string Hex(byte Number);

  /// <summary>Returns a string representing the hexadecimal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the hexadecimal value of a number.</returns>
  public static string Hex(short Number);

  /// <summary>Returns a string representing the hexadecimal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the hexadecimal value of a number.</returns>
  public static string Hex(int Number);

  /// <summary>Returns a string representing the hexadecimal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the hexadecimal value of a number.</returns>
  public static string Hex(long Number);

  /// <summary>Returns a string representing the hexadecimal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the hexadecimal value of a number.</returns>
  public static string Hex(object Number);

  /// <summary>Returns a string representing the hexadecimal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the hexadecimal value of a number.</returns>
  public static string Hex(sbyte Number);

  /// <summary>Returns a string representing the hexadecimal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the hexadecimal value of a number.</returns>
  public static string Hex(ushort Number);

  /// <summary>Returns a string representing the hexadecimal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the hexadecimal value of a number.</returns>
  public static string Hex(uint Number);

  /// <summary>Returns a string representing the hexadecimal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the hexadecimal value of a number.</returns>
  public static string Hex(ulong Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Decimal` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static decimal Int(decimal Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `System.Double` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static double Int(double Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Short` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static short Int(short Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Integer` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static int Int(int Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Long` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static long Int(long Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `Object` or any valid numeric expression. If `Number` contains `Nothing`, `Nothing` is returned.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static object Int(object Number);

  /// <summary>Returns the integer portion of a number.</summary>
  /// <param name="Number">Required. A number of type `System.Single` or any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">Number is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">Number is not a numeric type.</exception>
  /// <returns>The integer portion of a number.</returns>
  public static float Int(float Number);

  /// <summary>Returns a string representing the octal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the octal value of a number.</returns>
  public static string Oct(byte Number);

  /// <summary>Returns a string representing the octal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the octal value of a number.</returns>
  public static string Oct(short Number);

  /// <summary>Returns a string representing the octal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the octal value of a number.</returns>
  public static string Oct(int Number);

  /// <summary>Returns a string representing the octal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the octal value of a number.</returns>
  public static string Oct(long Number);

  /// <summary>Returns a string representing the octal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the octal value of a number.</returns>
  public static string Oct(object Number);

  /// <summary>Returns a string representing the octal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the octal value of a number.</returns>
  public static string Oct(sbyte Number);

  /// <summary>Returns a string representing the octal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the octal value of a number.</returns>
  public static string Oct(ushort Number);

  /// <summary>Returns a string representing the octal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the octal value of a number.</returns>
  public static string Oct(uint Number);

  /// <summary>Returns a string representing the octal value of a number.</summary>
  /// <param name="Number">Required. Any valid numeric expression or `String` expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.ArgumentException">`Number` is not a numeric type.</exception>
  /// <returns>A string representing the octal value of a number.</returns>
  public static string Oct(ulong Number);

  /// <summary>Returns a `String` representation of a number.</summary>
  /// <param name="Number">Required. An `Object` containing any valid numeric expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`Number` is not specified.</exception>
  /// <exception cref="T:System.InvalidCastException">`Number` is not a numeric type.</exception>
  /// <returns>A `String` representation of a number.</returns>
  public static string Str(object Number);

  /// <summary>Returns the numbers contained in a string as a numeric value of appropriate type.</summary>
  /// <param name="Expression">Required. Any valid `String` expression, `Object` variable, or `Char` value. If `Expression` is of type `Object`, its value must be convertible to `String` or an `System.ArgumentException` error occurs.</param>
  /// <exception cref="T:System.OverflowException">`InputStr` is too large.</exception>
  /// <exception cref="T:System.ArgumentException">`Expression` is an `Object` type expression that is not convertible to `String`.</exception>
  /// <returns>The numbers contained in a string as a numeric value of appropriate type.</returns>
  public static int Val(char Expression);

  /// <summary>Returns the numbers contained in a string as a numeric value of appropriate type.</summary>
  /// <param name="Expression">Required. Any valid `String` expression, `Object` variable, or `Char` value. If `Expression` is of type `Object`, its value must be convertible to `String` or an `System.ArgumentException` error occurs.</param>
  /// <exception cref="T:System.OverflowException">`InputStr` is too large.</exception>
  /// <exception cref="T:System.ArgumentException">`Expression` is an `Object` type expression that is not convertible to `String`.</exception>
  /// <returns>The numbers contained in a string as a numeric value of appropriate type.</returns>
  public static double Val(object Expression);

  /// <summary>Returns the numbers contained in a string as a numeric value of appropriate type.</summary>
  /// <param name="InputStr">Required. Any valid `String` expression, `Object` variable, or `Char` value. If `Expression` is of type `Object`, its value must be convertible to `String` or an `System.ArgumentException` error occurs.</param>
  /// <exception cref="T:System.OverflowException">`InputStr` is too large.</exception>
  /// <exception cref="T:System.ArgumentException">`Expression` is an `Object` type expression that is not convertible to `String`.</exception>
  /// <returns>The numbers contained in a string as a numeric value of appropriate type.</returns>
  public static double Val(string InputStr);
}
