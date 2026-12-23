using System.Text;

/// <summary>Provides the base class for an encoding provider, which supplies encodings that are unavailable on a particular platform.</summary>
public class EncodingProvider {

  /// <summary>Initializes a new instance of the `System.Text.EncodingProvider` class.</summary>
  public EncodingProvider();

  /// <summary>Returns the encoding associated with the specified code page identifier.</summary>
  /// <param name="codepage">The code page identifier of the requested encoding.</param>
  /// <returns>The encoding that is associated with the specified code page, or `null` if this `System.Text.EncodingProvider` cannot return a valid encoding that corresponds to `codepage`.</returns>
  public Encoding GetEncoding(int codepage);

  /// <summary>Returns the encoding associated with the specified code page identifier. Parameters specify an error handler for characters that cannot be encoded and byte sequences that cannot be decoded.</summary>
  /// <param name="codepage">The code page identifier of the requested encoding.</param>
  /// <param name="encoderFallback">An object that provides an error-handling procedure when a character cannot be encoded with this encoding.</param>
  /// <param name="decoderFallback">An object that provides an error-handling procedure when a byte sequence cannot be decoded with this encoding.</param>
  /// <returns>The encoding that is associated with the specified code page, or `null` if this `System.Text.EncodingProvider` cannot return a valid encoding that corresponds to `codepage`.</returns>
  public Encoding GetEncoding(int codepage, EncoderFallback encoderFallback, DecoderFallback decoderFallback);

  /// <summary>Returns the encoding with the specified name.</summary>
  /// <param name="name">The name of the requested encoding.</param>
  /// <returns>The encoding that is associated with the specified name, or `null` if this `System.Text.EncodingProvider` cannot return a valid encoding that corresponds to `name`.</returns>
  public Encoding GetEncoding(string name);

  /// <summary>Returns the encoding associated with the specified name. Parameters specify an error handler for characters that cannot be encoded and byte sequences that cannot be decoded.</summary>
  /// <param name="name">The name of the preferred encoding.</param>
  /// <param name="encoderFallback">An object that provides an error-handling procedure when a character cannot be encoded with this encoding.</param>
  /// <param name="decoderFallback">An object that provides an error-handling procedure when a byte sequence cannot be decoded with the current encoding.</param>
  /// <returns>The encoding that is associated with the specified name, or `null` if this `System.Text.EncodingProvider` cannot return a valid encoding that corresponds to `name`.</returns>
  public Encoding GetEncoding(string name, EncoderFallback encoderFallback, DecoderFallback decoderFallback);

  /// <summary>Returns an array that contains all the encodings that are supported by the `System.Text.EncodingProvider`.</summary>
  /// <returns>An array that contains all the supported encodings.</returns>
  public IEnumerable<EncodingInfo> GetEncodings();
}
