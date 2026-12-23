using System.Text;

/// <summary>Throws `System.Text.DecoderFallbackException` when an encoded input byte sequence cannot be converted to a decoded output character. This class cannot be inherited.</summary>
public class DecoderExceptionFallbackBuffer : DecoderFallbackBuffer {

  /// <summary>Gets the number of characters in the current `System.Text.DecoderExceptionFallbackBuffer` object that remain to be processed.</summary>
  /// <returns>The return value is always zero. A return value is defined, although it is unchanging, because this method implements an abstract method.</returns>
  public int Remaining { get; }

  /// <summary>Initializes a new instance of the `System.Text.DecoderExceptionFallbackBuffer` class.</summary>
  public DecoderExceptionFallbackBuffer();

  /// <summary>Throws `System.Text.DecoderFallbackException` when the input byte sequence cannot be decoded. The nominal return value is not used.</summary>
  /// <param name="bytesUnknown">An input array of bytes.</param>
  /// <param name="index">The index position of a byte in the input.</param>
  /// <exception cref="T:System.Text.DecoderFallbackException">This method always throws an exception that reports the value and index position of the input byte that cannot be decoded.</exception>
  /// <returns>None. No value is returned because the `System.Text.DecoderExceptionFallbackBuffer.Fallback(System.Byte[],System.Int32)` method always throws an exception. The nominal return value is `true`. A return value is defined, although it is unchanging, because this method implements an abstract method.</returns>
  public bool Fallback(byte[] bytesUnknown, int index);

  /// <summary>Retrieves the next character in the exception data buffer.</summary>
  /// <returns>The return value is always the Unicode character NULL (U+0000). A return value is defined, although it is unchanging, because this method implements an abstract method.</returns>
  public char GetNextChar();

  /// <summary>Causes the next call to `System.Text.DecoderExceptionFallbackBuffer.GetNextChar` to access the exception data buffer character position that is prior to the current position.</summary>
  /// <returns>The return value is always `false`. A return value is defined, although it is unchanging, because this method implements an abstract method.</returns>
  public bool MovePrevious();
}
