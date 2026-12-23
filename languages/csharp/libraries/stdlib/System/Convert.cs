using System;

/// <summary>Converts a base data type to another base data type.</summary>
public class Convert {

  /// <summary>A constant that represents a database column that is absent of data; that is, database null.</summary>
  public static object DBNull;

  /// <summary>Returns an object of the specified type and whose value is equivalent to the specified object.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="conversionType">The type of object to return.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported. -or- `value` is `null` and `conversionType` is a value type. -or- `value` does not implement the `System.IConvertible` interface.</exception>
  /// <exception cref="T:System.FormatException">`value` is not in a format recognized by `conversionType`.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is out of the range of `conversionType`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`conversionType` is `null`.</exception>
  /// <returns>An object whose type is `conversionType` and whose value is equivalent to `value`. -or- A null reference (`Nothing` in Visual Basic), if `value` is `null` and `conversionType` is not a value type.</returns>
  public static object ChangeType(object value, Type conversionType);

  /// <summary>Returns an object of the specified type whose value is equivalent to the specified object. A parameter supplies culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="conversionType">The type of object to return.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported. -or- `value` is `null` and `conversionType` is a value type. -or- `value` does not implement the `System.IConvertible` interface.</exception>
  /// <exception cref="T:System.FormatException">`value` is not in a format for `conversionType` recognized by `provider`.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is out of the range of `conversionType`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`conversionType` is `null`.</exception>
  /// <returns>An object whose type is `conversionType` and whose value is equivalent to `value`. -or- `value`, if the `System.Type` of `value` and `conversionType` are equal. -or- A null reference (`Nothing` in Visual Basic), if `value` is `null` and `conversionType` is not a value type.</returns>
  public static object ChangeType(object value, Type conversionType, IFormatProvider provider);

  /// <summary>Returns an object of the specified type whose value is equivalent to the specified object.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="typeCode">The type of object to return.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported. -or- `value` is `null` and `typeCode` specifies a value type. -or- `value` does not implement the `System.IConvertible` interface.</exception>
  /// <exception cref="T:System.FormatException">`value` is not in a format recognized by the `typeCode` type.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is out of the range of the `typeCode` type.</exception>
  /// <exception cref="T:System.ArgumentException">`typeCode` is invalid.</exception>
  /// <returns>An object whose underlying type is `typeCode` and whose value is equivalent to `value`. -or- A null reference (`Nothing` in Visual Basic), if `value` is `null` and `typeCode` is `System.TypeCode.Empty`, `System.TypeCode.String`, or `System.TypeCode.Object`.</returns>
  public static object ChangeType(object value, TypeCode typeCode);

  /// <summary>Returns an object of the specified type whose value is equivalent to the specified object. A parameter supplies culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="typeCode">The type of object to return.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported. -or- `value` is `null` and `typeCode` specifies a value type. -or- `value` does not implement the `System.IConvertible` interface.</exception>
  /// <exception cref="T:System.FormatException">`value` is not in a format for the `typeCode` type recognized by `provider`.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is out of the range of the `typeCode` type.</exception>
  /// <exception cref="T:System.ArgumentException">`typeCode` is invalid.</exception>
  /// <returns>An object whose underlying type is `typeCode` and whose value is equivalent to `value`. -or- A null reference (`Nothing` in Visual Basic), if `value` is `null` and `typeCode` is `System.TypeCode.Empty`, `System.TypeCode.String`, or `System.TypeCode.Object`.</returns>
  public static object ChangeType(object value, TypeCode typeCode, IFormatProvider provider);

  /// <summary>Converts a subset of a Unicode character array, which encodes binary data as base-64 digits, to an equivalent 8-bit unsigned integer array. Parameters specify the subset in the input array and the number of elements to convert.</summary>
  /// <param name="inArray">A Unicode character array.</param>
  /// <param name="offset">A position within `inArray`.</param>
  /// <param name="length">The number of elements in `inArray` to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `length` is less than 0. -or- `offset` plus `length` indicates a position not within `inArray`.</exception>
  /// <exception cref="T:System.FormatException">The length of `inArray`, ignoring white-space characters, is not zero or a multiple of 4. -or- The format of `inArray` is invalid. `inArray` contains a non-base-64 character, more than two padding characters, or a non-white-space character among the padding characters.</exception>
  /// <returns>An array of 8-bit unsigned integers equivalent to `length` elements at position `offset` in `inArray`.</returns>
  public static byte[] FromBase64CharArray(char[] inArray, int offset, int length);

  /// <summary>Converts the specified string, which encodes binary data as base-64 digits, to an equivalent 8-bit unsigned integer array.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The length of `s`, ignoring white-space characters, is not zero or a multiple of 4. -or- The format of `s` is invalid. `s` contains a non-base-64 character, more than two padding characters, or a non-white space-character among the padding characters.</exception>
  /// <returns>An array of 8-bit unsigned integers that is equivalent to `s`.</returns>
  public static byte[] FromBase64String(string s);

  /// <summary>Converts the span, which encodes binary data as hex characters, to an equivalent 8-bit unsigned integer array.</summary>
  /// <param name="utf8Source">The UTF-8 span to convert.</param>
  /// <exception cref="T:System.FormatException">The length of `utf8Source` is not zero or a multiple of two.</exception>
  /// <exception cref="T:System.FormatException">The format of `utf8Source` is invalid -OR- `utf8Source` contains a non-hex character.</exception>
  /// <returns>An array of 8-bit unsigned integers that is equivalent to `utf8Source`.</returns>
  public static byte[] FromHexString(ReadOnlySpan<byte> utf8Source);

  /// <summary>Converts the span, which encodes binary data as hex characters, to an equivalent 8-bit unsigned integer array.</summary>
  /// <param name="chars">The span to convert.</param>
  /// <exception cref="T:System.FormatException">The length of `chars`, is not zero or a multiple of 2.</exception>
  /// <exception cref="T:System.FormatException">The format of `chars` is invalid. `chars` contains a non-hex character.</exception>
  /// <returns>An array of 8-bit unsigned integers that is equivalent to `chars`.</returns>
  public static byte[] FromHexString(ReadOnlySpan<char> chars);

  /// <summary>Converts the span of UTF-8 chars, which encodes binary data as hex characters, to an equivalent 8-bit unsigned integer span.</summary>
  /// <param name="utf8Source">The span to convert.</param>
  /// <param name="destination">The span in which to write the converted 8-bit unsigned integers.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of bytes that were consumed from `utf8Source`.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written to `destination`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus FromHexString(ReadOnlySpan<byte> utf8Source, Span<byte> destination, out int bytesConsumed, out int bytesWritten);

  /// <summary>Converts the span of chars, which encodes binary data as hex characters, to an equivalent 8-bit unsigned integer span.</summary>
  /// <param name="source">The span to convert.</param>
  /// <param name="destination">The span in which to write the converted 8-bit unsigned integers. When this method returns value different than `System.Buffers.OperationStatus.Done`, either the span remains unmodified or contains an incomplete conversion of `source`, up to the last valid character.</param>
  /// <param name="charsConsumed">When this method returns, contains the number of characters that were consumed from `source`.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written to `destination`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus FromHexString(ReadOnlySpan<char> source, Span<byte> destination, out int charsConsumed, out int bytesWritten);

  /// <summary>Converts the specified string, which encodes binary data as hex characters, to an equivalent 8-bit unsigned integer array.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The length of `s`, is not zero or a multiple of 2.</exception>
  /// <exception cref="T:System.FormatException">The format of `s` is invalid. `s` contains a non-hex character.</exception>
  /// <returns>An array of 8-bit unsigned integers that is equivalent to `s`.</returns>
  public static byte[] FromHexString(string s);

  /// <summary>Converts the string, which encodes binary data as hex characters, to an equivalent 8-bit unsigned integer span.</summary>
  /// <param name="source">The string to convert.</param>
  /// <param name="destination">The span in which to write the converted 8-bit unsigned integers. When this method returns value different than `System.Buffers.OperationStatus.Done`, either the span remains unmodified or contains an incomplete conversion of `source`, up to the last valid character.</param>
  /// <param name="charsConsumed">When this method returns, contains the number of characters that were consumed from `source`.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written to `destination`.</param>
  /// <exception cref="T:System.ArgumentNullException">Passed string `source` is `null`.</exception>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus FromHexString(string source, Span<byte> destination, out int charsConsumed, out int bytesWritten);

