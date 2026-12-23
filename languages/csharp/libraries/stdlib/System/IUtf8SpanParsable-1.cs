using System;

/// <summary>Defines a mechanism for parsing a span of UTF-8 characters to a value.</summary>
public interface IUtf8SpanParsable<TSelf> {

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <exception cref="T:System.FormatException">`utf8Text` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`utf8Text` is not representable by `TSelf`.</exception>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static TSelf Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out TSelf result);
}
