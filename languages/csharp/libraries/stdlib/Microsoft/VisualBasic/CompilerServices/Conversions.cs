using Microsoft.VisualBasic.CompilerServices;

/// <summary>Provides methods that perform various type conversions.</summary>
public class Conversions {

  /// <summary>Converts an object to the specified type.</summary>
  /// <param name="Expression">The object to convert.</param>
  /// <param name="TargetType">The type to which to convert the object.</param>
  /// <returns>An object of the specified target type.</returns>
  public static object ChangeType(object Expression, Type TargetType);

  /// <summary>Converts an object to the specified type.</summary>
  /// <param name="Expression">The object to convert.</param>
  /// <param name="TargetType">The type to which to convert the object.</param>
  /// <returns>An object of the specified target type.</returns>
  public static object FallbackUserDefinedConversion(object Expression, Type TargetType);

  /// <summary>Converts a `System.Char` value to a string, given a byte count.</summary>
  /// <param name="Value">The `Char` value to convert.</param>
  /// <param name="Count">The byte count of the `Char` value.</param>
  /// <returns>The string representation of the specified value.</returns>
  public static string FromCharAndCount(char Value, int Count);

  /// <summary>Converts a `System.Char` array to a string.</summary>
  /// <param name="Value">The `Char` array to convert.</param>
  /// <returns>The string representation of the specified array.</returns>
  public static string FromCharArray(char[] Value);

  /// <summary>Converts a subset of a `System.Char` array to a string.</summary>
  /// <param name="Value">The `Char` array to convert.</param>
  /// <param name="StartIndex">Zero-based index of the start position.</param>
  /// <param name="Length">Length of the subset in bytes.</param>
  /// <returns>The string representation of the specified array from the start position to the specified length.</returns>
  public static string FromCharArraySubset(char[] Value, int StartIndex, int Length);

  /// <summary>Converts an object to a `System.Boolean` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>A `Boolean` value. Returns `False` if the object is null; otherwise, `True`.</returns>
  public static bool ToBoolean(object Value);

  /// <summary>Converts a string to a `System.Boolean` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>A `Boolean` value. Returns `False` if the string is null; otherwise, `True`.</returns>
  public static bool ToBoolean(string Value);

  /// <summary>Converts an object to a `System.Byte` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `Byte` value of the object.</returns>
  public static byte ToByte(object Value);

  /// <summary>Converts a string to a `System.Byte` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `Byte` value of the string.</returns>
  public static byte ToByte(string Value);

  /// <summary>Converts an object to a `System.Char` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `Char` value of the object.</returns>
  public static char ToChar(object Value);

  /// <summary>Converts a string to a `System.Char` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `Char` value of the string.</returns>
  public static char ToChar(string Value);

  /// <summary>Converts an object to a one-dimensional `System.Char` array.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>A one-dimensional `Char` array.</returns>
  public static char[] ToCharArrayRankOne(object Value);

  /// <summary>Converts a string to a one-dimensional `System.Char` array.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>A one-dimensional `Char` array.</returns>
  public static char[] ToCharArrayRankOne(string Value);

  /// <summary>Converts an object to a `System.DateTime` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `DateTime` value of the object.</returns>
  public static DateTime ToDate(object Value);

  /// <summary>Converts a string to a `System.DateTime` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `DateTime` value of the string.</returns>
  public static DateTime ToDate(string Value);

  /// <summary>Converts a `System.Boolean` value to a `System.Decimal` value.</summary>
  /// <param name="Value">A Boolean value to convert.</param>
  /// <returns>The `Decimal` value of the Boolean value.</returns>
  public static decimal ToDecimal(bool Value);

  /// <summary>Converts an object to a `System.Decimal` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `Decimal` value of the object.</returns>
  public static decimal ToDecimal(object Value);

  /// <summary>Converts a string to a `System.Decimal` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `Decimal` value of the string.</returns>
  public static decimal ToDecimal(string Value);

  /// <summary>Converts an object to a `System.Double` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `System.Double` value of the object.</returns>
  public static double ToDouble(object Value);

  /// <summary>Converts a string to a `System.Double` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `System.Double` value of the string.</returns>
  public static double ToDouble(string Value);

  /// <summary>Converts an object to a generic type `T`.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>A structure or object of generic type `T`.</returns>
  public static T ToGenericParameter<T>(object Value);

  /// <summary>Converts an object to an integer value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `int` value of the object.</returns>
  public static int ToInteger(object Value);

  /// <summary>Converts a string to an integer value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `int` value of the string.</returns>
  public static int ToInteger(string Value);

  /// <summary>Converts an object to a `Long` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `Long` value of the object.</returns>
  public static long ToLong(object Value);

  /// <summary>Converts a string to a `Long` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `Long` value of the string.</returns>
  public static long ToLong(string Value);

  /// <summary>Converts an object to an `System.SByte` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `SByte` value of the object.</returns>
  public static sbyte ToSByte(object Value);

  /// <summary>Converts a string to an `System.SByte` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `SByte` value of the string.</returns>
  public static sbyte ToSByte(string Value);

  /// <summary>Converts an object to a `Short` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `Short` value of the object.</returns>
  public static short ToShort(object Value);

  /// <summary>Converts a string to a `Short` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `Short` value of the string.</returns>
  public static short ToShort(string Value);

  /// <summary>Converts an object to a `System.Single` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `System.Single` value of the object.</returns>
  public static float ToSingle(object Value);

