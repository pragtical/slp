using System.Security.Cryptography.X509Certificates;

/// <summary>Represents a certificate's public key information. This class cannot be inherited.</summary>
public class PublicKey {

  /// <summary>Gets the ASN.1-encoded representation of the public key value.</summary>
  /// <returns>The ASN.1-encoded representation of the public key value.</returns>
  public AsnEncodedData EncodedKeyValue { get; }

  /// <summary>Gets the ASN.1-encoded representation of the public key parameters.</summary>
  /// <returns>The ASN.1-encoded representation of the public key parameters.</returns>
  public AsnEncodedData EncodedParameters { get; }

  /// <summary>Gets an `System.Security.Cryptography.RSA` derived object or a `System.Security.Cryptography.DSA` derived object representing the public key.</summary>
  /// <exception cref="T:System.NotSupportedException">The key algorithm is not supported.</exception>
  /// <returns>An `System.Security.Cryptography.AsymmetricAlgorithm` object representing the public key.</returns>
  public AsymmetricAlgorithm Key { get; }

  /// <summary>Gets an object identifier (OID) object of the public key.</summary>
  /// <returns>An object identifier (OID) object of the public key.</returns>
  public Oid Oid { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.PublicKey` class using SubjectPublicKeyInfo from an `System.Security.Cryptography.AsymmetricAlgorithm`.</summary>
  /// <param name="key">An asymmetric algorithm to obtain the SubjectPublicKeyInfo from.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The SubjectPublicKeyInfo could not be decoded. The `System.Security.Cryptography.AsymmetricAlgorithm.ExportSubjectPublicKeyInfo` must return a valid ASN.1-DER encoded X.509 SubjectPublicKeyInfo.</exception>
  /// <exception cref="T:System.NotImplementedException">`System.Security.Cryptography.AsymmetricAlgorithm.ExportSubjectPublicKeyInfo` has not been overridden in a derived class.</exception>
  public PublicKey(AsymmetricAlgorithm key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.PublicKey` class using SubjectPublicKeyInfo from an `System.Security.Cryptography.CompositeMLDsa`.</summary>
  /// <param name="key">An `System.Security.Cryptography.CompositeMLDsa` key to obtain the SubjectPublicKeyInfo from.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The SubjectPublicKeyInfo could not be decoded. The `System.Security.Cryptography.CompositeMLDsa.ExportSubjectPublicKeyInfo` must return a valid ASN.1-DER encoded X.509 SubjectPublicKeyInfo.</exception>
  public PublicKey(CompositeMLDsa key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.PublicKey` class using SubjectPublicKeyInfo from an `System.Security.Cryptography.MLDsa`.</summary>
  /// <param name="key">An `System.Security.Cryptography.MLDsa` key to obtain the SubjectPublicKeyInfo from.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The SubjectPublicKeyInfo could not be decoded. The `System.Security.Cryptography.MLDsa.ExportSubjectPublicKeyInfo` must return a valid ASN.1-DER encoded X.509 SubjectPublicKeyInfo.</exception>
  public PublicKey(MLDsa key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.PublicKey` class using SubjectPublicKeyInfo from an `System.Security.Cryptography.MLKem`.</summary>
  /// <param name="key">An `System.Security.Cryptography.MLKem` key to obtain the SubjectPublicKeyInfo from.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The SubjectPublicKeyInfo could not be decoded. The `System.Security.Cryptography.MLKem.ExportSubjectPublicKeyInfo` must return a valid ASN.1-DER encoded X.509 SubjectPublicKeyInfo.</exception>
  public PublicKey(MLKem key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.PublicKey` class using an object identifier (OID) object of the public key, an ASN.1-encoded representation of the public key parameters, and an ASN.1-encoded representation of the public key value.</summary>
  /// <param name="oid">An object identifier (OID) object that represents the public key.</param>
  /// <param name="parameters">An ASN.1-encoded representation of the public key parameters.</param>
  /// <param name="keyValue">An ASN.1-encoded representation of the public key value.</param>
  public PublicKey(Oid oid, AsnEncodedData parameters, AsnEncodedData keyValue);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.PublicKey` class using SubjectPublicKeyInfo from an `System.Security.Cryptography.SlhDsa`.</summary>
  /// <param name="key">An `System.Security.Cryptography.SlhDsa` key to obtain the SubjectPublicKeyInfo from.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The SubjectPublicKeyInfo could not be decoded. The `System.Security.Cryptography.SlhDsa.ExportSubjectPublicKeyInfo` must return a valid ASN.1-DER encoded X.509 SubjectPublicKeyInfo.</exception>
  public PublicKey(SlhDsa key);

  /// <summary>Creates a new instance of `System.Security.Cryptography.X509Certificates.PublicKey` from a X.509 SubjectPublicKeyInfo.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The SubjectPublicKeyInfo could not be decoded.</exception>
  /// <returns>A public key representing the SubjectPublicKeyInfo.</returns>
  public static PublicKey CreateFromSubjectPublicKeyInfo(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Exports the current key in the X.509 SubjectPublicKeyInfo format.</summary>
  /// <returns>A byte array containing the X.509 SubjectPublicKeyInfo representation of this key.</returns>
  public byte[] ExportSubjectPublicKeyInfo();

  /// <summary>Gets the `System.Security.Cryptography.CompositeMLDsa` public key, or `null` if the key is not a Composite ML-DSA key.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The object represents a Composite ML-DSA public key, but the platform does not support the algorithm.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key contents are corrupt or could not be read successfully.</exception>
  /// <returns>The public key, or `null` if the key is not a Composite ML-DSA key.</returns>
  public CompositeMLDsa GetCompositeMLDsaPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.DSA` public key, or `null` if the key is not an DSA key.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key contents are corrupt or could not be read successfully.</exception>
  /// <returns>The public key, or `null` if the key is not an DSA key.</returns>
  public DSA GetDSAPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.ECDiffieHellman` public key, or `null` if the key is not an ECDiffieHellman key.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key contents are corrupt or could not be read successfully.</exception>
  /// <returns>The public key, or `null` if the key is not an ECDiffieHellman key.</returns>
  public ECDiffieHellman GetECDiffieHellmanPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.ECDsa` public key, or `null` if the key is not an ECDsa key.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key contents are corrupt or could not be read successfully.</exception>
  /// <returns>The public key, or `null` if the key is not an ECDsa key.</returns>
  public ECDsa GetECDsaPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.MLDsa` public key, or `null` if the key is not an ML-DSA key.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The object represents an ML-DSA public key, but the platform does not support the algorithm.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key contents are corrupt or could not be read successfully.</exception>
  /// <returns>The public key, or `null` if the key is not an ML-DSA key.</returns>
  public MLDsa GetMLDsaPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.MLKem` public key, or `null` if the key is not an ML-KEM key.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The object represents an ML-KEM public key, but the platform does not support the algorithm.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key contents are corrupt or could not be read successfully.</exception>
  /// <returns>The public key, or `null` if the key is not an ML-KEM key.</returns>
  public MLKem GetMLKemPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.RSA` public key, or `null` if the key is not an RSA key.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key contents are corrupt or could not be read successfully.</exception>
  /// <returns>The public key, or `null` if the key is not an RSA key.</returns>
  public RSA GetRSAPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.SlhDsa` public key, or `null` if the key is not an SLH-DSA key.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The object represents an SLH-DSA public key, but the platform does not support the algorithm.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key contents are corrupt or could not be read successfully.</exception>
  /// <returns>The public key, or `null` if the key is not an SLH-DSA key.</returns>
  public SlhDsa GetSlhDsaPublicKey();

  /// <summary>Attempts to export the current key in the X.509 SubjectPublicKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the X.509 SubjectPublicKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportSubjectPublicKeyInfo(Span<byte> destination, out int bytesWritten);
}
