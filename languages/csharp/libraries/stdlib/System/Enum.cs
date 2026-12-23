using System;

/// <summary>Provides the base class for enumerations.</summary>
public class Enum : ValueType {

  /// <summary>Compares this instance to a specified object and returns an indication of their relative values.</summary>
  /// <param name="target">An object to compare, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`target` and this instance are not the same type.</exception>
  /// <exception cref="T:System.InvalidOperationException">This instance is not type `System.SByte`, `System.Int16`, `System.Int32`, `System.Int64`, `System.Byte`, `System.UInt16`, `System.UInt32`, or `System.UInt64`.</exception>
  /// <exception cref="T:System.NullReferenceException">This instance is null.</exception>
  /// <returns>A signed number that indicates the relative values of this instance and `target`. ``` Value`` Meaning```` Less than zero`` The value of this instance is less than the value of `target`.```` Zero`` The value of this instance is equal to the value of `target`.```` Greater than zero`` The value of this instance is greater than the value of `target`, or `target` is `null`.```</returns>
  public int CompareTo(object target);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` is an enumeration value of the same type and with the same underlying value as this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Converts the specified value of a specified enumerated type to its equivalent string representation according to the specified format.</summary>
  /// <param name="enumType">The enumeration type of the value to convert.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="format">The output format to use.</param>
  /// <exception cref="T:System.ArgumentNullException">The `enumType`, `value`, or `format` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `enumType` parameter is not an `System.Enum` type. -or- The `value` is from an enumeration that differs in type from `enumType`. -or- The type of `value` is not an underlying type of `enumType`.</exception>
  /// <exception cref="T:System.FormatException">The `format` parameter contains an invalid value.</exception>
  /// <exception cref="T:System.InvalidOperationException">`format` equals "X", but the enumeration type is unknown. -or- .NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>A string representation of `value`.</returns>
  public static string Format(Type enumType, object value, string format);

  /// <summary>Returns the hash code for the value of this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Retrieves the name of the constant in the specified enumeration that has the specified value.</summary>
  /// <param name="enumType">An enumeration type.</param>
  /// <param name="value">The value of a particular enumerated constant in terms of its underlying type.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` or `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`. -or- `value` is neither of type `enumType` nor does it have the same underlying type as `enumType`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>A string containing the name of the enumerated constant in `enumType` whose value is `value`; or `null` if no such constant is found.</returns>
  public static string GetName(Type enumType, object value);

  /// <summary>Retrieves an array of the names of the constants in a specified enumeration.</summary>
  /// <param name="enumType">An enumeration type.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` parameter is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>A string array of the names of the constants in `enumType`.</returns>
  public static string[] GetNames(Type enumType);

  /// <summary>Retrieves an array of the names of the constants in a specified enumeration type.</summary>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>A string array of the names of the constants in `TEnum`.</returns>
  public static string[] GetNames<TEnum>();

  /// <summary>Retrieves the name of the constant in the specified enumeration type that has the specified value.</summary>
  /// <param name="value">The value of a particular enumerated constant in terms of its underlying type.</param>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>A string containing the name of the enumerated constant in `TEnum` whose value is `value`; or `null` if no such constant is found.</returns>
  public static string GetName<TEnum>(TEnum value);

  /// <summary>Returns the type code of the underlying type of this enumeration member.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumeration type is unknown.</exception>
  /// <returns>The type code of the underlying type of this instance.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Returns the underlying type of the specified enumeration.</summary>
  /// <param name="enumType">The enumeration whose underlying type will be retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <returns>The underlying type of `enumType`.</returns>
  public static Type GetUnderlyingType(Type enumType);

  /// <summary>Retrieves an array of the values of the constants in a specified enumeration.</summary>
  /// <param name="enumType">An enumeration type.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method is invoked by reflection in a reflection-only context, -or- `enumType` is a type from an assembly loaded in a reflection-only context.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An array that contains the values of the constants in `enumType`.</returns>
  public static Array GetValues(Type enumType);

