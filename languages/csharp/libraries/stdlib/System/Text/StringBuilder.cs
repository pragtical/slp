using System.Text;

/// <summary>Represents a mutable string of characters. This class cannot be inherited.</summary>
public class StringBuilder {

  /// <summary>Gets or sets the maximum number of characters that can be contained in the memory allocated by the current instance.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than the current length of this instance. -or- The value specified for a set operation is greater than the maximum capacity.</exception>
  /// <returns>The maximum number of characters that can be contained in the memory allocated by the current instance. Its value can range from `System.Text.StringBuilder.Length` to `System.Text.StringBuilder.MaxCapacity`.</returns>
  public int Capacity { get; set; }

  /// <summary>Gets or sets the character at the specified character position in this instance.</summary>
  /// <param name="index">The position of the character.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the bounds of this instance while setting a character.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is outside the bounds of this instance while getting a character.</exception>
  /// <returns>The Unicode character at position `index`.</returns>
  public char Chars { get; set; }

  /// <summary>Gets or sets the length of the current `System.Text.StringBuilder` object.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than zero or greater than `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>The length of this instance.</returns>
  public int Length { get; set; }

  /// <summary>Gets the maximum capacity of this instance.</summary>
  /// <returns>The maximum number of characters this instance can hold.</returns>
  public int MaxCapacity { get; }

  /// <summary>Initializes a new instance of the `System.Text.StringBuilder` class.</summary>
  public StringBuilder();

  /// <summary>Initializes a new instance of the `System.Text.StringBuilder` class using the specified capacity.</summary>
  /// <param name="capacity">The suggested starting size of this instance.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public StringBuilder(int capacity);

  /// <summary>Initializes a new instance of the `System.Text.StringBuilder` class that starts with a specified capacity and can grow to a specified maximum.</summary>
  /// <param name="capacity">The suggested starting size of the `System.Text.StringBuilder`.</param>
  /// <param name="maxCapacity">The maximum number of characters the current string can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maxCapacity` is less than one, `capacity` is less than zero, or `capacity` is greater than `maxCapacity`.</exception>
  public StringBuilder(int capacity, int maxCapacity);

  /// <summary>Initializes a new instance of the `System.Text.StringBuilder` class using the specified string.</summary>
  /// <param name="value">The string used to initialize the value of the instance. If `value` is `null`, the new `System.Text.StringBuilder` will contain the empty string (that is, it contains `System.String.Empty`).</param>
  public StringBuilder(string value);

  /// <summary>Initializes a new instance of the `System.Text.StringBuilder` class using the specified string and capacity.</summary>
  /// <param name="value">The string used to initialize the value of the instance. If `value` is `null`, the new `System.Text.StringBuilder` will contain the empty string (that is, it contains `System.String.Empty`).</param>
  /// <param name="capacity">The suggested starting size of the `System.Text.StringBuilder`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public StringBuilder(string value, int capacity);

  /// <summary>Initializes a new instance of the `System.Text.StringBuilder` class from the specified substring and capacity.</summary>
  /// <param name="value">The string that contains the substring used to initialize the value of this instance. If `value` is `null`, the new `System.Text.StringBuilder` will contain the empty string (that is, it contains `System.String.Empty`).</param>
  /// <param name="startIndex">The position within `value` where the substring begins.</param>
  /// <param name="length">The number of characters in the substring.</param>
  /// <param name="capacity">The suggested starting size of the `System.Text.StringBuilder`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero. -or- `startIndex` plus `length` is not a position within `value`.</exception>
  public StringBuilder(string value, int startIndex, int length, int capacity);

  /// <summary>Appends the string representation of a specified Boolean value to this instance.</summary>
  /// <param name="value">The Boolean value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(bool value);

  /// <summary>Appends the string representation of a specified 8-bit unsigned integer to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(byte value);

  /// <summary>Appends the string representation of a specified `System.Char` object to this instance.</summary>
  /// <param name="value">The UTF-16-encoded code unit to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(char value);

  /// <summary>Call `Append(value)` to obtain a `StringBuilder` value.</summary>
  public StringBuilder Append(Rune value);

