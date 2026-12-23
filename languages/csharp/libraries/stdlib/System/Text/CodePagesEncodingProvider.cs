using System.Text;

/// <summary>Provides access to an encoding provider for code pages that otherwise are available only in the desktop .NET Framework.</summary>
public class CodePagesEncodingProvider : EncodingProvider {

  /// <summary>Gets an encoding provider for code pages supported in the desktop .NET Framework but not in the current .NET Framework platform.</summary>
  /// <returns>An encoding provider that allows access to encodings not supported on the current .NET Framework platform.</returns>
  public static EncodingProvider Instance { get; }

  /// <summary>Returns the encoding associated with the specified code page identifier.</summary>
  /// <param name="codepage">The code page identifier of the preferred encoding that the encoding provider might support.</param>
  /// <returns>The encoding associated with the specified code page identifier, or `null` if the provider does not support the requested codepage encoding.</returns>
  public Encoding GetEncoding(int codepage);

  /// <summary>Returns the encoding associated with the specified code page name.</summary>
  /// <param name="name">The code page name of the preferred encoding that the encoding provider might support.</param>
  /// <returns>The encoding associated with the specified code page, or `null` if the provider does not support the requested encoding.</returns>
  public Encoding GetEncoding(string name);

  /// <summary>Returns an array that contains all the encodings that are supported by the `System.Text.CodePagesEncodingProvider`.</summary>
  /// <returns>An array that contains all the supported encodings.</returns>
  public IEnumerable<EncodingInfo> GetEncodings();
}
