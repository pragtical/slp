using System.Text;

/// <summary>Provides a failure-handling mechanism, called a fallback, for an input character that cannot be converted to an encoded output byte sequence.</summary>
public class EncoderFallback {

  /// <summary>Gets an object that throws an exception when an input character cannot be encoded.</summary>
  /// <returns>A type derived from the `System.Text.EncoderFallback` class. The default value is a `System.Text.EncoderExceptionFallback` object.</returns>
  public static EncoderFallback ExceptionFallback { get; }

  /// <summary>When overridden in a derived class, gets the maximum number of characters the current `System.Text.EncoderFallback` object can return.</summary>
  /// <returns>The maximum number of characters the current `System.Text.EncoderFallback` object can return.</returns>
  public int MaxCharCount { get; }

  /// <summary>Gets an object that outputs a substitute string in place of an input character that cannot be encoded.</summary>
  /// <returns>A type derived from the `System.Text.EncoderFallback` class. The default value is a `System.Text.EncoderReplacementFallback` object that replaces unknown input characters with the QUESTION MARK character ("?", U+003F).</returns>
  public static EncoderFallback ReplacementFallback { get; }

  /// <summary>When overridden in a derived class, initializes a new instance of the `System.Text.EncoderFallbackBuffer` class.</summary>
  /// <returns>An object that provides a fallback buffer for an encoder.</returns>
  public EncoderFallbackBuffer CreateFallbackBuffer();
}