  /// <summary>Appends an array of Unicode characters starting at a specified address to this instance.</summary>
  /// <param name="value">A pointer to an array of characters.</param>
  /// <param name="valueCount">The number of characters in the array.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`valueCount` is less than zero. -or- Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <exception cref="T:System.NullReferenceException">`value` is a null pointer.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(char* value, int valueCount);

  /// <summary>Appends a specified number of copies of the string representation of a Unicode character to this instance.</summary>
  /// <param name="value">The character to append.</param>
  /// <param name="repeatCount">The number of times to append `value`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`repeatCount` is less than zero. -or- Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Out of memory.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(char value, int repeatCount);

  /// <summary>Appends the string representation of the Unicode characters in a specified array to this instance.</summary>
  /// <param name="value">The array of characters to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(char[] value);

  /// <summary>Appends the string representation of a specified subarray of Unicode characters to this instance.</summary>
  /// <param name="value">A character array.</param>
  /// <param name="startIndex">The starting position in `value`.</param>
  /// <param name="charCount">The number of characters to append.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`, and `startIndex` and `charCount` are not zero.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charCount` is less than zero. -or- `startIndex` is less than zero. -or- `startIndex` + `charCount` is greater than the length of `value`. -or- Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(char[] value, int startIndex, int charCount);

  /// <summary>Appends the string representation of a specified decimal number to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(decimal value);

  /// <summary>Appends the string representation of a specified double-precision floating-point number to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(double value);

  /// <summary>Appends the specified interpolated string to this instance using the specified format.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="handler">The interpolated string to append.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(IFormatProvider provider, ref AppendInterpolatedStringHandler handler);

  /// <summary>Appends the string representation of a specified 16-bit signed integer to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(short value);

  /// <summary>Appends the string representation of a specified 32-bit signed integer to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(int value);

  /// <summary>Appends the string representation of a specified 64-bit signed integer to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(long value);

  /// <summary>Appends the string representation of a specified object to this instance.</summary>
  /// <param name="value">The object to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(object value);

  /// <summary>Appends the string representation of a specified read-only character memory region to this instance.</summary>
  /// <param name="value">The read-only character memory region to append.</param>
  /// <returns>A reference to this instance after the append operation is completed.</returns>
  public StringBuilder Append(ReadOnlyMemory<char> value);

  /// <summary>Appends the string representation of a specified read-only character span to this instance.</summary>
  /// <param name="value">The read-only character span to append.</param>
  /// <returns>A reference to this instance after the append operation is completed.</returns>
  public StringBuilder Append(ReadOnlySpan<char> value);

  /// <summary>Appends the string representation of a specified 8-bit signed integer to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(sbyte value);

  /// <summary>Appends the string representation of a specified single-precision floating-point number to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(float value);

  /// <summary>Appends a copy of the specified string to this instance.</summary>
  /// <param name="value">The string to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(string value);

  /// <summary>Appends a copy of a specified substring to this instance.</summary>
  /// <param name="value">The string that contains the substring to append.</param>
  /// <param name="startIndex">The starting position of the substring within `value`.</param>
  /// <param name="count">The number of characters in `value` to append.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`, and `startIndex` and `count` are not zero.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` less than zero. -or- `startIndex` less than zero. -or- `startIndex` + `count` is greater than the length of `value`. -or- Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(string value, int startIndex, int count);

  /// <summary>Appends the string representation of a specified string builder to this instance.</summary>
  /// <param name="value">The string builder to append.</param>
  /// <returns>A reference to this instance after the append operation is completed.</returns>
  public StringBuilder Append(StringBuilder value);

  /// <summary>Appends a copy of a substring within a specified string builder to this instance.</summary>
  /// <param name="value">The string builder that contains the substring to append.</param>
  /// <param name="startIndex">The starting position of the substring within `value`.</param>
  /// <param name="count">The number of characters in `value` to append.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(StringBuilder value, int startIndex, int count);

  /// <summary>Appends the specified interpolated string to this instance.</summary>
  /// <param name="handler">The interpolated string to append.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(ref AppendInterpolatedStringHandler handler);

  /// <summary>Appends the string representation of a specified 16-bit unsigned integer to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(ushort value);

