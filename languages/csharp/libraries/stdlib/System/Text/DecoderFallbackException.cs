using System.Text;

/// <summary>The exception that is thrown when a decoder fallback operation fails. This class cannot be inherited.</summary>
public class DecoderFallbackException : ArgumentException {

  /// <summary>Gets the input byte sequence that caused the exception.</summary>
  /// <returns>The input byte array that cannot be decoded.</returns>
  public byte[] BytesUnknown { get; }

  /// <summary>Gets the index position in the input byte sequence of the byte that caused the exception.</summary>
  /// <returns>The index position in the input byte array of the byte that cannot be decoded. The index position is zero-based.</returns>
  public int Index { get; }

  /// <summary>Initializes a new instance of the `System.Text.DecoderFallbackException` class.</summary>
  public DecoderFallbackException();

  /// <summary>Initializes a new instance of the `System.Text.DecoderFallbackException` class. A parameter specifies the error message.</summary>
  /// <param name="message">An error message.</param>
  public DecoderFallbackException(string message);

  /// <summary>Initializes a new instance of the `System.Text.DecoderFallbackException` class. Parameters specify the error message, the array of bytes being decoded, and the index of the byte that cannot be decoded.</summary>
  /// <param name="message">An error message.</param>
  /// <param name="bytesUnknown">The input byte array.</param>
  /// <param name="index">The index position in `bytesUnknown` of the byte that cannot be decoded.</param>
  public DecoderFallbackException(string message, byte[] bytesUnknown, int index);

  /// <summary>Initializes a new instance of the `System.Text.DecoderFallbackException` class. Parameters specify the error message and the inner exception that is the cause of this exception.</summary>
  /// <param name="message">An error message.</param>
  /// <param name="innerException">The exception that caused this exception.</param>
  public DecoderFallbackException(string message, Exception innerException);
}
