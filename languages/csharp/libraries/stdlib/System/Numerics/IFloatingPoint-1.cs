using System.Numerics;

/// <summary>Defines a floating-point type.</summary>
public interface IFloatingPoint<TSelf> {

  /// <summary>Computes the ceiling of a value.</summary>
  /// <param name="x">The value whose ceiling is to be computed.</param>
  /// <returns>The ceiling of `x`.</returns>
  public static TSelf Ceiling(TSelf x);

  /// <summary>Converts a value to a specified integer type using saturation on overflow</summary>
  /// <param name="value">The value to be converted.</param>
  /// <returns>An instance of `TInteger` created from `value`.</returns>
  public static TInteger ConvertToInteger<TInteger>(TSelf value);

  /// <summary>Converts a value to a specified integer type using platform specific behavior on overflow.</summary>
  /// <param name="value">The value to be converted.</param>
  /// <returns>An instance of `TInteger` created from `value`.</returns>
  public static TInteger ConvertToIntegerNative<TInteger>(TSelf value);

  /// <summary>Computes the floor of a value.</summary>
  /// <param name="x">The value whose floor is to be computed.</param>
  /// <returns>The floor of `x`.</returns>
  public static TSelf Floor(TSelf x);

  /// <summary>Gets the number of bytes that will be written as part of `System.Numerics.IFloatingPoint.TryWriteExponentLittleEndian(System.Span{System.Byte},System.Int32@)`.</summary>
  /// <returns>The number of bytes that will be written as part of `System.Numerics.IFloatingPoint.TryWriteExponentLittleEndian(System.Span{System.Byte},System.Int32@)`.</returns>
  public int GetExponentByteCount();

  /// <summary>Gets the length, in bits, of the shortest two's complement representation of the current exponent.</summary>
  /// <returns>The length, in bits, of the shortest two's complement representation of the current exponent.</returns>
  public int GetExponentShortestBitLength();

  /// <summary>Gets the length, in bits, of the current significand.</summary>
  /// <returns>The length, in bits, of the current significand.</returns>
  public int GetSignificandBitLength();

  /// <summary>Gets the number of bytes that will be written as part of `System.Numerics.IFloatingPoint.TryWriteSignificandLittleEndian(System.Span{System.Byte},System.Int32@)`.</summary>
  /// <returns>The number of bytes that will be written as part of `System.Numerics.IFloatingPoint.TryWriteSignificandLittleEndian(System.Span{System.Byte},System.Int32@)`.</returns>
  public int GetSignificandByteCount();

  /// <summary>Rounds a value to the nearest integer using the default rounding mode (`System.MidpointRounding.ToEven`).</summary>
  /// <param name="x">The value to round.</param>
  /// <returns>The result of rounding `x` to the nearest integer using the default rounding mode.</returns>
  public static TSelf Round(TSelf x);

  /// <summary>Rounds a value to a specified number of fractional-digits using the default rounding mode (`System.MidpointRounding.ToEven`).</summary>
  /// <param name="x">The value to round.</param>
  /// <param name="digits">The number of fractional digits to which `x` should be rounded.</param>
  /// <returns>The result of rounding `x` to `digits` fractional-digits using the default rounding mode.</returns>
  public static TSelf Round(TSelf x, int digits);

  /// <summary>Rounds a value to a specified number of fractional digits using the specified rounding mode.</summary>
  /// <param name="x">The value to round.</param>
  /// <param name="digits">The number of fractional digits to which `x` should be rounded.</param>
  /// <param name="mode">The mode under which `x` should be rounded.</param>
  /// <returns>The result of rounding `x` to `digits` fractional-digits using `mode`.</returns>
  public static TSelf Round(TSelf x, int digits, MidpointRounding mode);