  /// <summary>Retrieves an array of the values of the underlying type constants in a specified enumeration.</summary>
  /// <param name="enumType">An enumeration type.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is null.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an enumeration type.</exception>
  /// <returns>An array that contains the values of the underlying type constants in `enumType`.</returns>
  public static Array GetValuesAsUnderlyingType(Type enumType);

  /// <summary>Retrieves an array of the values of the underlying type constants in a specified enumeration type.</summary>
  /// <returns>An array that contains the values of the underlying type constants in `TEnum`.</returns>
  public static Array GetValuesAsUnderlyingType<TEnum>();

  /// <summary>Retrieves an array of the values of the constants in a specified enumeration type.</summary>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>An array that contains the values of the constants in `TEnum`.</returns>
  public static TEnum[] GetValues<TEnum>();

  /// <summary>Determines whether one or more bit fields are set in the current instance.</summary>
  /// <param name="flag">An enumeration value.</param>
  /// <exception cref="T:System.ArgumentException">`flag` is a different type than the current instance.</exception>
  /// <returns>`true` if the bit field or bit fields that are set in `flag` are also set in the current instance; otherwise, `false`.</returns>
  public bool HasFlag(Enum flag);

  /// <summary>Returns a Boolean telling whether a given integral value, or its name as a string, exists in a specified enumeration.</summary>
  /// <param name="enumType">An enumeration type.</param>
  /// <param name="value">The value or name of a constant in `enumType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` or `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `Enum`. -or- The type of `value` is an enumeration, but it is not an enumeration of type `enumType`. -or- The type of `value` is not an underlying type of `enumType`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`value` is not type `System.SByte`, `System.Int16`, `System.Int32`, `System.Int64`, `System.Byte`, `System.UInt16`, `System.UInt32`, or `System.UInt64`, or `System.String`.</exception>
  /// <returns>`true` if a constant in `enumType` has a value equal to `value`; otherwise, `false`.</returns>
  public static bool IsDefined(Type enumType, object value);

  /// <summary>Returns a boolean telling whether a given integral value, or its name as a string, exists in a specified enumeration.</summary>
  /// <param name="value">The value or name of a constant in `TEnum`.</param>
  /// <returns>`true` if a given integral value, or its name as a string, exists in a specified enumeration; `false` otherwise.</returns>
  public static bool IsDefined<TEnum>(TEnum value);

  /// <summary>Converts the span of characters representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object.</summary>
  /// <param name="enumType">An enumeration type.</param>
  /// <param name="value">A span containing the name or value to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is either an empty string or only contains white space.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is a name, but not one of the named constants defined for the enumeration.</exception>
  /// <exception cref="T:System.OverflowException">`value` is outside the range of the underlying type of `enumType`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An object of type `enumType` whose value is represented by `value`.</returns>
  public static object Parse(Type enumType, ReadOnlySpan<char> value);

  /// <summary>Converts the span of characters representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object. A parameter specifies whether the operation is case-insensitive.</summary>
  /// <param name="enumType">An enumeration type.</param>
  /// <param name="value">A span containing the name or value to convert.</param>
  /// <param name="ignoreCase">`true` to ignore case; `false` to regard case.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is either an empty string or only contains white space.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is a name, but not one of the named constants defined for the enumeration.</exception>
  /// <exception cref="T:System.OverflowException">`value` is outside the range of the underlying type of `enumType`</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An object of type `enumType` whose value is represented by `value`.</returns>
  public static object Parse(Type enumType, ReadOnlySpan<char> value, bool ignoreCase);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object.</summary>
  /// <param name="enumType">An enumeration type.</param>
  /// <param name="value">A string containing the name or value to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` or `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`. -or- `value` is either an empty string or only contains white space. -or- `value` is a name, but not one of the named constants defined for the enumeration.</exception>
  /// <exception cref="T:System.OverflowException">`value` is outside the range of the underlying type of `enumType`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An object of type `enumType` whose value is represented by `value`.</returns>
  public static object Parse(Type enumType, string value);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object. A parameter specifies whether the operation is case-insensitive.</summary>
  /// <param name="enumType">An enumeration type.</param>
  /// <param name="value">A string containing the name or value to convert.</param>
  /// <param name="ignoreCase">`true` to ignore case; `false` to regard case.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` or `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`. -or- `value` is either an empty string ("") or only contains white space. -or- `value` is a name, but not one of the named constants defined for the enumeration.</exception>
  /// <exception cref="T:System.OverflowException">`value` is outside the range of the underlying type of `enumType`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An object of type `enumType` whose value is represented by `value`.</returns>
  public static object Parse(Type enumType, string value, bool ignoreCase);

