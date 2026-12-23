using System.Text;

/// <summary>Represents a substitute output string that is emitted when the original input byte sequence cannot be decoded. This class cannot be inherited.</summary>
public class DecoderReplacementFallbackBuffer : DecoderFallbackBuffer {

  /// <summary>Gets the number of characters in the replacement fallback buffer that remain to be processed.</summary>
  /// <returns>The number of characters in the replacement fallback buffer that have not yet been processed.</returns>
  public int Remaining { get; }

  /// <summary>Initializes a new instance of the `System.Text.DecoderReplacementFallbackBuffer` class using the value of a `System.Text.DecoderReplacementFallback` object.</summary>
  /// <param name="fallback">A `System.Text.DecoderReplacementFallback` object that contains a replacement string.</param>
  public DecoderReplacementFallbackBuffer(DecoderReplacementFallback fallback);

  /// <summary>Prepares the replacement fallback buffer to use the current replacement string.</summary>
  /// <param name="bytesUnknown">An input byte sequence. This parameter is ignored unless an exception is thrown.</param>
  /// <param name="index">The index position of the byte in `bytesUnknown`. This parameter is ignored in this operation.</param>
  /// <exception cref="T:System.ArgumentException">This method is called again before the `System.Text.DecoderReplacementFallbackBuffer.GetNextChar` method has read all the characters in the replacement fallback buffer.</exception>
  /// <returns>`true` if the replacement string is not empty; `false` if the replacement string is empty.</returns>
  public bool Fallback(byte[] bytesUnknown, int index);

  /// <summary>Retrieves the next character in the replacement fallback buffer.</summary>
  /// <returns>The next character in the replacement fallback buffer.</returns>
  public char GetNextChar();

  /// <summary>Causes the next call to `System.Text.DecoderReplacementFallbackBuffer.GetNextChar` to access the character position in the replacement fallback buffer prior to the current character position.</summary>
  /// <returns>`true` if the `System.Text.DecoderReplacementFallbackBuffer.MovePrevious` operation was successful; otherwise, `false`.</returns>
  public bool MovePrevious();

  /// <summary>Initializes all internal state information and data in the `System.Text.DecoderReplacementFallbackBuffer` object.</summary>
  public void Reset();
}
