using System.Numerics;

/// <summary>Defines an integer type that is represented in a base-2 format.</summary>
public interface IBinaryInteger<TSelf> {

  /// <summary>Call `IBinaryInteger.Divide(left, right, mode)` to obtain a `TSelf` value.</summary>
  public static TSelf Divide(TSelf left, TSelf right, DivisionRounding mode);

  /// <summary>Computes the quotient and remainder of two values.</summary>
  /// <param name="left">The value that `right` divides.</param>
  /// <param name="right">The value that divides `left`.</param>
  /// <returns>The quotient and remainder of `left` divided by `right`.</returns>
  public static ValueTuple<TSelf,TSelf> DivRem(TSelf left, TSelf right);

  /// <summary>Call `IBinaryInteger.DivRem(left, right, mode)` to obtain a `ValueTuple&lt;TSelf,TSelf&gt;` value.</summary>
  public static ValueTuple<TSelf,TSelf> DivRem(TSelf left, TSelf right, DivisionRounding mode);

  /// <summary>Call `IBinaryInteger.Remainder(left, right, mode)` to obtain a `TSelf` value.</summary>
  public static TSelf Remainder(TSelf left, TSelf right, DivisionRounding mode);

  /// <summary>Gets the number of bytes that will be written as part of `System.Numerics.IBinaryInteger.TryWriteLittleEndian(System.Span{System.Byte},System.Int32@)`.</summary>
  /// <returns>The number of bytes that will be written as part of `System.Numerics.IBinaryInteger.TryWriteLittleEndian(System.Span{System.Byte},System.Int32@)`.</returns>
  public int GetByteCount();

  /// <summary>Gets the length, in bits, of the shortest two's complement representation of the current value.</summary>
  /// <returns>The length, in bits, of the shortest two's complement representation of the current value.</returns>
  public int GetShortestBitLength();

  /// <summary>Call `IBinaryInteger.Log10(value)` to obtain a `TSelf` value.</summary>
  public static TSelf Log10(TSelf value);

  /// <summary>Computes the number of leading zero bits in a value.</summary>
  /// <param name="value">The value whose leading zero bits are to be counted.</param>
  /// <returns>The number of leading zero bits in `value`.</returns>
  public static TSelf LeadingZeroCount(TSelf value);

  /// <summary>Computes the number of bits that are set in a value.</summary>
  /// <param name="value">The value whose set bits are to be counted.</param>
  /// <returns>The number of set bits in `value`.</returns>
  public static TSelf PopCount(TSelf value);

  /// <summary>Reads a two's complement number from a given array, in big-endian format, and converts it to an instance of the current type.</summary>
  /// <param name="source">The array from which the two's complement number should be read.</param>
  /// <param name="isUnsigned">`true` if `source` represents an unsigned two's complement number; otherwise, `false` to indicate it represents a signed two's complement number.</param>
  /// <exception cref="T:System.OverflowException">`source` is not representable by `TSelf`</exception>
  /// <returns>The value read from `source`.</returns>
  public static TSelf ReadBigEndian(byte[] source, bool isUnsigned);

  /// <summary>Reads a two's complement number from a given array, in big-endian format, and converts it to an instance of the current type.</summary>
  /// <param name="source">The array from which the two's complement number should be read.</param>
  /// <param name="startIndex">The starting index from which the value should be read.</param>
  /// <param name="isUnsigned">`true` if `source` represents an unsigned two's complement number; otherwise, `false` to indicate it represents a signed two's complement number.</param>
  /// <exception cref="T:System.OverflowException">`source` is not representable by `TSelf`</exception>
  /// <returns>The value read from `source` starting at `startIndex`.</returns>
  public static TSelf ReadBigEndian(byte[] source, int startIndex, bool isUnsigned);

  /// <summary>Reads a two's complement number from a given span, in big-endian format, and converts it to an instance of the current type.</summary>
  /// <param name="source">The array from which the two's complement number should be read.</param>
  /// <param name="isUnsigned">`true` if `source` represents an unsigned two's complement number; otherwise, `false` to indicate it represents a signed two's complement number.</param>
  /// <exception cref="T:System.OverflowException">`source` is not representable by `TSelf`</exception>
  /// <returns>The value read from `source`.</returns>
  public static TSelf ReadBigEndian(ReadOnlySpan<byte> source, bool isUnsigned);

  /// <summary>Reads a two's complement number from a given array, in little-endian format, and converts it to an instance of the current type.</summary>
  /// <param name="source">The array from which the two's complement number should be read.</param>
  /// <param name="isUnsigned">`true` if `source` represents an unsigned two's complement number; otherwise, `false` to indicate it represents a signed two's complement number.</param>
  /// <exception cref="T:System.OverflowException">`source` is not representable by `TSelf`</exception>
  /// <returns>The value read from `source`.</returns>
  public static TSelf ReadLittleEndian(byte[] source, bool isUnsigned);