  /// <summary>Converts the span of characters representation of the name or numeric value of one or more enumerated constants specified by `TEnum` to an equivalent enumerated object.</summary>
  /// <param name="value">A span containing the name or value to convert.</param>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an `System.Enum` type.</exception>
  /// <exception cref="T:System.ArgumentException">`value` does not contain enumeration information.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>`TEnum` An object of type `TEnum` whose value is represented by `value`.</returns>
  public static TEnum Parse<TEnum>(ReadOnlySpan<char> value);

  /// <summary>Converts the span of characters representation of the name or numeric value of one or more enumerated constants specified by `TEnum` to an equivalent enumerated object. A parameter specifies whether the operation is case-insensitive.</summary>
  /// <param name="value">A span containing the name or value to convert.</param>
  /// <param name="ignoreCase">`true` to ignore case; `false` to regard case.</param>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an `System.Enum` type.</exception>
  /// <exception cref="T:System.ArgumentException">`value` does not contain enumeration information.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>`TEnum` An object of type `TEnum` whose value is represented by `value`.</returns>
  public static TEnum Parse<TEnum>(ReadOnlySpan<char> value, bool ignoreCase);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants specified by `TEnum` to an equivalent enumerated object.</summary>
  /// <param name="value">A string containing the name or value to convert.</param>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an `System.Enum` type.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` does not contain enumeration information.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>An object of type `TEnum` whose value is represented by `value`.</returns>
  public static TEnum Parse<TEnum>(string value);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants specified by `TEnum` to an equivalent enumerated object. A parameter specifies whether the operation is case-insensitive.</summary>
  /// <param name="value">A string containing the name or value to convert.</param>
  /// <param name="ignoreCase">`true` to ignore case; `false` to regard case.</param>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an `System.Enum` type.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` does not contain enumeration information.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>An object of type `TEnum` whose value is represented by `value`.</returns>
  public static TEnum Parse<TEnum>(string value, bool ignoreCase);

  /// <summary>Converts the specified 8-bit unsigned integer to an enumeration member.</summary>
  /// <param name="enumType">The enumeration type to return.</param>
  /// <param name="value">The value to convert to an enumeration member.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An instance of the enumeration set to `value`.</returns>
  public static object ToObject(Type enumType, byte value);

  /// <summary>Converts the specified 16-bit signed integer to an enumeration member.</summary>
  /// <param name="enumType">The enumeration type to return.</param>
  /// <param name="value">The value to convert to an enumeration member.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An instance of the enumeration set to `value`.</returns>
  public static object ToObject(Type enumType, short value);

  /// <summary>Converts the specified 32-bit signed integer to an enumeration member.</summary>
  /// <param name="enumType">The enumeration type to return.</param>
  /// <param name="value">The value to convert to an enumeration member.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An instance of the enumeration set to `value`.</returns>
  public static object ToObject(Type enumType, int value);

  /// <summary>Converts the specified 64-bit signed integer to an enumeration member.</summary>
  /// <param name="enumType">The enumeration type to return.</param>
  /// <param name="value">The value to convert to an enumeration member.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An instance of the enumeration set to `value`.</returns>
  public static object ToObject(Type enumType, long value);