  /// <summary>Appends the string representation of a specified 32-bit unsigned integer to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(uint value);

  /// <summary>Appends the string representation of a specified 64-bit unsigned integer to this instance.</summary>
  /// <param name="value">The value to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder Append(ulong value);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of a single argument using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to one (1).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed. After the append operation, this instance contains any data that existed before the operation, suffixed by a copy of `format` in which any format specification is replaced by the string representation of `arg0`.</returns>
  public StringBuilder AppendFormat(IFormatProvider provider, string format, object arg0);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of either of two arguments using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to 2 (two).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed. After the append operation, this instance contains any data that existed before the operation, suffixed by a copy of `format` where any format specification is replaced by the string representation of the corresponding object argument.</returns>
  public StringBuilder AppendFormat(IFormatProvider provider, string format, object arg0, object arg1);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of either of three arguments using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <param name="arg2">The third object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to 3 (three).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed. After the append operation, this instance contains any data that existed before the operation, suffixed by a copy of `format` where any format specification is replaced by the string representation of the corresponding object argument.</returns>
  public StringBuilder AppendFormat(IFormatProvider provider, string format, object arg0, object arg1, object arg2);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of a corresponding argument in a parameter array using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="args">An array of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to the length of the `args` array.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed. After the append operation, this instance contains any data that existed before the operation, suffixed by a copy of `format` where any format specification is replaced by the string representation of the corresponding object argument.</returns>
  public StringBuilder AppendFormat(IFormatProvider provider, string format, params object[] args);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of a corresponding argument in a parameter span using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="args">A span of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to the length of the `args` span.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendFormat(IFormatProvider provider, string format, ReadOnlySpan<object> args);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of any of the arguments using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="args">An array of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` or `args` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendFormat(IFormatProvider provider, CompositeFormat format, params object[] args);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of any of the arguments using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="args">A span of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendFormat(IFormatProvider provider, CompositeFormat format, ReadOnlySpan<object> args);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of a single argument.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">An object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to 1.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance with `format` appended. Each format item in `format` is replaced by the string representation of `arg0`.</returns>
  public StringBuilder AppendFormat(string format, object arg0);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of either of two arguments.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to 2.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance with `format` appended. Each format item in `format` is replaced by the string representation of the corresponding object argument.</returns>
  public StringBuilder AppendFormat(string format, object arg0, object arg1);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of either of three arguments.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <param name="arg2">The third object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to 3.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance with `format` appended. Each format item in `format` is replaced by the string representation of the corresponding object argument.</returns>
  public StringBuilder AppendFormat(string format, object arg0, object arg1, object arg2);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of a corresponding argument in a parameter array.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="args">An array of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` or `args` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to the length of the `args` array.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance with `format` appended. Each format item in `format` is replaced by the string representation of the corresponding object argument.</returns>
  public StringBuilder AppendFormat(string format, params object[] args);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of a corresponding argument in a parameter span.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="args">A span of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the expanded string would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than 0 (zero), or greater than or equal to the length of the `args` span.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendFormat(string format, ReadOnlySpan<object> args);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of any of the arguments using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendFormat<TArg0>(IFormatProvider provider, CompositeFormat format, TArg0 arg0);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of any of the arguments using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendFormat<TArg0,TArg1>(IFormatProvider provider, CompositeFormat format, TArg0 arg0, TArg1 arg1);

  /// <summary>Appends the string returned by processing a composite format string, which contains zero or more format items, to this instance. Each format item is replaced by the string representation of any of the arguments using a specified format provider.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <param name="arg2">The third object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendFormat<TArg0,TArg1,TArg2>(IFormatProvider provider, CompositeFormat format, TArg0 arg0, TArg1 arg1, TArg2 arg2);

  /// <summary>Concatenates the string representations of the elements in the provided array of objects, using the specified char separator between each member, then appends the result to the current instance of the string builder.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the joined strings only if `values` has more than one element.</param>
  /// <param name="values">An array that contains the strings to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin(char separator, params object[] values);

  /// <summary>Concatenates the strings of the provided array, using the specified char separator between each string, then appends the result to the current instance of the string builder.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the joined strings only if `values` has more than one element.</param>
  /// <param name="values">An array that contains the strings to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin(char separator, params string[] values);

