using System.Text;

/// <summary>Provides a failure-handling mechanism, called a fallback, for an encoded input byte sequence that cannot be converted to an output character.</summary>
public class DecoderFallback {

  /// <summary>Gets an object that throws an exception when an input byte sequence cannot be decoded.</summary>
  /// <returns>A type derived from the `System.Text.DecoderFallback` class. The default value is a `System.Text.DecoderExceptionFallback` object.</returns>
  public static DecoderFallback ExceptionFallback { get; }

  /// <summary>When overridden in a derived class, gets the maximum number of characters the current `System.Text.DecoderFallback` object can return.</summary>
  /// <returns>The maximum number of characters the current `System.Text.DecoderFallback` object can return.</returns>
  public int MaxCharCount { get; }

  /// <summary>Gets an object that outputs a substitute string in place of an input byte sequence that cannot be decoded.</summary>
  /// <returns>A type derived from the `System.Text.DecoderFallback` class. The default value is a `System.Text.DecoderReplacementFallback` object that emits the QUESTION MARK character ("?", U+003F) in place of unknown byte sequences.</returns>
  public static DecoderFallback ReplacementFallback { get; }

  /// <summary>When overridden in a derived class, initializes a new instance of the `System.Text.DecoderFallbackBuffer` class.</summary>
  /// <returns>An object that provides a fallback buffer for a decoder.</returns>
  public DecoderFallbackBuffer CreateFallbackBuffer();
}