  /// <summary>Rounds a value to the nearest integer using the specified rounding mode.</summary>
  /// <param name="x">The value to round.</param>
  /// <param name="mode">The mode under which `x` should be rounded.</param>
  /// <returns>The result of rounding `x` to the nearest integer using `mode`.</returns>
  public static TSelf Round(TSelf x, MidpointRounding mode);

  /// <summary>Truncates a value.</summary>
  /// <param name="x">The value to truncate.</param>
  /// <returns>The truncation of `x`.</returns>
  public static TSelf Truncate(TSelf x);

  /// <summary>Tries to write the current exponent, in big-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current exponent should be written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to `destination`.</param>
  /// <returns>`true` if the exponent was succesfully written to `destination`; otherwise, `false`.</returns>
  public bool TryWriteExponentBigEndian(Span<byte> destination, out int bytesWritten);

  /// <summary>Tries to write the current exponent, in little-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current exponent should be written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to `destination`.</param>
  /// <returns>`true` if the exponent was succesfully written to `destination`; otherwise, `false`.</returns>
  public bool TryWriteExponentLittleEndian(Span<byte> destination, out int bytesWritten);

  /// <summary>Tries to write the current significand, in big-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current significand should be written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to `destination`.</param>
  /// <returns>`true` if the significand was succesfully written to `destination`; otherwise, `false`.</returns>
  public bool TryWriteSignificandBigEndian(Span<byte> destination, out int bytesWritten);

  /// <summary>Tries to write the current significand, in little-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current significand should be written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to `destination`.</param>
  /// <returns>`true` if the significand was succesfully written to `destination`; otherwise, `false`.</returns>
  public bool TryWriteSignificandLittleEndian(Span<byte> destination, out int bytesWritten);

  /// <summary>Writes the current exponent, in big-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current exponent should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteExponentBigEndian(byte[] destination);

  /// <summary>Writes the current exponent, in big-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current exponent should be written.</param>
  /// <param name="startIndex">The starting index at which the exponent should be written.</param>
  /// <returns>The number of bytes written to `destination` starting at `startIndex`.</returns>
  public int WriteExponentBigEndian(byte[] destination, int startIndex);

  /// <summary>Writes the current exponent, in big-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current exponent should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteExponentBigEndian(Span<byte> destination);

  /// <summary>Writes the current exponent, in little-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current exponent should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteExponentLittleEndian(byte[] destination);

  /// <summary>Writes the current exponent, in little-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current exponent should be written.</param>
  /// <param name="startIndex">The starting index at which the exponent should be written.</param>
  /// <returns>The number of bytes written to `destination` starting at `startIndex`.</returns>
  public int WriteExponentLittleEndian(byte[] destination, int startIndex);

  /// <summary>Writes the current exponent, in little-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current exponent should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteExponentLittleEndian(Span<byte> destination);

  /// <summary>Writes the current significand, in big-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current significand should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteSignificandBigEndian(byte[] destination);

  /// <summary>Writes the current significand, in big-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current significand should be written.</param>
  /// <param name="startIndex">The starting index at which the significand should be written.</param>
  /// <returns>The number of bytes written to `destination` starting at `startIndex`.</returns>
  public int WriteSignificandBigEndian(byte[] destination, int startIndex);

  /// <summary>Writes the current significand, in big-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current significand should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteSignificandBigEndian(Span<byte> destination);

  /// <summary>Writes the current significand, in little-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current significand should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteSignificandLittleEndian(byte[] destination);

  /// <summary>Writes the current significand, in little-endian format, to a given array.</summary>
  /// <param name="destination">The array to which the current significand should be written.</param>
  /// <param name="startIndex">The starting index at which the significand should be written.</param>
  /// <returns>The number of bytes written to `destination` starting at `startIndex`.</returns>
  public int WriteSignificandLittleEndian(byte[] destination, int startIndex);

  /// <summary>Writes the current significand, in little-endian format, to a given span.</summary>
  /// <param name="destination">The span to which the current significand should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int WriteSignificandLittleEndian(Span<byte> destination);
}