  /// <summary>Returns the `System.TypeCode` for the specified object.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <returns>The `System.TypeCode` for `value`, or `System.TypeCode.Empty` if `value` is `null`.</returns>
  public static TypeCode GetTypeCode(object value);

  /// <summary>Returns an indication whether the specified object is of type `System.DBNull`.</summary>
  /// <param name="value">An object.</param>
  /// <returns>`true` if `value` is of type `System.DBNull`; otherwise, `false`.</returns>
  public static bool IsDBNull(object value);

  /// <summary>Converts a subset of an 8-bit unsigned integer array to an equivalent subset of a Unicode character array encoded with base-64 digits. Parameters specify the subsets as offsets in the input and output arrays, and the number of elements in the input array to convert.</summary>
  /// <param name="inArray">An input array of 8-bit unsigned integers.</param>
  /// <param name="offsetIn">A position within `inArray`.</param>
  /// <param name="length">The number of elements of `inArray` to convert.</param>
  /// <param name="outArray">An output array of Unicode characters.</param>
  /// <param name="offsetOut">A position within `outArray`.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` or `outArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offsetIn`, `offsetOut`, or `length` is negative. -or- `offsetIn` plus `length` is greater than the length of `inArray`. -or- `offsetOut` plus the number of elements to return is greater than the length of `outArray`.</exception>
  /// <returns>A 32-bit signed integer containing the number of bytes in `outArray`.</returns>
  public static int ToBase64CharArray(byte[] inArray, int offsetIn, int length, char[] outArray, int offsetOut);

  /// <summary>Converts a subset of an 8-bit unsigned integer array to an equivalent subset of a Unicode character array encoded with base-64 digits. Parameters specify the subsets as offsets in the input and output arrays, the number of elements in the input array to convert, and whether line breaks are inserted in the output array.</summary>
  /// <param name="inArray">An input array of 8-bit unsigned integers.</param>
  /// <param name="offsetIn">A position within `inArray`.</param>
  /// <param name="length">The number of elements of `inArray` to convert.</param>
  /// <param name="outArray">An output array of Unicode characters.</param>
  /// <param name="offsetOut">A position within `outArray`.</param>
  /// <param name="options">`System.Base64FormattingOptions.InsertLineBreaks` to insert a line break every 76 characters, or `System.Base64FormattingOptions.None` to not insert line breaks.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` or `outArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offsetIn`, `offsetOut`, or `length` is negative. -or- `offsetIn` plus `length` is greater than the length of `inArray`. -or- `offsetOut` plus the number of elements to return is greater than the length of `outArray`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` is not a valid `System.Base64FormattingOptions` value.</exception>
  /// <returns>A 32-bit signed integer containing the number of bytes in `outArray`.</returns>
  public static int ToBase64CharArray(byte[] inArray, int offsetIn, int length, char[] outArray, int offsetOut, Base64FormattingOptions options);

  /// <summary>Converts an array of 8-bit unsigned integers to its equivalent string representation that is encoded with base-64 digits.</summary>
  /// <param name="inArray">An array of 8-bit unsigned integers.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` is `null`.</exception>
  /// <returns>The string representation, in base 64, of the contents of `inArray`.</returns>
  public static string ToBase64String(byte[] inArray);

  /// <summary>Converts an array of 8-bit unsigned integers to its equivalent string representation that is encoded with base-64 digits. You can specify whether to insert line breaks in the return value.</summary>
  /// <param name="inArray">An array of 8-bit unsigned integers.</param>
  /// <param name="options">`System.Base64FormattingOptions.InsertLineBreaks` to insert a line break every 76 characters, or `System.Base64FormattingOptions.None` to not insert line breaks.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` is not a valid `System.Base64FormattingOptions` value.</exception>
  /// <returns>The string representation in base 64 of the elements in `inArray`.</returns>
  public static string ToBase64String(byte[] inArray, Base64FormattingOptions options);

  /// <summary>Converts a subset of an array of 8-bit unsigned integers to its equivalent string representation that is encoded with base-64 digits. Parameters specify the subset as an offset in the input array, and the number of elements in the array to convert.</summary>
  /// <param name="inArray">An array of 8-bit unsigned integers.</param>
  /// <param name="offset">An offset in `inArray`.</param>
  /// <param name="length">The number of elements of `inArray` to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `length` is negative. -or- `offset` plus `length` is greater than the length of `inArray`.</exception>
  /// <returns>The string representation in base 64 of `length` elements of `inArray`, starting at position `offset`.</returns>
  public static string ToBase64String(byte[] inArray, int offset, int length);

  /// <summary>Converts a subset of an array of 8-bit unsigned integers to its equivalent string representation that is encoded with base-64 digits. Parameters specify the subset as an offset in the input array, the number of elements in the array to convert, and whether to insert line breaks in the return value.</summary>
  /// <param name="inArray">An array of 8-bit unsigned integers.</param>
  /// <param name="offset">An offset in `inArray`.</param>
  /// <param name="length">The number of elements of `inArray` to convert.</param>
  /// <param name="options">`System.Base64FormattingOptions.InsertLineBreaks` to insert a line break every 76 characters, or `System.Base64FormattingOptions.None` to not insert line breaks.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `length` is negative. -or- `offset` plus `length` is greater than the length of `inArray`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` is not a valid `System.Base64FormattingOptions` value.</exception>
  /// <returns>The string representation in base 64 of `length` elements of `inArray`, starting at position `offset`.</returns>
  public static string ToBase64String(byte[] inArray, int offset, int length, Base64FormattingOptions options);

  /// <summary>Converts the 8-bit unsigned integers inside the specified read-only span into their equivalent string representation that is encoded with base-64 digits. You can optionally specify whether to insert line breaks in the return value.</summary>
  /// <param name="bytes">A read-only span of 8-bit unsigned integers.</param>
  /// <param name="options">One of the enumeration values that specify whether to insert line breaks in the return value. The default value is `System.Base64FormattingOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` is not a valid `System.Base64FormattingOptions` value.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The output length was larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The string representation in base 64 of the elements in `bytes`. If the length of `bytes` is 0, an empty string is returned.</returns>
  public static string ToBase64String(ReadOnlySpan<byte> bytes, Base64FormattingOptions options = 0);

  /// <summary>Returns the specified Boolean value; no actual conversion is performed.</summary>
  /// <param name="value">The Boolean value to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static bool ToBoolean(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to an equivalent Boolean value.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(byte value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static bool ToBoolean(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static bool ToBoolean(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent Boolean value.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent Boolean value.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to an equivalent Boolean value.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent Boolean value.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent Boolean value.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(long value);

  /// <summary>Converts the value of a specified object to an equivalent Boolean value.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is a string that does not equal `System.Boolean.TrueString` or `System.Boolean.FalseString`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion of `value` to a `System.Boolean` is not supported.</exception>
  /// <returns>`true` or `false`, which reflects the value returned by invoking the `System.IConvertible.ToBoolean(System.IFormatProvider)` method for the underlying type of `value`. If `value` is `null`, the method returns `false`.</returns>
  public static bool ToBoolean(object value);