  /// <summary>Concatenates the string representations of the elements in the provided span of objects, using the specified char separator between each member, then appends the result to the current instance of the string builder.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the joined strings only if `values` has more than one element.</param>
  /// <param name="values">A span that contains the strings to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin(char separator, ReadOnlySpan<object> values);

  /// <summary>Concatenates the strings of the provided span, using the specified char separator between each string, then appends the result to the current instance of the string builder.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the joined strings only if `values` has more than one element.</param>
  /// <param name="values">A span that contains the strings to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin(char separator, ReadOnlySpan<string> values);

  /// <summary>Concatenates the string representations of the elements in the provided array of objects, using the specified separator between each member, then appends the result to the current instance of the string builder.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the joined strings only if `values` has more than one element.</param>
  /// <param name="values">An array that contains the strings to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin(string separator, params object[] values);

  /// <summary>Concatenates the strings of the provided array, using the specified separator between each string, then appends the result to the current instance of the string builder.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the joined strings only if `values` has more than one element.</param>
  /// <param name="values">An array that contains the strings to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin(string separator, params string[] values);

  /// <summary>Concatenates the string representations of the elements in the provided span of objects, using the specified separator between each member, then appends the result to the current instance of the string builder.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the joined strings only if `values` has more than one element.</param>
  /// <param name="values">A span that contains the strings to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin(string separator, ReadOnlySpan<object> values);

  /// <summary>Concatenates the strings of the provided span, using the specified separator between each string, then appends the result to the current instance of the string builder.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the joined strings only if `values` has more than one element.</param>
  /// <param name="values">A span that contains the strings to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin(string separator, ReadOnlySpan<string> values);

  /// <summary>Concatenates and appends the members of a collection, using the specified char separator between each member.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the concatenated and appended strings only if `values` has more than one element.</param>
  /// <param name="values">A collection that contains the objects to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin<T>(char separator, IEnumerable<T> values);

  /// <summary>Concatenates and appends the members of a collection, using the specified separator between each member.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the concatenated and appended strings only if `values` has more than one element.</param>
  /// <param name="values">A collection that contains the objects to concatenate and append to the current instance of the string builder.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendJoin<T>(string separator, IEnumerable<T> values);

  /// <summary>Appends the default line terminator to the end of the current `System.Text.StringBuilder` object.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendLine();

  /// <summary>Appends the specified interpolated string using the specified format, followed by the default line terminator, to the end of the current StringBuilder object.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="handler">The interpolated string to append.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendLine(IFormatProvider provider, ref AppendInterpolatedStringHandler handler);

  /// <summary>Appends a copy of the specified string followed by the default line terminator to the end of the current `System.Text.StringBuilder` object.</summary>
  /// <param name="value">The string to append.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendLine(string value);

  /// <summary>Appends the specified interpolated string followed by the default line terminator to the end of the current StringBuilder object.</summary>
  /// <param name="handler">The interpolated string to append.</param>
  /// <returns>A reference to this instance after the append operation has completed.</returns>
  public StringBuilder AppendLine(ref AppendInterpolatedStringHandler handler);

  /// <summary>Removes all characters from the current `System.Text.StringBuilder` instance.</summary>
  /// <returns>An object whose `System.Text.StringBuilder.Length` is 0 (zero).</returns>
  public StringBuilder Clear();

  /// <summary>Call `StringBuilder.MoveChunks(source)` to obtain a `StringBuilder` value.</summary>
  public static StringBuilder MoveChunks(StringBuilder source);

  /// <summary>Copies the characters from a specified segment of this instance to a specified segment of a destination `System.Char` array.</summary>
  /// <param name="sourceIndex">The starting position in this instance where characters will be copied from. The index is zero-based.</param>
  /// <param name="destination">The array where characters will be copied.</param>
  /// <param name="destinationIndex">The starting position in `destination` where characters will be copied. The index is zero-based.</param>
  /// <param name="count">The number of characters to be copied.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sourceIndex`, `destinationIndex`, or `count`, is less than zero. -or- `sourceIndex` is greater than the length of this instance.</exception>
  /// <exception cref="T:System.ArgumentException">`sourceIndex` + `count` is greater than the length of this instance. -or- `destinationIndex` + `count` is greater than the length of `destination`.</exception>
  public void CopyTo(int sourceIndex, char[] destination, int destinationIndex, int count);

