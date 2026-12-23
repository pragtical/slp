using System.Text;

/// <summary>Provides a failure-handling mechanism, called a fallback, for an encoded input byte sequence that cannot be converted to an input character. The fallback throws an exception instead of decoding the input byte sequence. This class cannot be inherited.</summary>
public class DecoderExceptionFallback : DecoderFallback {

  /// <summary>Gets the maximum number of characters this instance can return.</summary>
  /// <returns>The return value is always zero.</returns>
  public int MaxCharCount { get; }

  /// <summary>Initializes a new instance of the `System.Text.DecoderExceptionFallback` class.</summary>
  public DecoderExceptionFallback();

  /// <summary>Returns a decoder fallback buffer that throws an exception if it cannot convert a sequence of bytes to a character.</summary>
  /// <returns>A decoder fallback buffer that throws an exception when it cannot decode a byte sequence.</returns>
  public DecoderFallbackBuffer CreateFallbackBuffer();

  /// <summary>Indicates whether the current `System.Text.DecoderExceptionFallback` object and a specified object are equal.</summary>
  /// <param name="value">An object that derives from the `System.Text.DecoderExceptionFallback` class.</param>
  /// <returns>`true` if `value` is not `null` and is a `System.Text.DecoderExceptionFallback` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Retrieves the hash code for this instance.</summary>
  /// <returns>The return value is always the same arbitrary value, and has no special significance.</returns>
  public int GetHashCode();
}
