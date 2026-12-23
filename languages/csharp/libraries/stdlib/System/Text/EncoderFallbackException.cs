using System.Text;

/// <summary>The exception that is thrown when an encoder fallback operation fails. This class cannot be inherited.</summary>
public class EncoderFallbackException : ArgumentException {

  /// <summary>Gets the input character that caused the exception.</summary>
  /// <returns>The character that cannot be encoded.</returns>
  public char CharUnknown { get; }

  /// <summary>Gets the high component character of the surrogate pair that caused the exception.</summary>
  /// <returns>The high component character of the surrogate pair that cannot be encoded.</returns>
  public char CharUnknownHigh { get; }

  /// <summary>Gets the low component character of the surrogate pair that caused the exception.</summary>
  /// <returns>The low component character of the surrogate pair that cannot be encoded.</returns>
  public char CharUnknownLow { get; }

  /// <summary>Gets the index position in the input buffer of the character that caused the exception.</summary>
  /// <returns>The index position in the input buffer of the character that cannot be encoded.</returns>
  public int Index { get; }

  /// <summary>Initializes a new instance of the `System.Text.EncoderFallbackException` class.</summary>
  public EncoderFallbackException();

  /// <summary>Initializes a new instance of the `System.Text.EncoderFallbackException` class. A parameter specifies the error message.</summary>
  /// <param name="message">An error message.</param>
  public EncoderFallbackException(string message);

  /// <summary>Initializes a new instance of the `System.Text.EncoderFallbackException` class. Parameters specify the error message and the inner exception that is the cause of this exception.</summary>
  /// <param name="message">An error message.</param>
  /// <param name="innerException">The exception that caused this exception.</param>
  public EncoderFallbackException(string message, Exception innerException);

  /// <summary>Indicates whether the input that caused the exception is a surrogate pair.</summary>
  /// <returns>`true` if the input was a surrogate pair; otherwise, `false`.</returns>
  public bool IsUnknownSurrogate();
}