  /// <summary>Copies the characters from a specified segment of this instance to a destination `System.Char` span.</summary>
  /// <param name="sourceIndex">The starting position in this instance where characters will be copied from. The index is zero-based.</param>
  /// <param name="destination">The writable span where characters will be copied.</param>
  /// <param name="count">The number of characters to be copied.</param>
  public void CopyTo(int sourceIndex, Span<char> destination, int count);

  /// <summary>Ensures that the capacity of this instance of `System.Text.StringBuilder` is at least the specified value.</summary>
  /// <param name="capacity">The minimum capacity to ensure.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero. -or- Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>The new capacity of this instance.</returns>
  public int EnsureCapacity(int capacity);

  /// <summary>Returns a value indicating whether the characters in this instance are equal to the characters in a specified read-only character span.</summary>
  /// <param name="span">The character span to compare with the current instance.</param>
  /// <returns>`true` if the characters in this instance and `span` are the same; otherwise, `false`.</returns>
  public bool Equals(ReadOnlySpan<char> span);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="sb">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if this instance and `sb` have equal string, `System.Text.StringBuilder.Capacity`, and `System.Text.StringBuilder.MaxCapacity` values; otherwise, `false`.</returns>
  public bool Equals(StringBuilder sb);

  /// <summary>Returns an object that can be used to iterate through the chunks of characters represented in a `ReadOnlyMemory&lt;Char&gt;` created from this `System.Text.StringBuilder` instance.</summary>
  /// <returns>An enumerator for the chunks in the `ReadOnlyMemory&lt;Char&gt;`.</returns>
  public ChunkEnumerator GetChunks();

  /// <summary>Call `EnumerateRunes()` to obtain a `StringBuilderRuneEnumerator` value.</summary>
  public StringBuilderRuneEnumerator EnumerateRunes();

  /// <summary>Call `GetRuneAt(index)` to obtain a `Rune` value.</summary>
  public Rune GetRuneAt(int index);

  /// <summary>Inserts the string representation of a Boolean value into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, bool value);

  /// <summary>Inserts the string representation of a specified 8-bit unsigned integer into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, byte value);

  /// <summary>Inserts the string representation of a specified Unicode character into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance. -or- Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, char value);

  /// <summary>Call `Insert(index, value)` to obtain a `StringBuilder` value.</summary>
  public StringBuilder Insert(int index, Rune value);

  /// <summary>Inserts the string representation of a specified array of Unicode characters into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The character array to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance. -or- Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, char[] value);

  /// <summary>Inserts the string representation of a specified subarray of Unicode characters into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">A character array.</param>
  /// <param name="startIndex">The starting index within `value`.</param>
  /// <param name="charCount">The number of characters to insert.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`, and `startIndex` and `charCount` are not zero.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index`, `startIndex`, or `charCount` is less than zero. -or- `index` is greater than the length of this instance. -or- `startIndex` plus `charCount` is not a position within `value`. -or- Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, char[] value, int startIndex, int charCount);

  /// <summary>Inserts the string representation of a decimal number into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, decimal value);

  /// <summary>Inserts the string representation of a double-precision floating-point number into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, double value);

  /// <summary>Inserts the string representation of a specified 16-bit signed integer into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, short value);

  /// <summary>Inserts the string representation of a specified 32-bit signed integer into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, int value);

  /// <summary>Inserts the string representation of a 64-bit signed integer into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, long value);

  /// <summary>Inserts the string representation of an object into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The object to insert, or `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, object value);

  /// <summary>Inserts the sequence of characters into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The character span to insert.</param>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, ReadOnlySpan<char> value);

  /// <summary>Inserts the string representation of a specified 8-bit signed integer into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, sbyte value);

  /// <summary>Inserts the string representation of a single-precision floating point number into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, float value);

  /// <summary>Inserts a string into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The string to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the current length of this instance. -or- The current length of this `System.Text.StringBuilder` object plus the length of `value` exceeds `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, string value);

