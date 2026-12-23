using System.Text;

/// <summary>Provides a failure handling mechanism, called a fallback, for an input character that cannot be converted to an output byte sequence. The fallback uses a user-specified replacement string instead of the original input character. This class cannot be inherited.</summary>
public class EncoderReplacementFallback : EncoderFallback {

  /// <summary>Gets the replacement string that is the value of the `System.Text.EncoderReplacementFallback` object.</summary>
  /// <returns>A substitute string that is used in place of an input character that cannot be encoded.</returns>
  public string DefaultString { get; }

  /// <summary>Gets the number of characters in the replacement string for the `System.Text.EncoderReplacementFallback` object.</summary>
  /// <returns>The number of characters in the string used in place of an input character that cannot be encoded.</returns>
  public int MaxCharCount { get; }

  /// <summary>Initializes a new instance of the `System.Text.EncoderReplacementFallback` class.</summary>
  public EncoderReplacementFallback();

  /// <summary>Initializes a new instance of the `System.Text.EncoderReplacementFallback` class using a specified replacement string.</summary>
  /// <param name="replacement">A string that is converted in an encoding operation in place of an input character that cannot be encoded.</param>
  /// <exception cref="T:System.ArgumentNullException">`replacement` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`replacement` contains an invalid surrogate pair. In other words, the surrogate does not consist of one high surrogate component followed by one low surrogate component.</exception>
  public EncoderReplacementFallback(string replacement);

  /// <summary>Creates a `System.Text.EncoderFallbackBuffer` object that is initialized with the replacement string of this `System.Text.EncoderReplacementFallback` object.</summary>
  /// <returns>A `System.Text.EncoderFallbackBuffer` object equal to this `System.Text.EncoderReplacementFallback` object.</returns>
  public EncoderFallbackBuffer CreateFallbackBuffer();

  /// <summary>Indicates whether the value of a specified object is equal to the `System.Text.EncoderReplacementFallback` object.</summary>
  /// <param name="value">A `System.Text.EncoderReplacementFallback` object.</param>
  /// <returns>`true` if the `value` parameter specifies an `System.Text.EncoderReplacementFallback` object and the replacement string of that object is equal to the replacement string of this `System.Text.EncoderReplacementFallback` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Retrieves the hash code for the value of the `System.Text.EncoderReplacementFallback` object.</summary>
  /// <returns>The hash code of the value of the object.</returns>
  public int GetHashCode();
}