  /// <summary>Converts the specified object with an integer value to an enumeration member.</summary>
  /// <param name="enumType">The enumeration type to return.</param>
  /// <param name="value">The value convert to an enumeration member.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` or `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`. -or- `value` is not type `System.SByte`, `System.Int16`, `System.Int32`, `System.Int64`, `System.Byte`, `System.UInt16`, `System.UInt32`, or `System.UInt64`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An enumeration object whose value is `value`.</returns>
  public static object ToObject(Type enumType, object value);

  /// <summary>Converts the specified 8-bit signed integer value to an enumeration member.</summary>
  /// <param name="enumType">The enumeration type to return.</param>
  /// <param name="value">The value to convert to an enumeration member.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An instance of the enumeration set to `value`.</returns>
  public static object ToObject(Type enumType, sbyte value);

  /// <summary>Converts the specified 16-bit unsigned integer value to an enumeration member.</summary>
  /// <param name="enumType">The enumeration type to return.</param>
  /// <param name="value">The value to convert to an enumeration member.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An instance of the enumeration set to `value`.</returns>
  public static object ToObject(Type enumType, ushort value);

  /// <summary>Converts the specified 32-bit unsigned integer value to an enumeration member.</summary>
  /// <param name="enumType">The enumeration type to return.</param>
  /// <param name="value">The value to convert to an enumeration member.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An instance of the enumeration set to `value`.</returns>
  public static object ToObject(Type enumType, uint value);

  /// <summary>Converts the specified 64-bit unsigned integer value to an enumeration member.</summary>
  /// <param name="enumType">The enumeration type to return.</param>
  /// <param name="value">The value to convert to an enumeration member.</param>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an `System.Enum`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>An instance of the enumeration set to `value`.</returns>
  public static object ToObject(Type enumType, ulong value);

  /// <summary>Converts the value of this instance to its equivalent string representation.</summary>
  /// <returns>The string representation of the value of this instance.</returns>
  public string ToString();

  /// <summary>This method overload is obsolete; use `System.Enum.ToString`.</summary>
  /// <param name="provider">(obsolete)</param>
  /// <returns>The string representation of the value of this instance.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the value of this instance to its equivalent string representation using the specified format.</summary>
  /// <param name="format">A format string.</param>
  /// <exception cref="T:System.FormatException">`format` contains an invalid specification.</exception>
  /// <exception cref="T:System.InvalidOperationException">`format` equals "X", but the enumeration type is unknown.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format`.</returns>
  public string ToString(string format);

  /// <summary>This method overload is obsolete; use `System.Enum.ToString(System.String)`.</summary>
  /// <param name="format">A format specification.</param>
  /// <param name="provider">(Obsolete.)</param>
  /// <exception cref="T:System.FormatException">`format` does not contain a valid format specification.</exception>
  /// <exception cref="T:System.InvalidOperationException">`format` equals "X", but the enumeration type is unknown.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format`.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Tries to format the value of the enumerated type instance into the provided span of characters.</summary>
  /// <param name="destination">The span into which to write the instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the character that represents the standard format string that defines the acceptable format of destination. This value can be empty, or "g", "d", "f", or "x".</param>
  /// <exception cref="T:System.FormatException">The format parameter contains an invalid value.</exception>
  /// <returns>`true` if the formatting was successful; otherwise, `false` if the destination span wasn't large enough to contain the formatted value.</returns>
  public static bool TryFormat<TEnum>(TEnum value, Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default);

  /// <summary>Converts the span of characters representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object. A parameter specifies whether the operation is case-insensitive.</summary>
  /// <param name="enumType">The enum type to use for parsing.</param>
  /// <param name="value">The span representation of the name or numeric value of one or more enumerated constants.</param>
  /// <param name="ignoreCase">`true` to read `enumType` in case insensitive mode; `false` to read `enumType` in case sensitive mode.</param>
  /// <param name="result">When this method returns `true`, contains an enumeration constant that represents the parsed value.</param>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>`true` if the conversion succeeded; `false` otherwise.</returns>
  public static bool TryParse(Type enumType, ReadOnlySpan<char> value, bool ignoreCase, out object result);

