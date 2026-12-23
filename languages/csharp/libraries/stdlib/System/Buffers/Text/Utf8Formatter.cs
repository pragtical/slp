using System.Buffers.Text;

/// <summary>Provides static methods to format common data types as Utf8 strings.</summary>
public class Utf8Formatter {

  /// <summary>Formats a `System.Boolean` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(bool value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.Byte` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(byte value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.DateTime` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(DateTime value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.DateTimeOffset` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(DateTimeOffset value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.Decimal` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(decimal value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.Double` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(double value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.Guid` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(Guid value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats an `System.Int16` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(short value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats an `System.Int32` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(int value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats an `System.Int64` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(long value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats an `System.SByte` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(sbyte value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.Single` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(float value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.TimeSpan` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(TimeSpan value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.UInt16` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(ushort value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.UInt32` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(uint value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);

  /// <summary>Formats a `System.UInt64` as a UTF8 string.</summary>
  /// <param name="value">The value to format.</param>
  /// <param name="destination">The buffer to write the UTF8-formatted value to.</param>
  /// <param name="bytesWritten">When the method returns, contains the length of the formatted text in bytes.</param>
  /// <param name="format">The standard format to use.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` if `destination` is too small.</returns>
  public static bool TryFormat(ulong value, Span<byte> destination, out int bytesWritten, StandardFormat format = default);
}
