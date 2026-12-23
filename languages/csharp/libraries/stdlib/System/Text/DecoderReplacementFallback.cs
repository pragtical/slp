using System.Text;

/// <summary>Provides a failure-handling mechanism, called a fallback, for an encoded input byte sequence that cannot be converted to an output character. The fallback emits a user-specified replacement string instead of a decoded input byte sequence. This class cannot be inherited.</summary>
public class DecoderReplacementFallback : DecoderFallback {

  /// <summary>Gets the replacement string that is the value of the `System.Text.DecoderReplacementFallback` object.</summary>
  /// <returns>A substitute string that is emitted in place of an input byte sequence that cannot be decoded.</returns>
  public string DefaultString { get; }

  /// <summary>Gets the number of characters in the replacement string for the `System.Text.DecoderReplacementFallback` object.</summary>
  /// <returns>The number of characters in the string that is emitted in place of a byte sequence that cannot be decoded, that is, the length of the string returned by the `System.Text.DecoderReplacementFallback.DefaultString` property.</returns>
  public int MaxCharCount { get; }

  /// <summary>Initializes a new instance of the `System.Text.DecoderReplacementFallback` class.</summary>
  public DecoderReplacementFallback();

  /// <summary>Initializes a new instance of the `System.Text.DecoderReplacementFallback` class using a specified replacement string.</summary>
  /// <param name="replacement">A string that is emitted in a decoding operation in place of an input byte sequence that cannot be decoded.</param>
  /// <exception cref="T:System.ArgumentNullException">`replacement` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`replacement` contains an invalid surrogate pair. In other words, the surrogate pair does not consist of one high surrogate component followed by one low surrogate component.</exception>
  public DecoderReplacementFallback(string replacement);

  /// <summary>Creates a `System.Text.DecoderFallbackBuffer` object that is initialized with the replacement string of this `System.Text.DecoderReplacementFallback` object.</summary>
  /// <returns>A `System.Text.DecoderFallbackBuffer` object that specifies a string to use instead of the original decoding operation input.</returns>
  public DecoderFallbackBuffer CreateFallbackBuffer();

  /// <summary>Indicates whether the value of a specified object is equal to the `System.Text.DecoderReplacementFallback` object.</summary>
  /// <param name="value">A `System.Text.DecoderReplacementFallback` object.</param>
  /// <returns>`true` if `value` is a `System.Text.DecoderReplacementFallback` object having a `System.Text.DecoderReplacementFallback.DefaultString` property that is equal to the `System.Text.DecoderReplacementFallback.DefaultString` property of the current `System.Text.DecoderReplacementFallback` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Retrieves the hash code for the value of the `System.Text.DecoderReplacementFallback` object.</summary>
  /// <returns>The hash code of the value of the object.</returns>
  public int GetHashCode();
}