  /// <summary>Converts the span of characters representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object.</summary>
  /// <param name="enumType">The enum type to use for parsing.</param>
  /// <param name="value">The span representation of the name or numeric value of one or more enumerated constants.</param>
  /// <param name="result">When this method returns `true`, contains an enumeration constant that represents the parsed value.</param>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>`true` if the conversion succeeded; `false` otherwise.</returns>
  public static bool TryParse(Type enumType, ReadOnlySpan<char> value, out object result);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object.</summary>
  /// <param name="enumType">The enum type to use for parsing.</param>
  /// <param name="value">The string representation of the name or numeric value of one or more enumerated constants.</param>
  /// <param name="ignoreCase">`true` to read `value` in case insensitive mode; `false` to read `value` in case sensitive mode.</param>
  /// <param name="result">When this method returns `true`, contains an enumeration constant that represents the parsed value.</param>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>`true` if the conversion succeeded; `false` otherwise.</returns>
  public static bool TryParse(Type enumType, string value, bool ignoreCase, out object result);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object.</summary>
  /// <param name="enumType">The enum type to use for parsing.</param>
  /// <param name="value">The string representation of the name or numeric value of one or more enumerated constants.</param>
  /// <param name="result">When this method returns `true`, contains an enumeration constant that represents the parsed value.</param>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `enumType` is a Boolean-backed enumeration type.</exception>
  /// <returns>`true` if the conversion succeeded; `false` otherwise.</returns>
  public static bool TryParse(Type enumType, string value, out object result);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object. A parameter specifies whether the operation is case-sensitive. The return value indicates whether the conversion succeeded.</summary>
  /// <param name="value">The span representation of the name or numeric value of one or more enumerated constants.</param>
  /// <param name="ignoreCase">`true` to ignore case; `false` to consider case.</param>
  /// <param name="result">When this method returns `true`, contains an enumeration constant that represents the parsed value.</param>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an enumeration type.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>`true` if the conversion succeeded; `false` otherwise.</returns>
  public static bool TryParse<TEnum>(ReadOnlySpan<char> value, bool ignoreCase, out TEnum result);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object.</summary>
  /// <param name="value">The span representation of the name or numeric value of one or more enumerated constants.</param>
  /// <param name="result">When this method returns `true`, contains an enumeration constant that represents the parsed value.</param>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an enumeration type.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>`true` if the conversion succeeded; `false` otherwise.</returns>
  public static bool TryParse<TEnum>(ReadOnlySpan<char> value, out TEnum result);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object. A parameter specifies whether the operation is case-sensitive. The return value indicates whether the conversion succeeded.</summary>
  /// <param name="value">The string representation of the enumeration name or underlying value to convert.</param>
  /// <param name="ignoreCase">`true` to ignore case; `false` to consider case.</param>
  /// <param name="result">When this method returns, contains an object of type `TEnum` whose value is represented by `value` if the parse operation succeeds. If the parse operation fails, contains the default value of the underlying type of `TEnum`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an enumeration type.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>`true` if the `value` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse<TEnum>(string value, bool ignoreCase, out TEnum result);

  /// <summary>Converts the string representation of the name or numeric value of one or more enumerated constants to an equivalent enumerated object. The return value indicates whether the conversion succeeded.</summary>
  /// <param name="value">The case-sensitive string representation of the enumeration name or underlying value to convert.</param>
  /// <param name="result">When this method returns, contains an object of type `TEnum` whose value is represented by `value` if the parse operation succeeds. If the parse operation fails, contains the default value of the underlying type of `TEnum`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an enumeration type.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET 8 and later versions: `TEnum` is a Boolean-backed enumeration type.</exception>
  /// <returns>`true` if the `value` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse<TEnum>(string value, out TEnum result);
}