  /// <summary>Converts a `System.String` to a `System.Single` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `System.Single` value of the string.</returns>
  public static float ToSingle(string Value);

  /// <summary>Converts a `System.Boolean` value to a `System.String`.</summary>
  /// <param name="Value">The `Boolean` value to convert.</param>
  /// <returns>The `String` representation of the `Boolean` value.</returns>
  public static string ToString(bool Value);

  /// <summary>Converts a `System.Byte` value to a `System.String`.</summary>
  /// <param name="Value">The `Byte` value to convert.</param>
  /// <returns>The `String` representation of the `Byte` value.</returns>
  public static string ToString(byte Value);

  /// <summary>Converts a `System.Char` value to a `System.String`.</summary>
  /// <param name="Value">The `Char` value to convert.</param>
  /// <returns>The `String` representation of the `Char` value.</returns>
  public static string ToString(char Value);

  /// <summary>Converts a `System.DateTime` value to a `System.String` value.</summary>
  /// <param name="Value">The `DateTime` value to convert.</param>
  /// <returns>The `String` representation of the `DateTime` value.</returns>
  public static string ToString(DateTime Value);

  /// <summary>Converts a `System.Decimal` value to a `System.String` value.</summary>
  /// <param name="Value">The `Decimal` value to convert.</param>
  /// <returns>The `String` representation of the `Decimal` value.</returns>
  public static string ToString(decimal Value);

  /// <summary>Converts a `System.Decimal` value to a `System.String` value, using the specified number format.</summary>
  /// <param name="Value">The `decimal` value to convert.</param>
  /// <param name="NumberFormat">The number format to use, according to `System.Globalization.NumberFormatInfo`.</param>
  /// <returns>The `String` representation of the `Decimal` value.</returns>
  public static string ToString(decimal Value, NumberFormatInfo NumberFormat);

  /// <summary>Converts a `System.Double` value to a `System.String` value.</summary>
  /// <param name="Value">The `System.Double` value to convert.</param>
  /// <returns>The string representation of the `System.Double` value.</returns>
  public static string ToString(double Value);

  /// <summary>Converts a `System.Double` value to a `System.String` value, using the specified number format.</summary>
  /// <param name="Value">The `System.Double` value to convert.</param>
  /// <param name="NumberFormat">The number format to use, according to `System.Globalization.NumberFormatInfo`.</param>
  /// <returns>The string representation of the `System.Double` value.</returns>
  public static string ToString(double Value, NumberFormatInfo NumberFormat);

  /// <summary>Converts a `Short` value to a `System.String` value.</summary>
  /// <param name="Value">The `Short` value to convert.</param>
  /// <returns>The `String` representation of the `Short` value.</returns>
  public static string ToString(short Value);

  /// <summary>Converts an integer value to a `System.String` value.</summary>
  /// <param name="Value">The `int` value to convert.</param>
  /// <returns>The `String` representation of the `int` value.</returns>
  public static string ToString(int Value);

  /// <summary>Converts a `Long` value to a `System.String` value.</summary>
  /// <param name="Value">The `Long` value to convert.</param>
  /// <returns>The `String` representation of the `Long` value.</returns>
  public static string ToString(long Value);

  /// <summary>Converts an object to a `System.String` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `String` representation of the object.</returns>
  public static string ToString(object Value);

  /// <summary>Converts a `System.Single` value (a single-precision floating point number) to a `System.String` value.</summary>
  /// <param name="Value">The `System.Single` value to convert.</param>
  /// <returns>The string representation of the `System.Single` value.</returns>
  public static string ToString(float Value);

  /// <summary>Converts a `System.Single` value to a `System.String` value, using the specified number format.</summary>
  /// <param name="Value">The `System.Single` value to convert.</param>
  /// <param name="NumberFormat">The number format to use, according to `System.Globalization.NumberFormatInfo`.</param>
  /// <returns>The string representation of the `System.Single` value.</returns>
  public static string ToString(float Value, NumberFormatInfo NumberFormat);

  /// <summary>Converts a `uint` value to a `System.String` value.</summary>
  /// <param name="Value">The `Uint` value to convert.</param>
  /// <returns>The `String` representation of the `Uint` value.</returns>
  public static string ToString(uint Value);

  /// <summary>Converts a `Ulong` value to a `System.String` value.</summary>
  /// <param name="Value">The `Ulong` value to convert.</param>
  /// <returns>The `String` representation of the `Ulong` value.</returns>
  public static string ToString(ulong Value);

  /// <summary>Converts an object to a `Uint` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `Uint` value of the object.</returns>
  public static uint ToUInteger(object Value);

  /// <summary>Converts a string to a `Uint` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `Uint` value of the string.</returns>
  public static uint ToUInteger(string Value);

  /// <summary>Converts an object to a `Ulong` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `Ulong` value of the object.</returns>
  public static ulong ToULong(object Value);

  /// <summary>Converts a string to a `Ulong` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `Ulong` value of the string.</returns>
  public static ulong ToULong(string Value);

  /// <summary>Converts an object to a `Ushort` value.</summary>
  /// <param name="Value">The object to convert.</param>
  /// <returns>The `Ushort` value of the object.</returns>
  public static ushort ToUShort(object Value);

  /// <summary>Converts a string to a `Ushort` value.</summary>
  /// <param name="Value">The string to convert.</param>
  /// <returns>The `Ushort` value of the string.</returns>
  public static ushort ToUShort(string Value);
}