  /// <summary>Inserts one or more copies of a specified string into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The string to insert.</param>
  /// <param name="count">The number of times to insert `value`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the current length of this instance. -or- `count` is less than zero.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The current length of this `System.Text.StringBuilder` object plus the length of `value` times `count` exceeds `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after insertion has completed.</returns>
  public StringBuilder Insert(int index, string value, int count);

  /// <summary>Inserts the string representation of a 16-bit unsigned integer into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, ushort value);

  /// <summary>Inserts the string representation of a 32-bit unsigned integer into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, uint value);

  /// <summary>Inserts the string representation of a 64-bit unsigned integer into this instance at the specified character position.</summary>
  /// <param name="index">The position in this instance where insertion begins.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the length of this instance.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance after the insert operation has completed.</returns>
  public StringBuilder Insert(int index, ulong value);

  /// <summary>Removes the specified range of characters from this instance.</summary>
  /// <param name="startIndex">The zero-based position in this instance where removal begins.</param>
  /// <param name="length">The number of characters to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">If `startIndex` or `length` is less than zero, or `startIndex` + `length` is greater than the length of this instance.</exception>
  /// <returns>A reference to this instance after the excise operation has completed.</returns>
  public StringBuilder Remove(int startIndex, int length);

  /// <summary>Replaces all occurrences of a specified character in this instance with another specified character.</summary>
  /// <param name="oldChar">The character to replace.</param>
  /// <param name="newChar">The character that replaces `oldChar`.</param>
  /// <returns>A reference to this instance with `oldChar` replaced by `newChar`.</returns>
  public StringBuilder Replace(char oldChar, char newChar);

  /// <summary>Replaces, within a substring of this instance, all occurrences of a specified character with another specified character.</summary>
  /// <param name="oldChar">The character to replace.</param>
  /// <param name="newChar">The character that replaces `oldChar`.</param>
  /// <param name="startIndex">The position in this instance where the substring begins.</param>
  /// <param name="count">The length of the substring.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` + `count` is greater than the length of the value of this instance. -or- `startIndex` or `count` is less than zero.</exception>
  /// <returns>A reference to this instance with `oldChar` replaced by `newChar` in the range from `startIndex` to `startIndex` + `count` -1.</returns>
  public StringBuilder Replace(char oldChar, char newChar, int startIndex, int count);

  /// <summary>Call `Replace(oldRune, newRune)` to obtain a `StringBuilder` value.</summary>
  public StringBuilder Replace(Rune oldRune, Rune newRune);

  /// <summary>Call `Replace(oldRune, newRune, startIndex, count)` to obtain a `StringBuilder` value.</summary>
  public StringBuilder Replace(Rune oldRune, Rune newRune, int startIndex, int count);

  /// <summary>Replaces all instances of one read-only character span with another in this builder.</summary>
  /// <param name="oldValue">The read-only character span to replace.</param>
  /// <param name="newValue">The read-only character span to replace `oldValue` with.</param>
  /// <returns>A reference to this instance with `oldValue` replaced by `newValue`.</returns>
  public StringBuilder Replace(ReadOnlySpan<char> oldValue, ReadOnlySpan<char> newValue);

  /// <summary>Replaces all instances of one read-only character span with another in part of this builder.</summary>
  /// <param name="oldValue">The read-only character span to replace.</param>
  /// <param name="newValue">The read-only character span to replace `oldValue` with.</param>
  /// <param name="startIndex">The index to start in this builder.</param>
  /// <param name="count">The number of characters to read in this builder.</param>
  /// <returns>A reference to this instance with `oldValue` replaced by `newValue`.</returns>
  public StringBuilder Replace(ReadOnlySpan<char> oldValue, ReadOnlySpan<char> newValue, int startIndex, int count);

  /// <summary>Replaces all occurrences of a specified string in this instance with another specified string.</summary>
  /// <param name="oldValue">The string to replace.</param>
  /// <param name="newValue">The string that replaces `oldValue`, or `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`oldValue` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `oldValue` is zero.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance with all instances of `oldValue` replaced by `newValue`.</returns>
  public StringBuilder Replace(string oldValue, string newValue);

