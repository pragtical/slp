using System.Text;

/// <summary>Provides a failure-handling mechanism, called a fallback, for an input character that cannot be converted to an output byte sequence. The fallback throws an exception if an input character cannot be converted to an output byte sequence. This class cannot be inherited.</summary>
public class EncoderExceptionFallback : EncoderFallback {

  /// <summary>Gets the maximum number of characters this instance can return.</summary>
  /// <returns>The return value is always zero.</returns>
  public int MaxCharCount { get; }

  /// <summary>Initializes a new instance of the `System.Text.EncoderExceptionFallback` class.</summary>
  public EncoderExceptionFallback();

  /// <summary>Returns an encoder fallback buffer that throws an exception if it cannot convert a character sequence to a byte sequence.</summary>
  /// <returns>An encoder fallback buffer that throws an exception when it cannot encode a character sequence.</returns>
  public EncoderFallbackBuffer CreateFallbackBuffer();

  /// <summary>Indicates whether the current `System.Text.EncoderExceptionFallback` object and a specified object are equal.</summary>
  /// <param name="value">An object that derives from the `System.Text.EncoderExceptionFallback` class.</param>
  /// <returns>`true` if `value` is not `null` (`Nothing` in Visual Basic .NET) and is a `System.Text.EncoderExceptionFallback` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Retrieves the hash code for this instance.</summary>
  /// <returns>The return value is always the same arbitrary value, and has no special significance.</returns>
  public int GetHashCode();
}
