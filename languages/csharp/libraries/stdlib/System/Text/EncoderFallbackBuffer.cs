using System.Text;

/// <summary>Provides a buffer that allows a fallback handler to return an alternate string to an encoder when it cannot encode an input character.</summary>
public class EncoderFallbackBuffer {

  /// <summary>When overridden in a derived class, gets the number of characters in the current `System.Text.EncoderFallbackBuffer` object that remain to be processed.</summary>
  /// <returns>The number of characters in the current fallback buffer that have not yet been processed.</returns>
  public int Remaining { get; }

  /// <summary>When overridden in a derived class, prepares the fallback buffer to handle the specified surrogate pair.</summary>
  /// <param name="charUnknownHigh">The high surrogate of the input pair.</param>
  /// <param name="charUnknownLow">The low surrogate of the input pair.</param>
  /// <param name="index">The index position of the surrogate pair in the input buffer.</param>
  /// <returns>`true` if the fallback buffer can process `charUnknownHigh` and `charUnknownLow`; `false` if the fallback buffer ignores the surrogate pair.</returns>
  public bool Fallback(char charUnknownHigh, char charUnknownLow, int index);

  /// <summary>When overridden in a derived class, prepares the fallback buffer to handle the specified input character.</summary>
  /// <param name="charUnknown">An input character.</param>
  /// <param name="index">The index position of the character in the input buffer.</param>
  /// <returns>`true` if the fallback buffer can process `charUnknown`; `false` if the fallback buffer ignores `charUnknown`.</returns>
  public bool Fallback(char charUnknown, int index);

  /// <summary>When overridden in a derived class, retrieves the next character in the fallback buffer.</summary>
  /// <returns>The next character in the fallback buffer.</returns>
  public char GetNextChar();

  /// <summary>When overridden in a derived class, causes the next call to the `System.Text.EncoderFallbackBuffer.GetNextChar` method to access the data buffer character position that is prior to the current character position.</summary>
  /// <returns>`true` if the `System.Text.EncoderFallbackBuffer.MovePrevious` operation was successful; otherwise, `false`.</returns>
  public bool MovePrevious();

  /// <summary>Initializes all data and state information pertaining to this fallback buffer.</summary>
  public void Reset();
}
