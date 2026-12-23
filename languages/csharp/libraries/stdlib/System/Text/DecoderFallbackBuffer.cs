using System.Text;

/// <summary>Provides a buffer that allows a fallback handler to return an alternate string to a decoder when it cannot decode an input byte sequence.</summary>
public class DecoderFallbackBuffer {

  /// <summary>When overridden in a derived class, gets the number of characters in the current `System.Text.DecoderFallbackBuffer` object that remain to be processed.</summary>
  /// <returns>The number of characters in the current fallback buffer that have not yet been processed.</returns>
  public int Remaining { get; }

  /// <summary>When overridden in a derived class, prepares the fallback buffer to handle the specified input byte sequence.</summary>
  /// <param name="bytesUnknown">An input array of bytes.</param>
  /// <param name="index">The index position of a byte in `bytesUnknown`.</param>
  /// <returns>`true` if the fallback buffer can process `bytesUnknown`; `false` if the fallback buffer ignores `bytesUnknown`.</returns>
  public bool Fallback(byte[] bytesUnknown, int index);

  /// <summary>When overridden in a derived class, retrieves the next character in the fallback buffer.</summary>
  /// <returns>The next character in the fallback buffer.</returns>
  public char GetNextChar();

  /// <summary>When overridden in a derived class, causes the next call to the `System.Text.DecoderFallbackBuffer.GetNextChar` method to access the data buffer character position that is prior to the current character position.</summary>
  /// <returns>`true` if the `System.Text.DecoderFallbackBuffer.MovePrevious` operation was successful; otherwise, `false`.</returns>
  public bool MovePrevious();

  /// <summary>Initializes all data and state information pertaining to this fallback buffer.</summary>
  public void Reset();
}
