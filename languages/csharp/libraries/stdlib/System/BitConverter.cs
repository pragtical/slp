using System;

/// <summary>Converts base data types to an array of bytes, and an array of bytes to base data types.</summary>
public class BitConverter {

  /// <summary>Indicates the byte order ("endianness") in which data is stored in this computer architecture.</summary>
  public static bool IsLittleEndian;

  /// <summary>Call `BitConverter.BFloat16ToInt16Bits(value)` to obtain a `short` value.</summary>
  public static short BFloat16ToInt16Bits(BFloat16 value);

  /// <summary>Call `BitConverter.BFloat16ToUInt16Bits(value)` to obtain a `ushort` value.</summary>
  public static ushort BFloat16ToUInt16Bits(BFloat16 value);

  /// <summary>Converts the specified double-precision floating point number to a 64-bit signed integer.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>A 64-bit signed integer whose value is equivalent to `value`.</returns>
  public static long DoubleToInt64Bits(double value);

  /// <summary>Converts the specified double-precision floating point number to a 64-bit unsigned integer.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>A 64-bit unsigned integer whose bits are identical to `value`.</returns>
  public static ulong DoubleToUInt64Bits(double value);

  /// <summary>Returns the specified Boolean value as a byte array.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A byte array with length 1.</returns>
  public static byte[] GetBytes(bool value);

  /// <summary>Returns the specified Unicode character value as an array of bytes.</summary>
  /// <param name="value">The character to convert.</param>
  /// <returns>An array of bytes with length 2.</returns>
  public static byte[] GetBytes(char value);

  /// <summary>Returns the specified double-precision floating-point value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 8.</returns>
  public static byte[] GetBytes(double value);

  /// <summary>Returns the specified half-precision floating-point value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 2.</returns>
  public static byte[] GetBytes(Half value);

  /// <summary>Returns the specified 128-bit signed integer value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 16.</returns>
  public static byte[] GetBytes(Int128 value);

  /// <summary>Returns the specified 16-bit signed integer value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 2.</returns>
  public static byte[] GetBytes(short value);

  /// <summary>Returns the specified 32-bit signed integer value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 4.</returns>
  public static byte[] GetBytes(int value);

  /// <summary>Returns the specified 64-bit signed integer value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 8.</returns>
  public static byte[] GetBytes(long value);

  /// <summary>Returns the specified single-precision floating point value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 4.</returns>
  public static byte[] GetBytes(float value);

  /// <summary>Returns the specified 128-bit unsigned integer value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 16.</returns>
  public static byte[] GetBytes(UInt128 value);

  /// <summary>Returns the specified 16-bit unsigned integer value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 2.</returns>
  public static byte[] GetBytes(ushort value);

  /// <summary>Returns the specified 32-bit unsigned integer value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 4.</returns>
  public static byte[] GetBytes(uint value);

  /// <summary>Returns the specified 64-bit unsigned integer value as an array of bytes.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>An array of bytes with length 8.</returns>
  public static byte[] GetBytes(ulong value);

  /// <summary>Call `BitConverter.GetBytes(value)` to obtain a `byte[]` value.</summary>
  public static byte[] GetBytes(BFloat16 value);

  /// <summary>Converts a half-precision floating-point value into a 16-bit integer.</summary>
  /// <param name="value">The half-precision floating-point value to convert.</param>
  /// <returns>An integer representing the converted half-precision floating-point value.</returns>
  public static short HalfToInt16Bits(Half value);

  /// <summary>Converts the specified half-precision floating point number to a 16-bit unsigned integer.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>A 16-bit unsigned integer whose bits are identical to `value`.</returns>
  public static ushort HalfToUInt16Bits(Half value);

  /// <summary>Call `BitConverter.Int16BitsToBFloat16(value)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Int16BitsToBFloat16(short value);

  /// <summary>Reinterprets the specified 16-bit signed integer value as a half-precision floating-point value.</summary>
  /// <param name="value">The 16-bit signed integer value to convert.</param>
  /// <returns>A half-precision floating-point value that represents the converted integer.</returns>
  public static Half Int16BitsToHalf(short value);

