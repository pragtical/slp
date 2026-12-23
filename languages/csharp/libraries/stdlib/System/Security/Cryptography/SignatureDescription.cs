using System.Security.Cryptography;

/// <summary>Contains information about the properties of a digital signature.</summary>
public class SignatureDescription {

  /// <summary>Gets or sets the deformatter algorithm for the signature description.</summary>
  /// <returns>The deformatter algorithm for the signature description.</returns>
  public string DeformatterAlgorithm { get; set; }

  /// <summary>Gets or sets the digest algorithm for the signature description.</summary>
  /// <returns>The digest algorithm for the signature description.</returns>
  public string DigestAlgorithm { get; set; }

  /// <summary>Gets or sets the formatter algorithm for the signature description.</summary>
  /// <returns>The formatter algorithm for the signature description.</returns>
  public string FormatterAlgorithm { get; set; }

  /// <summary>Gets or sets the key algorithm for the signature description.</summary>
  /// <returns>The key algorithm for the signature description.</returns>
  public string KeyAlgorithm { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SignatureDescription` class.</summary>
  public SignatureDescription();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SignatureDescription` class from the specified `System.Security.SecurityElement`.</summary>
  /// <param name="el">The `System.Security.SecurityElement` from which to get the algorithms for the signature description.</param>
  /// <exception cref="T:System.ArgumentNullException">The `el` parameter is `null`.</exception>
  public SignatureDescription(SecurityElement el);

  /// <summary>Creates an `System.Security.Cryptography.AsymmetricSignatureDeformatter` instance with the specified key using the `System.Security.Cryptography.SignatureDescription.DeformatterAlgorithm` property.</summary>
  /// <param name="key">The key to use in the `System.Security.Cryptography.AsymmetricSignatureDeformatter`.</param>
  /// <returns>The newly created `System.Security.Cryptography.AsymmetricSignatureDeformatter` instance.</returns>
  public AsymmetricSignatureDeformatter CreateDeformatter(AsymmetricAlgorithm key);

  /// <summary>Creates a `System.Security.Cryptography.HashAlgorithm` instance using the `System.Security.Cryptography.SignatureDescription.DigestAlgorithm` property.</summary>
  /// <returns>The newly created `System.Security.Cryptography.HashAlgorithm` instance.</returns>
  public HashAlgorithm CreateDigest();

  /// <summary>Creates an `System.Security.Cryptography.AsymmetricSignatureFormatter` instance with the specified key using the `System.Security.Cryptography.SignatureDescription.FormatterAlgorithm` property.</summary>
  /// <param name="key">The key to use in the `System.Security.Cryptography.AsymmetricSignatureFormatter`.</param>
  /// <returns>The newly created `System.Security.Cryptography.AsymmetricSignatureFormatter` instance.</returns>
  public AsymmetricSignatureFormatter CreateFormatter(AsymmetricAlgorithm key);
}
