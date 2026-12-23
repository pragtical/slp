using System.Runtime.CompilerServices;

/// <summary>Provides a handler used by the language compiler to process interpolated strings into `System.String` instances.</summary>
public struct DefaultInterpolatedStringHandler {

  /// <summary>Gets a span of the characters appended to the handler.</summary>
  public ReadOnlySpan<char> Text { get; }

  /// <summary>Creates a handler used to translate an interpolated string into a `System.String`.</summary>
  /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
  /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
  public DefaultInterpolatedStringHandler(int literalLength, int formattedCount);

  /// <summary>Creates a handler used to translate an interpolated string into a `System.String`.</summary>
  /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
  /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  public DefaultInterpolatedStringHandler(int literalLength, int formattedCount, IFormatProvider provider);

  /// <summary>Creates a handler used to translate an interpolated string into a `System.String`.</summary>
  /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
  /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="initialBuffer">A buffer temporarily transferred to the handler for use as part of its formatting. Contents may be overwritten.</param>
  public DefaultInterpolatedStringHandler(int literalLength, int formattedCount, IFormatProvider provider, Span<char> initialBuffer);

  /// <summary>Writes the specified value to the handler.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
  /// <param name="format">The format string.</param>
  public void AppendFormatted(object value, int alignment = 0, string format = default);

  /// <summary>Writes the specified character span to the handler.</summary>
  /// <param name="value">The span to write.</param>
  public void AppendFormatted(ReadOnlySpan<char> value);

  /// <summary>Writes the specified string of chars to the handler.</summary>
  /// <param name="value">The span to write.</param>
  /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
  /// <param name="format">The format string.</param>
  public void AppendFormatted(ReadOnlySpan<char> value, int alignment = 0, string format = default);

  /// <summary>Writes the specified value to the handler.</summary>
  /// <param name="value">The value to write.</param>
  public void AppendFormatted(string value);

  /// <summary>Writes the specified value to the handler.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
  /// <param name="format">The format string.</param>
  public void AppendFormatted(string value, int alignment = 0, string format = default);

  /// <summary>Writes the specified value to the handler.</summary>
  /// <param name="value">The value to write.</param>
  public void AppendFormatted<T>(T value);

  /// <summary>Writes the specified value to the handler.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
  public void AppendFormatted<T>(T value, int alignment);

  /// <summary>Writes the specified value to the handler.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
  /// <param name="format">The format string.</param>
  public void AppendFormatted<T>(T value, int alignment, string format);

  /// <summary>Writes the specified value to the handler.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="format">The format string.</param>
  public void AppendFormatted<T>(T value, string format);

  /// <summary>Writes the specified string to the handler.</summary>
  /// <param name="value">The string to write.</param>
  public void AppendLiteral(string value);

  /// <summary>Clears the handler.</summary>
  public void Clear();

  /// <summary>Gets the built `System.String`.</summary>
  /// <returns>The built string.</returns>
  public string ToString();

  /// <summary>Gets the built `System.String` and clears the handler.</summary>
  /// <returns>The built string.</returns>
  public string ToStringAndClear();
}
