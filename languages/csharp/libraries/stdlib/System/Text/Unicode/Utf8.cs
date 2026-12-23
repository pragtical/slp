using System.Text.Unicode;

/// <summary>Provides static methods that convert chunked data between UTF-8 and UTF-16 encodings.</summary>
public class Utf8 {

  /// <summary>Converts a UTF-16 character span to a UTF-8 encoded byte span.</summary>
  /// <param name="source">A UTF-16 encoded read-only character span.</param>
  /// <param name="destination">A UTF-8 encoded byte span.</param>
  /// <param name="charsRead">When the method returns, the number of characters read from `source`.</param>
  /// <param name="bytesWritten">When the method returns, the number of bytes written to `destination`.</param>
  /// <param name="replaceInvalidSequences">`true` to replace invalid UTF-16 sequences in `source` with U+FFFD; `false` to return `System.Buffers.OperationStatus.InvalidData` if invalid characters are found in `source`.</param>
  /// <param name="isFinalBlock">`true` if the method should not return `System.Buffers.OperationStatus.NeedMoreData`; otherwise, `false`.</param>
  /// <returns>A value that indicates that status of the conversion.</returns>
  public static OperationStatus FromUtf16(ReadOnlySpan<char> source, Span<byte> destination, out int charsRead, out int bytesWritten, bool replaceInvalidSequences = true, bool isFinalBlock = true);

  /// <summary>Call `Utf8.IndexOfInvalidSubsequence(value)` to obtain a `int` value.</summary>
  public static int IndexOfInvalidSubsequence(ReadOnlySpan<byte> value);

  /// <summary>Validates that the value is well-formed UTF-8.</summary>
  /// <param name="value">The `System.ReadOnlySpan` string.</param>
  /// <returns>`true` if value is well-formed UTF-8, `false` otherwise.</returns>
  public static bool IsValid(ReadOnlySpan<byte> value);

  /// <summary>Converts a UTF-8 encoded read-only byte span to a UTF-16 encoded character span.</summary>
  /// <param name="source">A UTF-8 encoded read-only byte span.</param>
  /// <param name="destination">A UTF-16 encoded character span.</param>
  /// <param name="bytesRead">When the method returns, the number of bytes read from `source`.</param>
  /// <param name="charsWritten">When the method returns, the number of characters written to `destination`.</param>
  /// <param name="replaceInvalidSequences">`true` to replace invalid UTF-8 sequences in `source` with U+FFFD; `false` to return `System.Buffers.OperationStatus.InvalidData` if invalid characters are found in `source`.</param>
  /// <param name="isFinalBlock">`true` if the method should not return `System.Buffers.OperationStatus.NeedMoreData`; otherwise, `false`.</param>
  /// <returns>A value that indicates the status of the conversion.</returns>
  public static OperationStatus ToUtf16(ReadOnlySpan<byte> source, Span<char> destination, out int bytesRead, out int charsWritten, bool replaceInvalidSequences = true, bool isFinalBlock = true);

  /// <summary>Writes the specified interpolated string to the UTF-8 byte span.</summary>
  /// <param name="destination">The span to which the interpolated string should be formatted.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="handler">The interpolated string.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of characters written to the span.</param>
  /// <returns>`true` if the entire interpolated string could be formatted successfully; otherwise, `false`.</returns>
  public static bool TryWrite(Span<byte> destination, IFormatProvider provider, ref TryWriteInterpolatedStringHandler handler, out int bytesWritten);

  /// <summary>Writes the specified interpolated string to the UTF-8 byte span.</summary>
  /// <param name="destination">The span to which the interpolated string should be formatted.</param>
  /// <param name="handler">The interpolated string.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of characters written to the span.</param>
  /// <returns>`true` if the entire interpolated string could be formatted successfully; otherwise, `false`.</returns>
  public static bool TryWrite(Span<byte> destination, ref TryWriteInterpolatedStringHandler handler, out int bytesWritten);

  /// <summary>Provides a handler used by the language compiler to format interpolated strings into UTF-8 byte spans.</summary>
  public struct TryWriteInterpolatedStringHandler {

    /// <summary>Creates a handler used to write an interpolated string into a UTF-8 `System.Span`.</summary>
    /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
    /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
    /// <param name="destination">The destination buffer.</param>
    /// <param name="shouldAppend">When this method returns, contains `true` if the destination might be long enough to support the formatting, or `false` if it isn't.</param>
    public TryWriteInterpolatedStringHandler(int literalLength, int formattedCount, Span<byte> destination, out bool shouldAppend);

    /// <summary>Creates a handler used to write an interpolated string into a UTF-8 `System.Span`.</summary>
    /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
    /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
    /// <param name="destination">The destination buffer.</param>
    /// <param name="provider">An object that supplies culture-specific formatting information.</param>
    /// <param name="shouldAppend">When this method returns, contains `true` if the destination might be long enough to support the formatting, or `false` if it isn't.</param>
    public TryWriteInterpolatedStringHandler(int literalLength, int formattedCount, Span<byte> destination, IFormatProvider provider, out bool shouldAppend);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public bool AppendFormatted(object value, int alignment = 0, string format = default);

    /// <summary>Writes the specified span of UTF-8 bytes to the handler.</summary>
    /// <param name="utf8Value">The span to write.</param>
    public bool AppendFormatted(ReadOnlySpan<byte> utf8Value);

    /// <summary>Writes the specified span of UTF-8 bytes to the handler.</summary>
    /// <param name="utf8Value">The span to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public bool AppendFormatted(ReadOnlySpan<byte> utf8Value, int alignment = 0, string format = default);

    /// <summary>Writes the specified character span to the handler.</summary>
    /// <param name="value">The span to write.</param>
    public bool AppendFormatted(ReadOnlySpan<char> value);

    /// <summary>Writes the specified string of chars to the handler.</summary>
    /// <param name="value">The span to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public bool AppendFormatted(ReadOnlySpan<char> value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    public bool AppendFormatted(string value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public bool AppendFormatted(string value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    public bool AppendFormatted<T>(T value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    public bool AppendFormatted<T>(T value, int alignment);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public bool AppendFormatted<T>(T value, int alignment, string format);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="format">The format string.</param>
    public bool AppendFormatted<T>(T value, string format);

    /// <summary>Writes the specified string to the handler.</summary>
    /// <param name="value">The string to write.</param>
    /// <returns>`true` if the value could be formatted to the span; otherwise, `false`.</returns>
    public bool AppendLiteral(string value);
  }
}