  /// <summary>Reads a two's complement number from a given array, in little-endian format, and converts it to an instance of the current type.</summary>
  /// <param name="source">The array from which the two's complement number should be read.</param>
  /// <param name="startIndex">The starting index from which the value should be read.</param>
  /// <param name="isUnsigned">`true` if `source` represents an unsigned two's complement number; otherwise, `false` to indicate it represents a signed two's complement number.</param>
  /// <exception cref="T:System.OverflowException">`source` is not representable by `TSelf`</exception>
  /// <returns>The value read from `source` starting at `startIndex`.</returns>
  public static TSelf ReadLittleEndian(byte[] source, int startIndex, bool isUnsigned);

  /// <summary>Reads a two's complement number from a given span, in little-endian format, and converts it to an instance of the current type.</summary>
  /// <param name="source">The array from which the two's complement number should be read.</param>
  /// <param name="isUnsigned">`true` if `source` represents an unsigned two's complement number; otherwise, `false` to indicate it represents a signed two's complement number.</param>
  /// <exception cref="T:System.OverflowException">`source` is not representable by `TSelf`</exception>
  /// <returns>The value read from `source`.</returns>
  public static TSelf ReadLittleEndian(ReadOnlySpan<byte> source, bool isUnsigned);

  /// <summary>Rotates a value left by a given amount.</summary>
  /// <param name="value">The value that is rotated left by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated left.</param>
  /// <returns>The result of rotating `value` left by `rotateAmount`.</returns>
  public static TSelf RotateLeft(TSelf value, int rotateAmount);

  /// <summary>Rotates a value right by a given amount.</summary>
  /// <param name="value">The value that is rotated right by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated right.</param>
  /// <returns>The result of rotating `value` right by `rotateAmount`.</returns>
  public static TSelf RotateRight(TSelf value, int rotateAmount);

  /// <summary>Computes the number of trailing zero bits in a value.</summary>
  /// <param name="value">The value whose trailing zero bits are to be counted.</param>
  /// <returns>The number of trailing zero bits in `value`.</returns>
  public static TSelf TrailingZeroCount(TSelf value);

  /// <summary>Tries to read a two's complement number from a span, in big-endian format, and convert it to an instance of the current type.</summary>
  /// <param name="source">The span from which the two's complement number should be read.</param>
  /// <param name="isUnsigned">`true` if `source` represents an unsigned two's complement number; otherwise, `false` to indicate it represents a signed two's complement number.</param>
  /// <param name="value">On return, contains the value read from `source` or `default` if a value could not be read.</param>
  /// <returns>`true` if the value was successfully read from `source`; otherwise, `false`.</returns>
  public static bool TryReadBigEndian(ReadOnlySpan<byte> source, bool isUnsigned, out TSelf value);

  /// <summary>Tries to read a two's complement number from a span, in little-endian format, and convert it to an instance of the current type.</summary>
  /// <param name="source">The span from which the two's complement number should be read.</param>
  /// <param name="isUnsigned">`true` if `source` represents an unsigned two's complement number; otherwise, `false` to indicate it represents a signed two's complement number.</param>
  /// <param name="value">On return, contains the value read from `source` or `default` if a value could not be read.</param>
  /// <returns>`true` if the value was successfully read from `source`; otherwise, `false`.</returns>
  public static bool TryReadLittleEndian(ReadOnlySpan<byte> source, bool isUnsigned, out TSelf value);

  /// <summary>Tries to write the current value, in big-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current value should be written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to `destination`.</param>
  /// <returns>`true` if the value was successfully written to `destination`; otherwise, `false`.</returns>
  public bool TryWriteBigEndian(Span<byte> destination, out int bytesWritten);

  /// <summary>Tries to write the current value, in little-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current value should be written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to `destination`.</param>
  /// <returns>`true` if the value was successfully written to `destination`; otherwise, `false`.</returns>
  public bool TryWriteLittleEndian(Span<byte> destination, out int bytesWritten);

  /// <summary>Writes the current value, in big-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current value should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteBigEndian(byte[] destination);

  /// <summary>Writes the current value, in big-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current value should be written.</param>
  /// <param name="startIndex">The starting index at which the value should be written.</param>
  /// <returns>The number of bytes written to `destination` starting at `startIndex`.</returns>
  public int WriteBigEndian(byte[] destination, int startIndex);

  /// <summary>Writes the current value, in big-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current value should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteBigEndian(Span<byte> destination);

  /// <summary>Writes the current value, in little-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current value should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteLittleEndian(byte[] destination);

  /// <summary>Writes the current value, in little-endian format, to a specified array starting at a specified index.</summary>
  /// <param name="destination">The array to which the current value should be written.</param>
  /// <param name="startIndex">The starting index at which the value should be written.</param>
  /// <returns>The number of bytes written to `destination` starting at `startIndex`.</returns>
  public int WriteLittleEndian(byte[] destination, int startIndex);

  /// <summary>Writes the current value, in little-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current value should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteLittleEndian(Span<byte> destination);
}