  /// <summary>Converts the value of the specified object to an equivalent Boolean value, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is a string that does not equal `System.Boolean.TrueString` or `System.Boolean.FalseString`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion of `value` to a `System.Boolean` is not supported.</exception>
  /// <returns>`true` or `false`, which reflects the value returned by invoking the `System.IConvertible.ToBoolean(System.IFormatProvider)` method for the underlying type of `value`. If `value` is `null`, the method returns `false`.</returns>
  public static bool ToBoolean(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to an equivalent Boolean value.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent Boolean value.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(float value);

  /// <summary>Converts the specified string representation of a logical value to its Boolean equivalent.</summary>
  /// <param name="value">A string that contains the value of either `System.Boolean.TrueString` or `System.Boolean.FalseString`.</param>
  /// <exception cref="T:System.FormatException">`value` is not equal to `System.Boolean.TrueString` or `System.Boolean.FalseString`.</exception>
  /// <returns>`true` if `value` equals `System.Boolean.TrueString`, or `false` if `value` equals `System.Boolean.FalseString` or `null`.</returns>
  public static bool ToBoolean(string value);

  /// <summary>Converts the specified string representation of a logical value to its Boolean equivalent, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the value of either `System.Boolean.TrueString` or `System.Boolean.FalseString`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information. This parameter is ignored.</param>
  /// <exception cref="T:System.FormatException">`value` is not equal to `System.Boolean.TrueString` or `System.Boolean.FalseString`.</exception>
  /// <returns>`true` if `value` equals `System.Boolean.TrueString`, or `false` if `value` equals `System.Boolean.FalseString` or `null`.</returns>
  public static bool ToBoolean(string value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to an equivalent Boolean value.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent Boolean value.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent Boolean value.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <returns>`true` if `value` is not zero; otherwise, `false`.</returns>
  public static bool ToBoolean(ulong value);

  /// <summary>Converts the specified Boolean value to the equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static byte ToByte(bool value);

  /// <summary>Returns the specified 8-bit unsigned integer; no actual conversion is performed.</summary>
  /// <param name="value">The 8-bit unsigned integer to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static byte ToByte(byte value);

  /// <summary>Converts the value of the specified Unicode character to the equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`.</returns>
  public static byte ToByte(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static byte ToByte(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Byte.MaxValue` or less than `System.Byte.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 8-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static byte ToByte(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Byte.MaxValue` or less than `System.Byte.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 8-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static byte ToByte(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`.</returns>
  public static byte ToByte(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`.</returns>
  public static byte ToByte(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`.</returns>
  public static byte ToByte(long value);

  /// <summary>Converts the value of the specified object to an 8-bit unsigned integer.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in the property format for a `System.Byte` value.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement `System.IConvertible`. -or- Conversion from `value` to the `System.Byte` type is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static byte ToByte(object value);

  /// <summary>Converts the value of the specified object to an 8-bit unsigned integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in the property format for a `System.Byte` value.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement `System.IConvertible`. -or- Conversion from `value` to the `System.Byte` type is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static byte ToByte(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The 8-bit signed integer to be converted.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Byte.MinValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`.</returns>
  public static byte ToByte(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">A single-precision floating-point number.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Byte.MaxValue` or less than `System.Byte.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 8-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static byte ToByte(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static byte ToByte(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent 8-bit unsigned integer, using specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static byte ToByte(string value, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified base to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="fromBase">The base of the number in `value`, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`fromBase` is not 2, 8, 10, or 16. -or- `value`, which represents a non-base 10 unsigned number, is prefixed with a negative sign.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.FormatException">`value` contains a character that is not a valid digit in the base specified by `fromBase`. The exception message indicates that there are no digits to convert if the first character in `value` is invalid; otherwise, the message indicates that `value` contains invalid trailing characters.</exception>
  /// <exception cref="T:System.OverflowException">`value`, which represents a base 10 unsigned number, is prefixed with a negative sign. -or- `value` represents a number that is less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static byte ToByte(string value, int fromBase);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`.</returns>
  public static byte ToByte(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`.</returns>
  public static byte ToByte(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer that is equivalent to `value`.</returns>
  public static byte ToByte(ulong value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static char ToChar(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to its equivalent Unicode character.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>A Unicode character that is equivalent to `value`.</returns>
  public static char ToChar(byte value);

  /// <summary>Returns the specified Unicode character value; no actual conversion is performed.</summary>
  /// <param name="value">The Unicode character to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static char ToChar(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static char ToChar(DateTime value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static char ToChar(decimal value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static char ToChar(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to its equivalent Unicode character.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Char.MinValue`.</exception>
  /// <returns>A Unicode character that is equivalent to `value`.</returns>
  public static char ToChar(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to its equivalent Unicode character.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Char.MinValue` or greater than `System.Char.MaxValue`.</exception>
  /// <returns>A Unicode character that is equivalent to `value`.</returns>
  public static char ToChar(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to its equivalent Unicode character.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Char.MinValue` or greater than `System.Char.MaxValue`.</exception>
  /// <returns>A Unicode character that is equivalent to `value`.</returns>
  public static char ToChar(long value);

  /// <summary>Converts the value of the specified object to a Unicode character.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is a null string.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion of `value` to a `System.Char` is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Char.MinValue` or greater than `System.Char.MaxValue`.</exception>
  /// <returns>A Unicode character that is equivalent to value, or `System.Char.MinValue` if `value` is `null`.</returns>
  public static char ToChar(object value);

  /// <summary>Converts the value of the specified object to its equivalent Unicode character, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is a null string.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion of `value` to a `System.Char` is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Char.MinValue` or greater than `System.Char.MaxValue`.</exception>
  /// <returns>A Unicode character that is equivalent to `value`, or `System.Char.MinValue` if `value` is `null`.</returns>
  public static char ToChar(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to its equivalent Unicode character.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Char.MinValue`.</exception>
  /// <returns>A Unicode character that is equivalent to `value`.</returns>
  public static char ToChar(sbyte value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static char ToChar(float value);

  /// <summary>Converts the first character of a specified string to a Unicode character.</summary>
  /// <param name="value">A string of length 1.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The length of `value` is not 1.</exception>
  /// <returns>A Unicode character that is equivalent to the first and only character in `value`.</returns>
  public static char ToChar(string value);

  /// <summary>Converts the first character of a specified string to a Unicode character, using specified culture-specific formatting information.</summary>
  /// <param name="value">A string of length 1 or `null`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information. This parameter is ignored.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The length of `value` is not 1.</exception>
  /// <returns>A Unicode character that is equivalent to the first and only character in `value`.</returns>
  public static char ToChar(string value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to its equivalent Unicode character.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>A Unicode character that is equivalent to `value`.</returns>
  public static char ToChar(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to its equivalent Unicode character.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Char.MaxValue`.</exception>
  /// <returns>A Unicode character that is equivalent to `value`.</returns>
  public static char ToChar(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to its equivalent Unicode character.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Char.MaxValue`.</exception>
  /// <returns>A Unicode character that is equivalent to `value`.</returns>
  public static char ToChar(ulong value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(bool value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(byte value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(char value);

  /// <summary>Returns the specified `System.DateTime` object; no actual conversion is performed.</summary>
  /// <param name="value">A date and time value.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static DateTime ToDateTime(DateTime value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The number to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(decimal value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The double-precision floating-point value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(double value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(short value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(int value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(long value);

  /// <summary>Converts the value of the specified object to a `System.DateTime` object.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not a valid date and time value.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <returns>The date and time equivalent of the value of `value`, or a date and time equivalent of `System.DateTime.MinValue` if `value` is `null`.</returns>
  public static DateTime ToDateTime(object value);

  /// <summary>Converts the value of the specified object to a `System.DateTime` object, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not a valid date and time value.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <returns>The date and time equivalent of the value of `value`, or the date and time equivalent of `System.DateTime.MinValue` if `value` is `null`.</returns>
  public static DateTime ToDateTime(object value, IFormatProvider provider);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(sbyte value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The single-precision floating-point value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(float value);

  /// <summary>Converts the specified string representation of a date and time to an equivalent date and time value.</summary>
  /// <param name="value">The string representation of a date and time.</param>
  /// <exception cref="T:System.FormatException">`value` is not a properly formatted date and time string.</exception>
  /// <returns>The date and time equivalent of the value of `value`, or the date and time equivalent of `System.DateTime.MinValue` if `value` is `null`.</returns>
  public static DateTime ToDateTime(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent date and time, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains a date and time to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not a properly formatted date and time string.</exception>
  /// <returns>The date and time equivalent of the value of `value`, or the date and time equivalent of `System.DateTime.MinValue` if `value` is `null`.</returns>
  public static DateTime ToDateTime(string value, IFormatProvider provider);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(ushort value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(uint value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static DateTime ToDateTime(ulong value);

  /// <summary>Converts the specified Boolean value to the equivalent decimal number.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static decimal ToDecimal(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent decimal number.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>The decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(byte value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static decimal ToDecimal(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static decimal ToDecimal(DateTime value);

  /// <summary>Returns the specified decimal number; no actual conversion is performed.</summary>
  /// <param name="value">A decimal number.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static decimal ToDecimal(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent decimal number.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Decimal.MaxValue` or less than `System.Decimal.MinValue`.</exception>
  /// <returns>A decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to an equivalent decimal number.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <returns>A decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent decimal number.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <returns>A decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent decimal number.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <returns>A decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(long value);

  /// <summary>Converts the value of the specified object to an equivalent decimal number.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format for a `System.Decimal` type.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>A decimal number that is equivalent to `value`, or 0 (zero) if `value` is `null`.</returns>
  public static decimal ToDecimal(object value);

  /// <summary>Converts the value of the specified object to an equivalent decimal number, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format for a `System.Decimal` type.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>A decimal number that is equivalent to `value`, or 0 (zero) if `value` is `null`.</returns>
  public static decimal ToDecimal(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to the equivalent decimal number.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <returns>A decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to the equivalent decimal number.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Decimal.MaxValue` or less than `System.Decimal.MinValue`.</exception>
  /// <returns>A decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent decimal number.</summary>
  /// <param name="value">A string that contains a number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` is not a number in a valid format.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>A decimal number that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static decimal ToDecimal(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent decimal number, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains a number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not a number in a valid format.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>A decimal number that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static decimal ToDecimal(string value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to an equivalent decimal number.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>The decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent decimal number.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <returns>A decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent decimal number.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <returns>A decimal number that is equivalent to `value`.</returns>
  public static decimal ToDecimal(ulong value);

  /// <summary>Converts the specified Boolean value to the equivalent double-precision floating-point number.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static double ToDouble(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent double-precision floating-point number.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>The double-precision floating-point number that is equivalent to `value`.</returns>
  public static double ToDouble(byte value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static double ToDouble(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static double ToDouble(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent double-precision floating-point number.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <returns>A double-precision floating-point number that is equivalent to `value`.</returns>
  public static double ToDouble(decimal value);

  /// <summary>Returns the specified double-precision floating-point number; no actual conversion is performed.</summary>
  /// <param name="value">The double-precision floating-point number to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static double ToDouble(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to an equivalent double-precision floating-point number.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <returns>A double-precision floating-point number equivalent to `value`.</returns>
  public static double ToDouble(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent double-precision floating-point number.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <returns>A double-precision floating-point number that is equivalent to `value`.</returns>
  public static double ToDouble(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent double-precision floating-point number.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <returns>A double-precision floating-point number that is equivalent to `value`.</returns>
  public static double ToDouble(long value);

  /// <summary>Converts the value of the specified object to a double-precision floating-point number.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format for a `System.Double` type.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <returns>A double-precision floating-point number that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static double ToDouble(object value);

  /// <summary>Converts the value of the specified object to an double-precision floating-point number, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format for a `System.Double` type.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <returns>A double-precision floating-point number that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static double ToDouble(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to the equivalent double-precision floating-point number.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <returns>The 8-bit signed integer that is equivalent to `value`.</returns>
  public static double ToDouble(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent double-precision floating-point number.</summary>
  /// <param name="value">The single-precision floating-point number.</param>
  /// <returns>A double-precision floating-point number that is equivalent to `value`.</returns>
  public static double ToDouble(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent double-precision floating-point number.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` is not a number in a valid format.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <returns>A double-precision floating-point number that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static double ToDouble(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent double-precision floating-point number, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not a number in a valid format.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <returns>A double-precision floating-point number that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static double ToDouble(string value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to the equivalent double-precision floating-point number.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>A double-precision floating-point number that is equivalent to `value`.</returns>
  public static double ToDouble(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent double-precision floating-point number.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <returns>A double-precision floating-point number that is equivalent to `value`.</returns>
  public static double ToDouble(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent double-precision floating-point number.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <returns>A double-precision floating-point number that is equivalent to `value`.</returns>
  public static double ToDouble(ulong value);

  /// <summary>Converts an array of 8-bit unsigned integers to its equivalent string representation that is encoded with uppercase hex characters.</summary>
  /// <param name="inArray">An array of 8-bit unsigned integers.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inArray` is too large to be encoded.</exception>
  /// <returns>The string representation in hex of the elements in `inArray`.</returns>
  public static string ToHexString(byte[] inArray);

  /// <summary>Converts a subset of an array of 8-bit unsigned integers to its equivalent string representation that is encoded with uppercase hex characters. Parameters specify the subset as an offset in the input array and the number of elements in the array to convert.</summary>
  /// <param name="inArray">An array of 8-bit unsigned integers.</param>
  /// <param name="offset">An offset in `inArray`.</param>
  /// <param name="length">The number of elements of `inArray` to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `length` is negative.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` plus `length` is greater than the length of `inArray`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inArray` is too large to be encoded.</exception>
  /// <returns>The string representation in hex of `length` elements of `inArray`, starting at position `offset`.</returns>
  public static string ToHexString(byte[] inArray, int offset, int length);

  /// <summary>Converts a span of 8-bit unsigned integers to its equivalent string representation that is encoded with uppercase hex characters.</summary>
  /// <param name="bytes">A span of 8-bit unsigned integers.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bytes` is too large to be encoded.</exception>
  /// <returns>The string representation in hex of the elements in `bytes`.</returns>
  public static string ToHexString(ReadOnlySpan<byte> bytes);

  /// <summary>Converts an array of 8-bit unsigned integers to its equivalent string representation that is encoded with lowercase hex characters.</summary>
  /// <param name="inArray">An array of 8-bit unsigned integers.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inArray` is too large to be encoded.</exception>
  /// <returns>The string representation in hex of the elements in `inArray`.</returns>
  public static string ToHexStringLower(byte[] inArray);

  /// <summary>Converts a subset of an array of 8-bit unsigned integers to its equivalent string representation that is encoded with lowercase hex characters. Parameters specify the subset as an offset in the input array and the number of elements in the array to convert.</summary>
  /// <param name="inArray">An array of 8-bit unsigned integers.</param>
  /// <param name="offset">An offset in `inArray`.</param>
  /// <param name="length">The number of elements of `inArray` to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`inArray` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `length` is negative. -or- `offset` + `length` is greater than the length of `inArray`. -or- `inArray` is too large to be encoded.</exception>
  /// <returns>The string representation in hex of `length` elements of `inArray`, starting at position `offset`.</returns>
  public static string ToHexStringLower(byte[] inArray, int offset, int length);

  /// <summary>Converts a span of 8-bit unsigned integers to its equivalent string representation that is encoded with lowercase hex characters.</summary>
  /// <param name="bytes">A span of 8-bit unsigned integers.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bytes` is too large to be encoded.</exception>
  /// <returns>The string representation in hex of the elements in `bytes`.</returns>
  public static string ToHexStringLower(ReadOnlySpan<byte> bytes);

  /// <summary>Converts the specified Boolean value to the equivalent 16-bit signed integer.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static short ToInt16(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent 16-bit signed integer.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>A 16-bit signed integer that is equivalent to `value`.</returns>
  public static short ToInt16(byte value);

  /// <summary>Converts the value of the specified Unicode character to the equivalent 16-bit signed integer.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to `value`.</returns>
  public static short ToInt16(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static short ToInt16(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent 16-bit signed integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int16.MaxValue` or less than `System.Int16.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 16-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static short ToInt16(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent 16-bit signed integer.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int16.MaxValue` or less than `System.Int16.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 16-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static short ToInt16(double value);

  /// <summary>Returns the specified 16-bit signed integer; no actual conversion is performed.</summary>
  /// <param name="value">The 16-bit signed integer to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static short ToInt16(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent 16-bit signed integer.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int16.MaxValue` or less than `System.Int16.MinValue`.</exception>
  /// <returns>The 16-bit signed integer equivalent of `value`.</returns>
  public static short ToInt16(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent 16-bit signed integer.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int16.MaxValue` or less than `System.Int16.MinValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to `value`.</returns>
  public static short ToInt16(long value);

  /// <summary>Converts the value of the specified object to a 16-bit signed integer.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format for an `System.Int16` type.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int16.MinValue` or greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static short ToInt16(object value);

  /// <summary>Converts the value of the specified object to a 16-bit signed integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format for an `System.Int16` type.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement `System.IConvertible`.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int16.MinValue` or greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static short ToInt16(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to the equivalent 16-bit signed integer.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <returns>A 8-bit signed integer that is equivalent to `value`.</returns>
  public static short ToInt16(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent 16-bit signed integer.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int16.MaxValue` or less than `System.Int16.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 16-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static short ToInt16(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent 16-bit signed integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int16.MinValue` or greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static short ToInt16(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent 16-bit signed integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int16.MinValue` or greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static short ToInt16(string value, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified base to an equivalent 16-bit signed integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="fromBase">The base of the number in `value`, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`fromBase` is not 2, 8, 10, or 16. -or- `value`, which represents a non-base 10 signed number, is prefixed with a negative sign.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.FormatException">`value` contains a character that is not a valid digit in the base specified by `fromBase`. The exception message indicates that there are no digits to convert if the first character in `value` is invalid; otherwise, the message indicates that `value` contains invalid trailing characters.</exception>
  /// <exception cref="T:System.OverflowException">`value`, which represents a non-base 10 signed number, is prefixed with a negative sign. -or- `value` represents a number that is less than `System.Int16.MinValue` or greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static short ToInt16(string value, int fromBase);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to the equivalent 16-bit signed integer.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to `value`.</returns>
  public static short ToInt16(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent 16-bit signed integer.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to `value`.</returns>
  public static short ToInt16(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent 16-bit signed integer.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer that is equivalent to `value`.</returns>
  public static short ToInt16(ulong value);

  /// <summary>Converts the specified Boolean value to the equivalent 32-bit signed integer.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static int ToInt32(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent 32-bit signed integer.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>A 32-bit signed integer that is equivalent to `value`.</returns>
  public static int ToInt32(byte value);

  /// <summary>Converts the value of the specified Unicode character to the equivalent 32-bit signed integer.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <returns>A 32-bit signed integer that is equivalent to `value`.</returns>
  public static int ToInt32(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static int ToInt32(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent 32-bit signed integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int32.MaxValue` or less than `System.Int32.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 32-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static int ToInt32(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent 32-bit signed integer.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int32.MaxValue` or less than `System.Int32.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 32-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static int ToInt32(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to an equivalent 32-bit signed integer.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <returns>A 32-bit signed integer that is equivalent to `value`.</returns>
  public static int ToInt32(short value);

  /// <summary>Returns the specified 32-bit signed integer; no actual conversion is performed.</summary>
  /// <param name="value">The 32-bit signed integer to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static int ToInt32(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent 32-bit signed integer.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int32.MaxValue` or less than `System.Int32.MinValue`.</exception>
  /// <returns>A 32-bit signed integer that is equivalent to `value`.</returns>
  public static int ToInt32(long value);

  /// <summary>Converts the value of the specified object to a 32-bit signed integer.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int32.MinValue` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A 32-bit signed integer equivalent to `value`, or zero if `value` is `null`.</returns>
  public static int ToInt32(object value);

  /// <summary>Converts the value of the specified object to a 32-bit signed integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement `System.IConvertible`.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int32.MinValue` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A 32-bit signed integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static int ToInt32(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to the equivalent 32-bit signed integer.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <returns>A 8-bit signed integer that is equivalent to `value`.</returns>
  public static int ToInt32(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent 32-bit signed integer.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int32.MaxValue` or less than `System.Int32.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 32-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static int ToInt32(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent 32-bit signed integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int32.MinValue` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A 32-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static int ToInt32(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent 32-bit signed integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int32.MinValue` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A 32-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static int ToInt32(string value, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified base to an equivalent 32-bit signed integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="fromBase">The base of the number in `value`, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`fromBase` is not 2, 8, 10, or 16. -or- `value`, which represents a non-base 10 signed number, is prefixed with a negative sign.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.FormatException">`value` contains a character that is not a valid digit in the base specified by `fromBase`. The exception message indicates that there are no digits to convert if the first character in `value` is invalid; otherwise, the message indicates that `value` contains invalid trailing characters.</exception>
  /// <exception cref="T:System.OverflowException">`value`, which represents a non-base 10 signed number, is prefixed with a negative sign. -or- `value` represents a number that is less than `System.Int32.MinValue` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A 32-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static int ToInt32(string value, int fromBase);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to the equivalent 32-bit signed integer.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>A 32-bit signed integer that is equivalent to `value`.</returns>
  public static int ToInt32(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent 32-bit signed integer.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A 32-bit signed integer that is equivalent to `value`.</returns>
  public static int ToInt32(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent 32-bit signed integer.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A 32-bit signed integer that is equivalent to `value`.</returns>
  public static int ToInt32(ulong value);

  /// <summary>Converts the specified Boolean value to the equivalent 64-bit signed integer.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static long ToInt64(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent 64-bit signed integer.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>A 64-bit signed integer that is equivalent to `value`.</returns>
  public static long ToInt64(byte value);

  /// <summary>Converts the value of the specified Unicode character to the equivalent 64-bit signed integer.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <returns>A 64-bit signed integer that is equivalent to `value`.</returns>
  public static long ToInt64(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static long ToInt64(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent 64-bit signed integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int64.MaxValue` or less than `System.Int64.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 64-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static long ToInt64(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent 64-bit signed integer.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int64.MaxValue` or less than `System.Int64.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 64-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static long ToInt64(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to an equivalent 64-bit signed integer.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <returns>A 64-bit signed integer that is equivalent to `value`.</returns>
  public static long ToInt64(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent 64-bit signed integer.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <returns>A 64-bit signed integer that is equivalent to `value`.</returns>
  public static long ToInt64(int value);

  /// <summary>Returns the specified 64-bit signed integer; no actual conversion is performed.</summary>
  /// <param name="value">A 64-bit signed integer.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static long ToInt64(long value);

  /// <summary>Converts the value of the specified object to a 64-bit signed integer.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int64.MinValue` or greater than `System.Int64.MaxValue`.</exception>
  /// <returns>A 64-bit signed integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static long ToInt64(object value);

  /// <summary>Converts the value of the specified object to a 64-bit signed integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int64.MinValue` or greater than `System.Int64.MaxValue`.</exception>
  /// <returns>A 64-bit signed integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static long ToInt64(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to the equivalent 64-bit signed integer.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <returns>A 64-bit signed integer that is equivalent to `value`.</returns>
  public static long ToInt64(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent 64-bit signed integer.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int64.MaxValue` or less than `System.Int64.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 64-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static long ToInt64(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent 64-bit signed integer.</summary>
  /// <param name="value">A string that contains a number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int64.MinValue` or greater than `System.Int64.MaxValue`.</exception>
  /// <returns>A 64-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static long ToInt64(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent 64-bit signed integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Int64.MinValue` or greater than `System.Int64.MaxValue`.</exception>
  /// <returns>A 64-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static long ToInt64(string value, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified base to an equivalent 64-bit signed integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="fromBase">The base of the number in `value`, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`fromBase` is not 2, 8, 10, or 16. -or- `value`, which represents a non-base 10 signed number, is prefixed with a negative sign.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.FormatException">`value` contains a character that is not a valid digit in the base specified by `fromBase`. The exception message indicates that there are no digits to convert if the first character in `value` is invalid; otherwise, the message indicates that `value` contains invalid trailing characters.</exception>
  /// <exception cref="T:System.OverflowException">`value`, which represents a non-base 10 signed number, is prefixed with a negative sign. -or- `value` represents a number that is less than `System.Int64.MinValue` or greater than `System.Int64.MaxValue`.</exception>
  /// <returns>A 64-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static long ToInt64(string value, int fromBase);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to the equivalent 64-bit signed integer.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>A 64-bit signed integer that is equivalent to `value`.</returns>
  public static long ToInt64(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent 64-bit signed integer.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <returns>A 64-bit signed integer that is equivalent to `value`.</returns>
  public static long ToInt64(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent 64-bit signed integer.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Int64.MaxValue`.</exception>
  /// <returns>A 64-bit signed integer that is equivalent to `value`.</returns>
  public static long ToInt64(ulong value);

  /// <summary>Converts the specified Boolean value to the equivalent 8-bit signed integer.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static sbyte ToSByte(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent 8-bit signed integer.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static sbyte ToSByte(byte value);

  /// <summary>Converts the value of the specified Unicode character to the equivalent 8-bit signed integer.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static sbyte ToSByte(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static sbyte ToSByte(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent 8-bit signed integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue` or less than `System.SByte.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 8-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static sbyte ToSByte(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent 8-bit signed integer.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue` or less than `System.SByte.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 8-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static sbyte ToSByte(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to the equivalent 8-bit signed integer.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue` or less than `System.SByte.MinValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static sbyte ToSByte(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent 8-bit signed integer.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue` or less than `System.SByte.MinValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static sbyte ToSByte(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent 8-bit signed integer.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue` or less than `System.SByte.MinValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static sbyte ToSByte(long value);

  /// <summary>Converts the value of the specified object to an 8-bit signed integer.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static sbyte ToSByte(object value);

  /// <summary>Converts the value of the specified object to an 8-bit signed integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static sbyte ToSByte(object value, IFormatProvider provider);

  /// <summary>Returns the specified 8-bit signed integer; no actual conversion is performed.</summary>
  /// <param name="value">The 8-bit signed integer to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static sbyte ToSByte(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent 8-bit signed integer.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue` or less than `System.SByte.MinValue`.</exception>
  /// <returns>`value`, rounded to the nearest 8-bit signed integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static sbyte ToSByte(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent 8-bit signed integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if value is `null`.</returns>
  public static sbyte ToSByte(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent 8-bit signed integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static sbyte ToSByte(string value, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified base to an equivalent 8-bit signed integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="fromBase">The base of the number in `value`, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`fromBase` is not 2, 8, 10, or 16. -or- `value`, which represents a non-base 10 signed number, is prefixed with a negative sign.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.FormatException">`value` contains a character that is not a valid digit in the base specified by `fromBase`. The exception message indicates that there are no digits to convert if the first character in `value` is invalid; otherwise, the message indicates that `value` contains invalid trailing characters.</exception>
  /// <exception cref="T:System.OverflowException">`value`, which represents a non-base 10 signed number, is prefixed with a negative sign. -or- `value` represents a number that is less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static sbyte ToSByte(string value, int fromBase);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to the equivalent 8-bit signed integer.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static sbyte ToSByte(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent 8-bit signed integer.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue` or less than `System.SByte.MinValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static sbyte ToSByte(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent 8-bit signed integer.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.SByte.MaxValue` or less than `System.SByte.MinValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static sbyte ToSByte(ulong value);

  /// <summary>Converts the specified Boolean value to the equivalent single-precision floating-point number.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static float ToSingle(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent single-precision floating-point number.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>A single-precision floating-point number that is equivalent to `value`.</returns>
  public static float ToSingle(byte value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static float ToSingle(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static float ToSingle(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent single-precision floating-point number.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <returns>A single-precision floating-point number that is equivalent to `value`. `value` is rounded using rounding to nearest. For example, when rounded to two decimals, the value 2.345 becomes 2.34 and the value 2.355 becomes 2.36.</returns>
  public static float ToSingle(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent single-precision floating-point number.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <returns>A single-precision floating-point number that is equivalent to `value`. `value` is rounded using rounding to nearest. For example, when rounded to two decimals, the value 2.345 becomes 2.34 and the value 2.355 becomes 2.36.</returns>
  public static float ToSingle(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to an equivalent single-precision floating-point number.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <returns>A single-precision floating-point number that is equivalent to `value`.</returns>
  public static float ToSingle(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent single-precision floating-point number.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <returns>A single-precision floating-point number that is equivalent to `value`.</returns>
  public static float ToSingle(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent single-precision floating-point number.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <returns>A single-precision floating-point number that is equivalent to `value`.</returns>
  public static float ToSingle(long value);

  /// <summary>Converts the value of the specified object to a single-precision floating-point number.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Single.MinValue` or greater than `System.Single.MaxValue`.</exception>
  /// <returns>A single-precision floating-point number that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static float ToSingle(object value);

  /// <summary>Converts the value of the specified object to an single-precision floating-point number, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement `System.IConvertible`.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Single.MinValue` or greater than `System.Single.MaxValue`.</exception>
  /// <returns>A single-precision floating-point number that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static float ToSingle(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to the equivalent single-precision floating-point number.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <returns>An 8-bit signed integer that is equivalent to `value`.</returns>
  public static float ToSingle(sbyte value);

  /// <summary>Returns the specified single-precision floating-point number; no actual conversion is performed.</summary>
  /// <param name="value">The single-precision floating-point number to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static float ToSingle(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent single-precision floating-point number.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` is not a number in a valid format.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Single.MinValue` or greater than `System.Single.MaxValue`.</exception>
  /// <returns>A single-precision floating-point number that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static float ToSingle(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent single-precision floating-point number, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not a number in a valid format.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.Single.MinValue` or greater than `System.Single.MaxValue`.</exception>
  /// <returns>A single-precision floating-point number that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static float ToSingle(string value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to the equivalent single-precision floating-point number.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>A single-precision floating-point number that is equivalent to `value`.</returns>
  public static float ToSingle(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent single-precision floating-point number.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <returns>A single-precision floating-point number that is equivalent to `value`.</returns>
  public static float ToSingle(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent single-precision floating-point number.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <returns>A single-precision floating-point number that is equivalent to `value`.</returns>
  public static float ToSingle(ulong value);

  /// <summary>Converts the specified Boolean value to its equivalent string representation.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(bool value);

  /// <summary>Converts the specified Boolean value to its equivalent string representation.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <param name="provider">An instance of an object. This parameter is ignored.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(bool value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to its equivalent string representation.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(byte value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(byte value, IFormatProvider provider);

  /// <summary>Converts the value of an 8-bit unsigned integer to its equivalent string representation in a specified base.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <param name="toBase">The base of the return value, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`toBase` is not 2, 8, 10, or 16.</exception>
  /// <returns>The string representation of `value` in base `toBase`.</returns>
  public static string ToString(byte value, int toBase);

  /// <summary>Converts the value of the specified Unicode character to its equivalent string representation.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(char value);

  /// <summary>Converts the value of the specified Unicode character to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information. This parameter is ignored.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(char value, IFormatProvider provider);

  /// <summary>Converts the value of the specified `System.DateTime` to its equivalent string representation.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(DateTime value);

  /// <summary>Converts the value of the specified `System.DateTime` to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(DateTime value, IFormatProvider provider);

  /// <summary>Converts the value of the specified decimal number to its equivalent string representation.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(decimal value);

  /// <summary>Converts the value of the specified decimal number to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(decimal value, IFormatProvider provider);

  /// <summary>Converts the value of the specified double-precision floating-point number to its equivalent string representation.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(double value);

  /// <summary>Converts the value of the specified double-precision floating-point number to its equivalent string representation.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(double value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 16-bit signed integer to its equivalent string representation.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(short value);

  /// <summary>Converts the value of the specified 16-bit signed integer to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(short value, IFormatProvider provider);

  /// <summary>Converts the value of a 16-bit signed integer to its equivalent string representation in a specified base.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <param name="toBase">The base of the return value, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`toBase` is not 2, 8, 10, or 16.</exception>
  /// <returns>The string representation of `value` in base `toBase`.</returns>
  public static string ToString(short value, int toBase);

  /// <summary>Converts the value of the specified 32-bit signed integer to its equivalent string representation.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(int value);

  /// <summary>Converts the value of the specified 32-bit signed integer to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(int value, IFormatProvider provider);

  /// <summary>Converts the value of a 32-bit signed integer to its equivalent string representation in a specified base.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <param name="toBase">The base of the return value, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`toBase` is not 2, 8, 10, or 16.</exception>
  /// <returns>The string representation of `value` in base `toBase`.</returns>
  public static string ToString(int value, int toBase);

  /// <summary>Converts the value of the specified 64-bit signed integer to its equivalent string representation.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(long value);

  /// <summary>Converts the value of the specified 64-bit signed integer to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(long value, IFormatProvider provider);

  /// <summary>Converts the value of a 64-bit signed integer to its equivalent string representation in a specified base.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <param name="toBase">The base of the return value, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`toBase` is not 2, 8, 10, or 16.</exception>
  /// <returns>The string representation of `value` in base `toBase`.</returns>
  public static string ToString(long value, int toBase);

  /// <summary>Converts the value of the specified object to its equivalent string representation.</summary>
  /// <param name="value">An object that supplies the value to convert, or `null`.</param>
  /// <returns>The string representation of `value`, or `System.String.Empty` if `value` is `null`.</returns>
  public static string ToString(object value);

  /// <summary>Converts the value of the specified object to its equivalent string representation using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that supplies the value to convert, or `null`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`, or `System.String.Empty` if `value` is an object whose value is `null`. If `value` is `null`, the method returns `null`.</returns>
  public static string ToString(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to its equivalent string representation.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(sbyte value);

  /// <summary>Converts the value of the specified 8-bit signed integer to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(sbyte value, IFormatProvider provider);

  /// <summary>Converts the value of the specified single-precision floating-point number to its equivalent string representation.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(float value);

  /// <summary>Converts the value of the specified single-precision floating-point number to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(float value, IFormatProvider provider);

  /// <summary>Returns the specified string instance; no actual conversion is performed.</summary>
  /// <param name="value">The string to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static string ToString(string value);

  /// <summary>Returns the specified string instance; no actual conversion is performed.</summary>
  /// <param name="value">The string to return.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information. This parameter is ignored.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static string ToString(string value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to its equivalent string representation.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(ushort value);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(ushort value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to its equivalent string representation.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(uint value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(uint value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to its equivalent string representation.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(ulong value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to its equivalent string representation, using the specified culture-specific formatting information.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of `value`.</returns>
  public static string ToString(ulong value, IFormatProvider provider);

  /// <summary>Converts the specified Boolean value to the equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static ushort ToUInt16(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>A 16-bit unsigned integer that is equivalent to `value`.</returns>
  public static ushort ToUInt16(byte value);

  /// <summary>Converts the value of the specified Unicode character to the equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <returns>The 16-bit unsigned integer equivalent to `value`.</returns>
  public static ushort ToUInt16(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static ushort ToUInt16(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>`value`, rounded to the nearest 16-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static ushort ToUInt16(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>`value`, rounded to the nearest 16-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static ushort ToUInt16(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to the equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to `value`.</returns>
  public static ushort ToUInt16(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to `value`.</returns>
  public static ushort ToUInt16(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to `value`.</returns>
  public static ushort ToUInt16(long value);

  /// <summary>Converts the value of the specified object to a 16-bit unsigned integer.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt16.MinValue` or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static ushort ToUInt16(object value);

  /// <summary>Converts the value of the specified object to a 16-bit unsigned integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt16.MinValue` or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static ushort ToUInt16(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to the equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to `value`.</returns>
  public static ushort ToUInt16(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>`value`, rounded to the nearest 16-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static ushort ToUInt16(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt16.MinValue` or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static ushort ToUInt16(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent 16-bit unsigned integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt16.MinValue` or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static ushort ToUInt16(string value, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified base to an equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="fromBase">The base of the number in `value`, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`fromBase` is not 2, 8, 10, or 16. -or- `value`, which represents a non-base 10 unsigned number, is prefixed with a negative sign.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.FormatException">`value` contains a character that is not a valid digit in the base specified by `fromBase`. The exception message indicates that there are no digits to convert if the first character in `value` is invalid; otherwise, the message indicates that `value` contains invalid trailing characters.</exception>
  /// <exception cref="T:System.OverflowException">`value`, which represents a non-base 10 unsigned number, is prefixed with a negative sign. -or- `value` represents a number that is less than `System.UInt16.MinValue` or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static ushort ToUInt16(string value, int fromBase);

  /// <summary>Returns the specified 16-bit unsigned integer; no actual conversion is performed.</summary>
  /// <param name="value">The 16-bit unsigned integer to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static ushort ToUInt16(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to `value`.</returns>
  public static ushort ToUInt16(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A 16-bit unsigned integer that is equivalent to `value`.</returns>
  public static ushort ToUInt16(ulong value);

  /// <summary>Converts the specified Boolean value to the equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static uint ToUInt32(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`.</returns>
  public static uint ToUInt32(byte value);

  /// <summary>Converts the value of the specified Unicode character to the equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`.</returns>
  public static uint ToUInt32(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static uint ToUInt32(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>`value`, rounded to the nearest 32-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static uint ToUInt32(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>`value`, rounded to the nearest 32-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static uint ToUInt32(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to the equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`.</returns>
  public static uint ToUInt32(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`.</returns>
  public static uint ToUInt32(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`.</returns>
  public static uint ToUInt32(long value);

  /// <summary>Converts the value of the specified object to a 32-bit unsigned integer.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt32.MinValue` or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`, or 0 (zero) if `value` is `null`.</returns>
  public static uint ToUInt32(object value);

  /// <summary>Converts the value of the specified object to a 32-bit unsigned integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt32.MinValue` or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static uint ToUInt32(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to the equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`.</returns>
  public static uint ToUInt32(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>`value`, rounded to the nearest 32-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static uint ToUInt32(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt32.MinValue` or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static uint ToUInt32(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent 32-bit unsigned integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt32.MinValue` or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static uint ToUInt32(string value, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified base to an equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="fromBase">The base of the number in `value`, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`fromBase` is not 2, 8, 10, or 16. -or- `value`, which represents a non-base 10 unsigned number, is prefixed with a negative sign.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.FormatException">`value` contains a character that is not a valid digit in the base specified by `fromBase`. The exception message indicates that there are no digits to convert if the first character in `value` is invalid; otherwise, the message indicates that `value` contains invalid trailing characters.</exception>
  /// <exception cref="T:System.OverflowException">`value`, which represents a non-base 10 unsigned number, is prefixed with a negative sign. -or- `value` represents a number that is less than `System.UInt32.MinValue` or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static uint ToUInt32(string value, int fromBase);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to the equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`.</returns>
  public static uint ToUInt32(ushort value);

  /// <summary>Returns the specified 32-bit unsigned integer; no actual conversion is performed.</summary>
  /// <param name="value">The 32-bit unsigned integer to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static uint ToUInt32(uint value);

  /// <summary>Converts the value of the specified 64-bit unsigned integer to an equivalent 32-bit unsigned integer.</summary>
  /// <param name="value">The 64-bit unsigned integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>A 32-bit unsigned integer that is equivalent to `value`.</returns>
  public static uint ToUInt32(ulong value);

  /// <summary>Converts the specified Boolean value to the equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The Boolean value to convert.</param>
  /// <returns>The number 1 if `value` is `true`; otherwise, 0.</returns>
  public static ulong ToUInt64(bool value);

  /// <summary>Converts the value of the specified 8-bit unsigned integer to the equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The 8-bit unsigned integer to convert.</param>
  /// <returns>A 64-bit signed integer that is equivalent to `value`.</returns>
  public static ulong ToUInt64(byte value);

  /// <summary>Converts the value of the specified Unicode character to the equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The Unicode character to convert.</param>
  /// <returns>A 64-bit unsigned integer that is equivalent to `value`.</returns>
  public static ulong ToUInt64(char value);

  /// <summary>Calling this method always throws `System.InvalidCastException`.</summary>
  /// <param name="value">The date and time value to convert.</param>
  /// <exception cref="T:System.InvalidCastException">This conversion is not supported.</exception>
  /// <returns>This conversion is not supported. No value is returned.</returns>
  public static ulong ToUInt64(DateTime value);

  /// <summary>Converts the value of the specified decimal number to an equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>`value`, rounded to the nearest 64-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static ulong ToUInt64(decimal value);

  /// <summary>Converts the value of the specified double-precision floating-point number to an equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The double-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>`value`, rounded to the nearest 64-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static ulong ToUInt64(double value);

  /// <summary>Converts the value of the specified 16-bit signed integer to the equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero.</exception>
  /// <returns>A 64-bit unsigned integer that is equivalent to `value`.</returns>
  public static ulong ToUInt64(short value);

  /// <summary>Converts the value of the specified 32-bit signed integer to an equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero.</exception>
  /// <returns>A 64-bit unsigned integer that is equivalent to `value`.</returns>
  public static ulong ToUInt64(int value);

  /// <summary>Converts the value of the specified 64-bit signed integer to an equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero.</exception>
  /// <returns>A 64-bit unsigned integer that is equivalent to `value`.</returns>
  public static ulong ToUInt64(long value);

  /// <summary>Converts the value of the specified object to a 64-bit unsigned integer.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface, or `null`.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt64.MinValue` or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>A 64-bit unsigned integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static ulong ToUInt64(object value);

  /// <summary>Converts the value of the specified object to a 64-bit unsigned integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">An object that implements the `System.IConvertible` interface.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` is not in an appropriate format.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not implement the `System.IConvertible` interface. -or- The conversion is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt64.MinValue` or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>A 64-bit unsigned integer that is equivalent to `value`, or zero if `value` is `null`.</returns>
  public static ulong ToUInt64(object value, IFormatProvider provider);

  /// <summary>Converts the value of the specified 8-bit signed integer to the equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The 8-bit signed integer to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero.</exception>
  /// <returns>A 64-bit unsigned integer that is equivalent to `value`.</returns>
  public static ulong ToUInt64(sbyte value);

  /// <summary>Converts the value of the specified single-precision floating-point number to an equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The single-precision floating-point number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than zero or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>`value`, rounded to the nearest 64-bit unsigned integer. If `value` is halfway between two whole numbers, the even number is returned; that is, 4.5 is converted to 4, and 5.5 is converted to 6.</returns>
  public static ulong ToUInt64(float value);

  /// <summary>Converts the specified string representation of a number to an equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt64.MinValue` or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>A 64-bit signed integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static ulong ToUInt64(string value);

  /// <summary>Converts the specified string representation of a number to an equivalent 64-bit unsigned integer, using the specified culture-specific formatting information.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`value` does not consist of an optional sign followed by a sequence of digits (0 through 9).</exception>
  /// <exception cref="T:System.OverflowException">`value` represents a number that is less than `System.UInt64.MinValue` or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>A 64-bit unsigned integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static ulong ToUInt64(string value, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified base to an equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <param name="fromBase">The base of the number in `value`, which must be 2, 8, 10, or 16.</param>
  /// <exception cref="T:System.ArgumentException">`fromBase` is not 2, 8, 10, or 16. -or- `value`, which represents a non-base 10 unsigned number, is prefixed with a negative sign.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.FormatException">`value` contains a character that is not a valid digit in the base specified by `fromBase`. The exception message indicates that there are no digits to convert if the first character in `value` is invalid; otherwise, the message indicates that `value` contains invalid trailing characters.</exception>
  /// <exception cref="T:System.OverflowException">`value`, which represents a non-base 10 unsigned number, is prefixed with a negative sign. -or- `value` represents a number that is less than `System.UInt64.MinValue` or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>A 64-bit unsigned integer that is equivalent to the number in `value`, or 0 (zero) if `value` is `null`.</returns>
  public static ulong ToUInt64(string value, int fromBase);

  /// <summary>Converts the value of the specified 16-bit unsigned integer to the equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The 16-bit unsigned integer to convert.</param>
  /// <returns>A 64-bit unsigned integer that is equivalent to `value`.</returns>
  public static ulong ToUInt64(ushort value);

  /// <summary>Converts the value of the specified 32-bit unsigned integer to an equivalent 64-bit unsigned integer.</summary>
  /// <param name="value">The 32-bit unsigned integer to convert.</param>
  /// <returns>A 64-bit unsigned integer that is equivalent to `value`.</returns>
  public static ulong ToUInt64(uint value);

  /// <summary>Returns the specified 64-bit unsigned integer; no actual conversion is performed.</summary>
  /// <param name="value">The 64-bit unsigned integer to return.</param>
  /// <returns>`value` is returned unchanged.</returns>
  public static ulong ToUInt64(ulong value);

  /// <summary>Tries to convert the specified span containing a string representation that is encoded with base-64 digits into a span of 8-bit unsigned integers.</summary>
  /// <param name="chars">A span containing the string representation that is encoded with base-64 digits.</param>
  /// <param name="bytes">The span in which to write the converted 8-bit unsigned integers. If this method returns `false`, either the span remains unmodified or contains an incomplete conversion of `chars`, up to the last valid character.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `bytes`.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryFromBase64Chars(ReadOnlySpan<char> chars, Span<byte> bytes, out int bytesWritten);

  /// <summary>Tries to convert the specified string representation that is encoded with base-64 digits into a span of 8-bit unsigned integers.</summary>
  /// <param name="s">The string representation that is encoded with base-64 digits.</param>
  /// <param name="bytes">The span in which to write the converted 8-bit unsigned integers. When this method returns `false`, either the span remains unmodified or contains an incomplete conversion of `s`, up to the last valid character.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `bytes`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryFromBase64String(string s, Span<byte> bytes, out int bytesWritten);

  /// <summary>Tries to convert the 8-bit unsigned integers inside the specified read-only span into their equivalent string representation that is encoded with base-64 digits. You can optionally specify whether to insert line breaks in the return value.</summary>
  /// <param name="bytes">A read-only span of 8-bit unsigned integers.</param>
  /// <param name="chars">The span in which to write the string representation in base 64 of the elements in `bytes`. If the length of `bytes` is 0, or when this method returns `false`, nothing is written into this parameter.</param>
  /// <param name="charsWritten">When this method returns, contains the total number of characters written into `chars`.</param>
  /// <param name="options">One of the enumeration values that specify whether to insert line breaks in the return value. The default value is `System.Base64FormattingOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` is not a valid `System.Base64FormattingOptions` value.</exception>
  /// <returns>`true` if the conversion is successful; otherwise, `false`.</returns>
  public static bool TryToBase64Chars(ReadOnlySpan<byte> bytes, Span<char> chars, out int charsWritten, Base64FormattingOptions options = 0);

  /// <summary>Converts a span of 8-bit unsigned integers to its equivalent UTF-8 span representation that is encoded with uppercase hex characters.</summary>
  /// <param name="source">A span of 8-bit unsigned integers.</param>
  /// <param name="utf8Destination">The UTF-8 span representation in hex of the elements in `source`.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryToHexString(ReadOnlySpan<byte> source, Span<byte> utf8Destination, out int bytesWritten);

  /// <summary>Converts a span of 8-bit unsigned integers to its equivalent span representation that is encoded with uppercase hex characters.</summary>
  /// <param name="source">A span of 8-bit unsigned integers.</param>
  /// <param name="destination">The span representation in hex of the elements in `source`.</param>
  /// <param name="charsWritten">When this method returns, contains the number of chars that were written in `destination`.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryToHexString(ReadOnlySpan<byte> source, Span<char> destination, out int charsWritten);

  /// <summary>Converts a span of 8-bit unsigned integers to its equivalent UTF-8 span representation that is encoded with lowercase hex characters.</summary>
  /// <param name="source">A span of 8-bit unsigned integers.</param>
  /// <param name="utf8Destination">The UTF-8 span representation in hex of the elements in `source`.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryToHexStringLower(ReadOnlySpan<byte> source, Span<byte> utf8Destination, out int bytesWritten);

  /// <summary>Converts a span of 8-bit unsigned integers to its equivalent span representation that is encoded with lowercase hex characters.</summary>
  /// <param name="source">A span of 8-bit unsigned integers.</param>
  /// <param name="destination">The span representation in hex of the elements in `source`.</param>
  /// <param name="charsWritten">When this method returns, contains the number of chars that were written in `destination`.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryToHexStringLower(ReadOnlySpan<byte> source, Span<char> destination, out int charsWritten);
}
