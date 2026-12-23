using System.Text;

/// <summary>Throws `System.Text.EncoderFallbackException` when an input character cannot be converted to an encoded output byte sequence. This class cannot be inherited.</summary>
public class EncoderExceptionFallbackBuffer : EncoderFallbackBuffer {

  /// <summary>Gets the number of characters in the current `System.Text.EncoderExceptionFallbackBuffer` object that remain to be processed.</summary>
  /// <returns>The return value is always zero. A return value is defined, although it is unchanging, because this method implements an abstract method.</returns>
  public int Remaining { get; }

  /// <summary>Initializes a new instance of the `System.Text.EncoderExceptionFallbackBuffer` class.</summary>
  public EncoderExceptionFallbackBuffer();

  /// <summary>Throws an exception because the input character cannot be encoded. Parameters specify the value and index position of the surrogate pair in the input, and the nominal return value is not used.</summary>
  /// <param name="charUnknownHigh">The high surrogate of the input pair.</param>
  /// <param name="charUnknownLow">The low surrogate of the input pair.</param>
  /// <param name="index">The index position of the surrogate pair in the input buffer.</param>
  /// <exception cref="T:System.Text.EncoderFallbackException">The character represented by `charUnknownHigh` and `charUnknownLow` cannot be encoded.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Either `charUnknownHigh` or `charUnknownLow` is invalid. `charUnknownHigh` is not between U+D800 and U+DBFF, inclusive, or `charUnknownLow` is not between U+DC00 and U+DFFF, inclusive.</exception>
  /// <returns>None. No value is returned because the `System.Text.EncoderExceptionFallbackBuffer.Fallback(System.Char,System.Char,System.Int32)` method always throws an exception.</returns>
  public bool Fallback(char charUnknownHigh, char charUnknownLow, int index);

  /// <summary>Throws an exception because the input character cannot be encoded. Parameters specify the value and index position of the character that cannot be converted.</summary>
  /// <param name="charUnknown">An input character.</param>
  /// <param name="index">The index position of the character in the input buffer.</param>
  /// <exception cref="T:System.Text.EncoderFallbackException">`charUnknown` cannot be encoded. This method always throws an exception that reports the value of the `charUnknown` and `index` parameters.</exception>
  /// <returns>None. No value is returned because the `System.Text.EncoderExceptionFallbackBuffer.Fallback(System.Char,System.Int32)` method always throws an exception.</returns>
  public bool Fallback(char charUnknown, int index);

  /// <summary>Retrieves the next character in the exception fallback buffer.</summary>
  /// <returns>The return value is always the Unicode character, NULL (U+0000). A return value is defined, although it is unchanging, because this method implements an abstract method.</returns>
  public char GetNextChar();

  /// <summary>Causes the next call to the `System.Text.EncoderExceptionFallbackBuffer.GetNextChar` method to access the exception data buffer character position that is prior to the current position.</summary>
  /// <returns>The return value is always `false`. A return value is defined, although it is unchanging, because this method implements an abstract method.</returns>
  public bool MovePrevious();
}