  /// <summary>Replaces, within a substring of this instance, all occurrences of a specified string with another specified string.</summary>
  /// <param name="oldValue">The string to replace.</param>
  /// <param name="newValue">The string that replaces `oldValue`, or `null`.</param>
  /// <param name="startIndex">The position in this instance where the substring begins.</param>
  /// <param name="count">The length of the substring.</param>
  /// <exception cref="T:System.ArgumentNullException">`oldValue` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `oldValue` is zero.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `count` is less than zero. -or- `startIndex` plus `count` indicates a character position not within this instance. -or- Enlarging the value of this instance would exceed `System.Text.StringBuilder.MaxCapacity`.</exception>
  /// <returns>A reference to this instance with all instances of `oldValue` replaced by `newValue` in the range from `startIndex` to `startIndex` + `count` - 1.</returns>
  public StringBuilder Replace(string oldValue, string newValue, int startIndex, int count);

  /// <summary>Converts the value of this instance to a `System.String`.</summary>
  /// <returns>A string whose value is the same as this instance.</returns>
  public string ToString();

  /// <summary>Converts the value of a substring of this instance to a `System.String`.</summary>
  /// <param name="startIndex">The starting position of the substring in this instance.</param>
  /// <param name="length">The length of the substring.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `length` is less than zero. -or- The sum of `startIndex` and `length` is greater than the length of the current instance.</exception>
  /// <returns>A string whose value is the same as the specified substring of this instance.</returns>
  public string ToString(int startIndex, int length);

  /// <summary>Call `TryGetRuneAt(index, value)` to obtain a `bool` value.</summary>
  public bool TryGetRuneAt(int index, out Rune value);

  /// <summary>Provides a handler used by the language compiler to append interpolated strings into `System.Text.StringBuilder` instances.</summary>
  public struct AppendInterpolatedStringHandler {

    /// <summary>Creates a handler used to append an interpolated string into a `System.Text.StringBuilder`.</summary>
    /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
    /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
    /// <param name="stringBuilder">The associated StringBuilder to which to append.</param>
    public AppendInterpolatedStringHandler(int literalLength, int formattedCount, StringBuilder stringBuilder);

    /// <summary>Creates a handler used to translate an interpolated string into a `System.String`.</summary>
    /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
    /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
    /// <param name="stringBuilder">The associated StringBuilder to which to append.</param>
    /// <param name="provider">An object that supplies culture-specific formatting information.</param>
    public AppendInterpolatedStringHandler(int literalLength, int formattedCount, StringBuilder stringBuilder, IFormatProvider provider);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">The minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted(object value, int alignment = 0, string format = default);

    /// <summary>Writes the specified character span to the handler.</summary>
    /// <param name="value">The span to write.</param>
    public void AppendFormatted(ReadOnlySpan<char> value);

    /// <summary>Writes the specified string of chars to the handler.</summary>
    /// <param name="value">The span to write.</param>
    /// <param name="alignment">The minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted(ReadOnlySpan<char> value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    public void AppendFormatted(string value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">The minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted(string value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    public void AppendFormatted<T>(T value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">The minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    public void AppendFormatted<T>(T value, int alignment);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">The minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted<T>(T value, int alignment, string format);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted<T>(T value, string format);

    /// <summary>Writes the specified string to the handler.</summary>
    /// <param name="value">The string to write.</param>
    public void AppendLiteral(string value);
  }

  /// <summary>Supports simple iteration over the chunks of a `System.Text.StringBuilder` instance.</summary>
  public struct ChunkEnumerator {

    /// <summary>Gets the chunk and the current position of the collection.</summary>
    /// <returns>The chunk at the current position of the collection.</returns>
    public ReadOnlyMemory<char> Current { get; }

    /// <summary>Provides an `System.Collections.IEnumerable.GetEnumerator` implementation that returns `this` as the `System.Collections.IEnumerator`.</summary>
    /// <returns>An enumerator object that can be used to iterate through the chunks.</returns>
    public ChunkEnumerator GetEnumerator();

    /// <summary>Advances the enumerator to the next chunk in the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
