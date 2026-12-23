using System.Security.Cryptography.X509Certificates;

/// <summary>Base class for building encoded signatures as needed for X.509 certificates.</summary>
public class X509SignatureGenerator {

  /// <summary>Gets the public key associated with the private key with which signatures are being generated.</summary>
  /// <returns>The public key associated with the private key with which signatures are being generated.</returns>
  public PublicKey PublicKey { get; }

  /// <summary>Creates a signature generator for Composite ML-DSA signatures using the specified key.</summary>
  /// <param name="key">The private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509SignatureGenerator` object for Composite ML-DSA signatures.</returns>
  public static X509SignatureGenerator CreateForCompositeMLDsa(CompositeMLDsa key);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509SignatureGenerator` object for ECDSA signatures using the specified private key.</summary>
  /// <param name="key">The private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509SignatureGenerator` object for ECDSA signatures.</returns>
  public static X509SignatureGenerator CreateForECDsa(ECDsa key);

  /// <summary>Creates a signature generator for ML-DSA signatures using the specified key.</summary>
  /// <param name="key">The private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509SignatureGenerator` object for ML-DSA signatures.</returns>
  public static X509SignatureGenerator CreateForMLDsa(MLDsa key);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509SignatureGenerator` object for RSA signatures using the specified private key and padding mode.</summary>
  /// <param name="key">The private key.</param>
  /// <param name="signaturePadding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`. -or- `signaturePadding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The specified padding mode is not valid for this algorithm.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509SignatureGenerator` object for RSA signatures.</returns>
  public static X509SignatureGenerator CreateForRSA(RSA key, RSASignaturePadding signaturePadding);

  /// <summary>Creates a signature generator for SLH-DSA signatures using the specified key.</summary>
  /// <param name="key">The private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509SignatureGenerator` object for SLH-DSA signatures.</returns>
  public static X509SignatureGenerator CreateForSlhDsa(SlhDsa key);

  /// <summary>When overridden in a derived class, encodes the X.509 algorithm identifier for this signature.</summary>
  /// <param name="hashAlgorithm">The hash algorithm to use for encoding.</param>
  /// <returns>The encoded value for the X.509 algorithm identifier.</returns>
  public byte[] GetSignatureAlgorithmIdentifier(HashAlgorithmName hashAlgorithm);

  /// <summary>When overridden in a derived class, produces a signature for the specified data using the specified hash algorithm and encodes the results appropriately for X.509 signature values.</summary>
  /// <param name="data">The input data for which to produce the signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to produce the signature.</param>
  /// <returns>The X.509 signature for the specified data.</returns>
  public byte[] SignData(byte[] data, HashAlgorithmName hashAlgorithm);
}