  /// <summary>Reinterprets the specified 32-bit integer as a single-precision floating-point value.</summary>
  /// <param name="value">The integer to convert.</param>
  /// <returns>A single-precision floating-point value that represents the converted integer.</returns>
  public static float Int32BitsToSingle(int value);

  /// <summary>Reinterprets the specified 64-bit signed integer to a double-precision floating point number.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>A double-precision floating point number whose value is equivalent to `value`.</returns>
  public static double Int64BitsToDouble(long value);

  /// <summary>Converts a single-precision floating-point value into an integer.</summary>
  /// <param name="value">The single-precision floating-point value to convert.</param>
  /// <returns>An integer representing the converted single-precision floating-point value.</returns>
  public static int SingleToInt32Bits(float value);

  /// <summary>Converts the specified single-precision floating point number to a 32-bit unsigned integer.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>A 32-bit unsigned integer whose bits are identical to `value`.</returns>
  public static uint SingleToUInt32Bits(float value);

  /// <summary>Call `BitConverter.ToBFloat16(value, startIndex)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 ToBFloat16(byte[] value, int startIndex);

  /// <summary>Call `BitConverter.ToBFloat16(value)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 ToBFloat16(ReadOnlySpan<byte> value);

  /// <summary>Returns a Boolean value converted from the byte at a specified position in a byte array.</summary>
  /// <param name="value">A byte array.</param>
  /// <param name="startIndex">The index of the byte within `value` to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>`true` if the byte at `startIndex` in `value` is nonzero; otherwise, `false`.</returns>
  public static bool ToBoolean(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span to a Boolean value.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 1.</exception>
  /// <returns>A Boolean representing the converted bytes.</returns>
  public static bool ToBoolean(ReadOnlySpan<byte> value);

  /// <summary>Returns a Unicode character converted from two bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array that includes the two bytes to convert.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` equals the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>The character formed by two bytes beginning at `startIndex`.</returns>
  public static char ToChar(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a character.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than the length of a `System.Char`.</exception>
  /// <returns>A character representing the converted bytes.</returns>
  public static char ToChar(ReadOnlySpan<byte> value);

  /// <summary>Returns a double-precision floating point number converted from eight bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes that includes the eight bytes to convert.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` is greater than or equal to the length of `value` minus 7, and is less than or equal to the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A double-precision floating point number formed by eight bytes beginning at `startIndex`.</returns>
  public static double ToDouble(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a double-precision floating-point value.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than the length of a `System.Double` value.</exception>
  /// <returns>A double-precision floating-point value that represents the converted bytes.</returns>
  public static double ToDouble(ReadOnlySpan<byte> value);

  /// <summary>Returns a half-precision floating point number converted from two bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes that includes the two bytes to convert.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` equals the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A half-precision floating point number formed by two bytes beginning at `startIndex`.</returns>
  public static Half ToHalf(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a half-precision floating-point value.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 2.</exception>
  /// <returns>A half-precision floating-point value that represents the converted bytes.</returns>
  public static Half ToHalf(ReadOnlySpan<byte> value);

  /// <summary>Returns a 128-bit signed integer converted from sixteen bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` is greater than or equal to the length of `value` minus 15, and is less than or equal to the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A 128-bit signed integer formed by sixteen bytes beginning at `startIndex`.</returns>
  public static Int128 ToInt128(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a 128-bit signed integer.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 16.</exception>
  /// <returns>A 128-bit signed integer representing the converted bytes.</returns>
  public static Int128 ToInt128(ReadOnlySpan<byte> value);

  /// <summary>Returns a 16-bit signed integer converted from two bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes that includes the two bytes to convert.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` equals the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A 16-bit signed integer formed by two bytes beginning at `startIndex`.</returns>
  public static short ToInt16(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a 16-bit signed integer.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 2.</exception>
  /// <returns>A 16-bit signed integer representing the converted bytes.</returns>
  public static short ToInt16(ReadOnlySpan<byte> value);

  /// <summary>Returns a 32-bit signed integer converted from four bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes that includes the four bytes to convert.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` is greater than or equal to the length of `value` minus 3, and is less than or equal to the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A 32-bit signed integer formed by four bytes beginning at `startIndex`.</returns>
  public static int ToInt32(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a 32-bit signed integer.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 4.</exception>
  /// <returns>A 32-bit signed integer representing the converted bytes.</returns>
  public static int ToInt32(ReadOnlySpan<byte> value);

  /// <summary>Returns a 64-bit signed integer converted from eight bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes that includes the eight bytes to convert.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` is greater than or equal to the length of `value` minus 7, and is less than or equal to the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A 64-bit signed integer formed by eight bytes beginning at `startIndex`.</returns>
  public static long ToInt64(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a 64-bit signed integer.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 8.</exception>
  /// <returns>A 64-bit signed integer representing the converted bytes.</returns>
  public static long ToInt64(ReadOnlySpan<byte> value);

  /// <summary>Returns a single-precision floating point number converted from four bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` is greater than or equal to the length of `value` minus 3, and is less than or equal to the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A single-precision floating point number formed by four bytes beginning at `startIndex`.</returns>
  public static float ToSingle(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a single-precision floating-point value.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than the length of a `System.Single` value.</exception>
  /// <returns>A single-precision floating-point value representing the converted bytes.</returns>
  public static float ToSingle(ReadOnlySpan<byte> value);

  /// <summary>Converts the numeric value of each element of a specified array of bytes to its equivalent hexadecimal string representation.</summary>
  /// <param name="value">An array of bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>A string of hexadecimal pairs separated by hyphens, where each pair represents the corresponding element in `value`; for example, "7F-2C-4A-00".</returns>
  public static string ToString(byte[] value);

  /// <summary>Converts the numeric value of each element of a specified subarray of bytes to its equivalent hexadecimal string representation.</summary>
  /// <param name="value">An array of bytes.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A string of hexadecimal pairs separated by hyphens, where each pair represents the corresponding element in a subarray of `value`; for example, "7F-2C-4A-00".</returns>
  public static string ToString(byte[] value, int startIndex);

  /// <summary>Converts the numeric value of each element of a specified subarray of bytes to its equivalent hexadecimal string representation.</summary>
  /// <param name="value">An array of bytes that includes the bytes to convert.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <param name="length">The number of array elements in `value` to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `length` is less than zero. -or- `startIndex` is greater than zero and is greater than or equal to the length of `value`.</exception>
  /// <exception cref="T:System.ArgumentException">The combination of `startIndex` and `length` does not specify a position within `value`; that is, the `startIndex` parameter is greater than the length of `value` minus the `length` parameter.</exception>
  /// <returns>A string of hexadecimal pairs separated by hyphens, where each pair represents the corresponding element in a subarray of `value`; for example, "7F-2C-4A-00".</returns>
  public static string ToString(byte[] value, int startIndex, int length);

  /// <summary>Returns a 128-bit unsigned integer converted from sixteen bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` is greater than or equal to the length of `value` minus 15, and is less than or equal to the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A 128-bit unsigned integer formed by sixteen bytes beginning at `startIndex`.</returns>
  public static UInt128 ToUInt128(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a 128-bit unsigned integer.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 16.</exception>
  /// <returns>A 128-bit unsigned integer representing the converted bytes.</returns>
  public static UInt128 ToUInt128(ReadOnlySpan<byte> value);

  /// <summary>Returns a 16-bit unsigned integer converted from two bytes at a specified position in a byte array.</summary>
  /// <param name="value">The array of bytes that includes the two bytes to convert.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` equals the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A 16-bit unsigned integer formed by two bytes beginning at `startIndex`.</returns>
  public static ushort ToUInt16(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte-span into a 16-bit unsigned integer.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 2.</exception>
  /// <returns>An 16-bit unsigned integer representing the converted bytes.</returns>
  public static ushort ToUInt16(ReadOnlySpan<byte> value);

  /// <summary>Returns a 32-bit unsigned integer converted from four bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` is greater than or equal to the length of `value` minus 3, and is less than or equal to the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A 32-bit unsigned integer formed by four bytes beginning at `startIndex`.</returns>
  public static uint ToUInt32(byte[] value, int startIndex);

  /// <summary>Converts a read-only byte span into a 32-bit unsigned integer.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 4.</exception>
  /// <returns>A 32-bit unsigned integer representing the converted bytes.</returns>
  public static uint ToUInt32(ReadOnlySpan<byte> value);

  /// <summary>Returns a 64-bit unsigned integer converted from eight bytes at a specified position in a byte array.</summary>
  /// <param name="value">An array of bytes that includes the eight bytes to convert.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <exception cref="T:System.ArgumentException">`startIndex` is greater than or equal to the length of `value` minus 7, and is less than or equal to the length of `value` minus 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of `value` minus 1.</exception>
  /// <returns>A 64-bit unsigned integer formed by the eight bytes beginning at `startIndex`.</returns>
  public static ulong ToUInt64(byte[] value, int startIndex);

  /// <summary>Converts bytes into an unsigned long.</summary>
  /// <param name="value">A read-only span containing the bytes to convert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `value` is less than 8.</exception>
  /// <returns>A 64-bit unsigned integer representing the converted bytes.</returns>
  public static ulong ToUInt64(ReadOnlySpan<byte> value);

  /// <summary>Converts a Boolean into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted Boolean.</param>
  /// <param name="value">The Boolean to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, bool value);

  /// <summary>Converts a character into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted character.</param>
  /// <param name="value">The character to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, char value);

  /// <summary>Converts a double-precision floating-point value into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted double-precision floating-point value.</param>
  /// <param name="value">The double-precision floating-point value to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, double value);

  /// <summary>Converts a half-precision floating-point value into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted half-precision floating-point value.</param>
  /// <param name="value">The half-precision floating-point value to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, Half value);

  /// <summary>Converts a 128-bit signed integer into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted 128-bit signed integer.</param>
  /// <param name="value">The 128-bit signed integer to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, Int128 value);

  /// <summary>Converts a 16-bit signed integer into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted 16-bit signed integer.</param>
  /// <param name="value">The 16-bit signed integer to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, short value);

  /// <summary>Converts a 32-bit signed integer into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted 32-bit signed integer.</param>
  /// <param name="value">The 32-bit signed integer to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, int value);

  /// <summary>Converts a 64-bit signed integer into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted 64-bit signed integer.</param>
  /// <param name="value">The 64-bit signed integer to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, long value);

  /// <summary>Converts a single-precision floating-point value into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted single-precision floating-point value.</param>
  /// <param name="value">The single-precision floating-point value to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, float value);

  /// <summary>Converts a 128-bit unsigned integer into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted 128-bit unsigned integer.</param>
  /// <param name="value">The 128-bit unsigned integer to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, UInt128 value);

  /// <summary>Converts an unsigned 16-bit integer into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted unsigned 16-bit integer.</param>
  /// <param name="value">The unsigned 16-bit integer to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, ushort value);

  /// <summary>Converts a 32-bit unsigned integer into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted unsigned 32-bit integer.</param>
  /// <param name="value">The unsigned 32-bit integer to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, uint value);

  /// <summary>Converts an unsigned 64-bit integer into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the bytes representing the converted unsigned 64-bit integer.</param>
  /// <param name="value">The unsigned 64-bit integer to convert.</param>
  /// <returns>`true` if the conversion was successful; `false` otherwise.</returns>
  public static bool TryWriteBytes(Span<byte> destination, ulong value);

  /// <summary>Call `BitConverter.TryWriteBytes(destination, value)` to obtain a `bool` value.</summary>
  public static bool TryWriteBytes(Span<byte> destination, BFloat16 value);

  /// <summary>Call `BitConverter.UInt16BitsToBFloat16(value)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 UInt16BitsToBFloat16(ushort value);

  /// <summary>Converts the specified 16-bit unsigned integer to a half-precision floating point number.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>A half-precision floating point number whose bits are identical to `value`.</returns>
  public static Half UInt16BitsToHalf(ushort value);

  /// <summary>Converts the specified 32-bit unsigned integer to a single-precision floating point number.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>A single-precision floating point number whose bits are identical to `value`.</returns>
  public static float UInt32BitsToSingle(uint value);

  /// <summary>Converts the specified 64-bit unsigned integer to a double-precision floating point number.</summary>
  /// <param name="value">The number to convert.</param>
  /// <returns>A double-precision floating point number whose bits are identical to `value`.</returns>
  public static double UInt64BitsToDouble(ulong value);
}
