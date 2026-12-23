using System.Security.Cryptography;

/// <summary>Provides a Cryptography Next Generation (CNG) implementation of the Elliptic Curve Diffie-Hellman (ECDH) algorithm. This class is used to perform cryptographic operations.</summary>
public class ECDiffieHellmanCng : ECDiffieHellman {

  /// <summary>Gets or sets the hash algorithm to use when generating key material.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value is `null`.</exception>
  /// <returns>An object that specifies the hash algorithm.</returns>
  public CngAlgorithm HashAlgorithm { get; set; }

  /// <summary>Gets or sets the Hash-based Message Authentication Code (HMAC) key to use when deriving key material.</summary>
  /// <returns>The Hash-based Message Authentication Code (HMAC) key to use when deriving key material.</returns>
  public byte[] HmacKey { get; set; }

  /// <summary>Specifies the `System.Security.Cryptography.CngKey` that is used by the current object for cryptographic operations.</summary>
  /// <returns>The key pair used by this object to perform cryptographic operations.</returns>
  public CngKey Key { get; }

  /// <summary>Gets or sets the key derivation function for the `System.Security.Cryptography.ECDiffieHellmanCng` class.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The enumeration value is out of range.</exception>
  /// <returns>One of the `System.Security.Cryptography.ECDiffieHellmanKeyDerivationFunction` enumeration values: `System.Security.Cryptography.ECDiffieHellmanKeyDerivationFunction.Hash`, `System.Security.Cryptography.ECDiffieHellmanKeyDerivationFunction.Hmac`, or `System.Security.Cryptography.ECDiffieHellmanKeyDerivationFunction.Tls`. The default value is `System.Security.Cryptography.ECDiffieHellmanKeyDerivationFunction.Hash`.</returns>
  public ECDiffieHellmanKeyDerivationFunction KeyDerivationFunction { get; set; }

  /// <summary>Gets or sets the size, in bits, of the key modulus used by the asymmetric algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`value` is not permitted by `System.Security.Cryptography.AsymmetricAlgorithm.LegalKeySizes`.</exception>
  /// <returns>The size, in bits, of the key modulus used by the asymmetric algorithm.</returns>
  public int KeySize { get; set; }

  /// <summary>Gets or sets the label value that is used for key derivation.</summary>
  /// <returns>The label value.</returns>
  public byte[] Label { get; set; }

  /// <summary>Gets the key sizes that are supported by the asymmetric algorithm.</summary>
  /// <returns>An array that contains the key sizes supported by the asymmetric algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Gets the public key that can be used by another `System.Security.Cryptography.ECDiffieHellmanCng` object to generate a shared secret agreement.</summary>
  /// <returns>The public key that is associated with this instance of the `System.Security.Cryptography.ECDiffieHellmanCng` object.</returns>
  public ECDiffieHellmanPublicKey PublicKey { get; }

  /// <summary>Gets or sets a value that will be appended to the secret agreement when generating key material.</summary>
  /// <returns>The value that is appended to the secret agreement.</returns>
  public byte[] SecretAppend { get; set; }

  /// <summary>Gets or sets a value that will be added to the beginning of the secret agreement when deriving key material.</summary>
  /// <returns>The value that is appended to the beginning of the secret agreement during key derivation.</returns>
  public byte[] SecretPrepend { get; set; }

  /// <summary>Gets or sets the seed value that will be used when deriving key material.</summary>
  /// <returns>The seed value.</returns>
  public byte[] Seed { get; set; }

  /// <summary>Gets a value that indicates whether the secret agreement is used as a Hash-based Message Authentication Code (HMAC) key to derive key material.</summary>
  /// <returns>`true` if the secret agreement is used as an HMAC key to derive key material; otherwise, `false`.</returns>
  public bool UseSecretAgreementAsHmacKey { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDiffieHellmanCng` class with a random key pair.</summary>
  public ECDiffieHellmanCng();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDiffieHellmanCng` class with a random key pair, using the specified key size.</summary>
  /// <param name="keySize">The size of the key. Valid key sizes are 256, 384, and 521 bits.</param>
  /// <exception cref="T:System.ArgumentException">`keySize` specifies an invalid length.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) classes are not supported on this system.</exception>
  public ECDiffieHellmanCng(int keySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDiffieHellmanCng` class by using the specified `System.Security.Cryptography.CngKey` object.</summary>
  /// <param name="key">The key that will be used as input to the cryptographic operations performed by the current object.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`key` does not specify an Elliptic Curve Diffie-Hellman (ECDH) algorithm group.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) classes are not supported on this system.</exception>
  public ECDiffieHellmanCng(CngKey key);

  /// <summary>Creates a new instance of the `System.Security.Cryptography.ECDiffieHellmanCng` class whose public/private key pair is generated over the specified curve.</summary>
  /// <param name="curve">The curve used to generate the public/private key pair.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`curve` does not validate.</exception>
  public ECDiffieHellmanCng(ECCurve curve);

  /// <summary>Performs key derivation using a specified hash algorithm with optional prepended or appended data.</summary>
  /// <param name="otherPartyPublicKey">The other party's public key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key material.</param>
  /// <param name="secretPrepend">A value to prepend to the derived secret before hashing.</param>
  /// <param name="secretAppend">A value to append to the derived secret before hashing.</param>
  /// <exception cref="T:System.NotImplementedException">A derived class must override this method.</exception>
  /// <exception cref="T:System.ArgumentException">The curve used by `otherPartyPublicKey` has a different size than the curve from this key. -or- The `hashAlgorithm` parameter does not specify a hash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The curve used by `otherPartyPublicKey` is different than the curve from this key. -or- This instance represents only a public key.</exception>
  /// <returns>The hash of the shared secret after prepending or appending data as requested.</returns>
  public byte[] DeriveKeyFromHash(ECDiffieHellmanPublicKey otherPartyPublicKey, HashAlgorithmName hashAlgorithm, byte[] secretPrepend, byte[] secretAppend);

  /// <summary>Performs key derivation using a specified HMAC (Hash-based Message Authentication Code) algorithm with optional prepended or appended data.</summary>
  /// <param name="otherPartyPublicKey">The other party's public key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key material.</param>
  /// <param name="hmacKey">The key for the HMAC.</param>
  /// <param name="secretPrepend">A value to prepend to the derived secret before hashing.</param>
  /// <param name="secretAppend">A value to append to the derived secret before hashing.</param>
  /// <exception cref="T:System.ArgumentException">The curve used by `otherPartyPublicKey` has a different size than the curve from this key. -or- The `hashAlgorithm` parameter does not specify a hash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The curve used by `otherPartyPublicKey` is different than the curve from this key. -or- This instance represents only a public key.</exception>
  /// <returns>The HMAC of the shared secret after prepending or appending data as requested.</returns>
  public byte[] DeriveKeyFromHmac(ECDiffieHellmanPublicKey otherPartyPublicKey, HashAlgorithmName hashAlgorithm, byte[] hmacKey, byte[] secretPrepend, byte[] secretAppend);

  /// <summary>Derives the key material that is generated from the secret agreement between two parties, given a `System.Security.Cryptography.CngKey` object that contains the second party's public key.</summary>
  /// <param name="otherPartyPublicKey">An object that contains the public part of the Elliptic Curve Diffie-Hellman (ECDH) key from the other party in the key exchange.</param>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`otherPartyPublicKey` is invalid. Either its `System.Security.Cryptography.CngKey.AlgorithmGroup` property does not specify `System.Security.Cryptography.CngAlgorithmGroup.ECDiffieHellman` or its key size does not match the key size of this instance.</exception>
  /// <exception cref="T:System.InvalidOperationException">This object's `System.Security.Cryptography.ECDiffieHellmanCng.KeyDerivationFunction` property specifies the `System.Security.Cryptography.ECDiffieHellmanKeyDerivationFunction.Tls` key derivation function, but either `System.Security.Cryptography.ECDiffieHellmanCng.Label` or `System.Security.Cryptography.ECDiffieHellmanCng.Seed` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>A byte array that contains the key material. This information is generated from the secret agreement that is calculated from the current object's private key and the specified public key.</returns>
  public byte[] DeriveKeyMaterial(CngKey otherPartyPublicKey);

  /// <summary>Derives the key material that is generated from the secret agreement between two parties, given an `System.Security.Cryptography.ECDiffieHellmanPublicKey` object that contains the second party's public key.</summary>
  /// <param name="otherPartyPublicKey">The public key from the other party in the key exchange.</param>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`otherPartyPublicKey` is not an `System.Security.Cryptography.ECDiffieHellmanCngPublicKey` key.</exception>
  /// <returns>A byte array that contains the key material. This information is generated from the secret agreement that is calculated from the current object's private key and the specified public key.</returns>
  public byte[] DeriveKeyMaterial(ECDiffieHellmanPublicKey otherPartyPublicKey);

  /// <summary>Performs key derivation using the TLS (Transport Layer Security) 1.1 PRF (Pseudo-Random Function).</summary>
  /// <param name="otherPartyPublicKey">The other party's public key.</param>
  /// <param name="prfLabel">The ASCII-encoded PRF label.</param>
  /// <param name="prfSeed">The 64-byte PRF seed.</param>
  /// <exception cref="T:System.NotImplementedException">A derived class must override this method.</exception>
  /// <exception cref="T:System.ArgumentException">The curve used by `otherPartyPublicKey` has a different size than the curve from this key.</exception>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey`, `prfLabel` or `prfSeed` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`prfSeed` is not exactly 64 bytes in length. -or- The curve used by `otherPartyPublicKey` is different than the curve from this key. -or- This instance represents only a public key.</exception>
  /// <returns>The first 48 bytes from the TLS 1.1 PRF, using the shared secret as the key.</returns>
  public byte[] DeriveKeyTls(ECDiffieHellmanPublicKey otherPartyPublicKey, byte[] prfLabel, byte[] prfSeed);

  /// <summary>Gets a handle to the secret agreement generated between two parties, given a `System.Security.Cryptography.CngKey` object that contains the second party's public key.</summary>
  /// <param name="otherPartyPublicKey">An object that contains the public part of the Elliptic Curve Diffie-Hellman (ECDH) key from the other party in the key exchange.</param>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`otherPartyPublicKey` is not an ECDH key, or it is not the correct size.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>A handle to the secret agreement. This information is calculated from the current object's private key and the specified public key.</returns>
  public SafeNCryptSecretHandle DeriveSecretAgreementHandle(CngKey otherPartyPublicKey);

  /// <summary>Gets a handle to the secret agreement generated between two parties, given an `System.Security.Cryptography.ECDiffieHellmanPublicKey` object that contains the second party's public key.</summary>
  /// <param name="otherPartyPublicKey">The public key from the other party in the key exchange.</param>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`otherPartyPublicKey` is not an `System.Security.Cryptography.ECDiffieHellmanPublicKey` key.</exception>
  /// <returns>A handle to the secret agreement. This information is calculated from the current object's private key and the specified public key.</returns>
  public SafeNCryptSecretHandle DeriveSecretAgreementHandle(ECDiffieHellmanPublicKey otherPartyPublicKey);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters);

  /// <summary>Exports the key and explicit curve parameters used by the `System.Security.Cryptography.ECCurve` object into an `System.Security.Cryptography.ECParameters` object.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The method cannot obtain curve values.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Explicit export is not supported by this platform. Windows 10 or higher is required.</exception>
  /// <returns>The key and explicit curve parameters used by the `System.Security.Cryptography.ECCurve` object.</returns>
  public ECParameters ExportExplicitParameters(bool includePrivateParameters);

  /// <summary>Exports the key used by the `System.Security.Cryptography.ECCurve` object into an `System.Security.Cryptography.ECParameters` object.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The method cannot obtain curve values.</exception>
  /// <returns>The key and named curve parameters used by the `System.Security.Cryptography.ECCurve` object.</returns>
  public ECParameters ExportParameters(bool includePrivateParameters);

  /// <summary>Deserializes the key information from an XML string by using the specified format.</summary>
  /// <param name="xml">The XML-based key information to be deserialized.</param>
  /// <param name="format">One of the enumeration values that specifies the format of the XML string. The only currently accepted format is `System.Security.Cryptography.ECKeyXmlFormat.Rfc4050`.</param>
  /// <exception cref="T:System.ArgumentNullException">`xml` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`xml` is malformed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`format` specifies an invalid format. The only accepted value is `System.Security.Cryptography.ECKeyXmlFormat.Rfc4050`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+: In all cases.</exception>
  public void FromXmlString(string xml, ECKeyXmlFormat format);

  /// <summary>Generates a new ephemeral public/private key pair for the specified curve.</summary>
  /// <param name="curve">The curve used to generate an ephemeral public/private key pair.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`curve` does not validate.</exception>
  public void GenerateKey(ECCurve curve);

  /// <summary>Imports the public/private keypair from a PKCS#8 EncryptedPrivateKeyInfo structure after decrypting with a byte-based password, replacing the keys for this object.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  public void ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the public/private keypair from a PKCS#8 EncryptedPrivateKeyInfo structure after decrypting with a char-based password, replacing the keys for this object.</summary>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  public void ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the specified parameters for an `System.Security.Cryptography.ECCurve` object as a key into the current instance.</summary>
  /// <param name="parameters">The curve's parameters to import.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` does not validate.</exception>
  /// <exception cref="T:System.NotSupportedException">`parameters` references a curve that cannot be imported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`parameters` references a curve that is not supported by this platform.</exception>
  public void ImportParameters(ECParameters parameters);

  /// <summary>Imports the public/private keypair from a PKCS#8 PrivateKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  public void ImportPkcs8PrivateKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Serializes the key information to an XML string by using the specified format.</summary>
  /// <param name="format">One of the enumeration values that specifies the format of the XML string. The only currently accepted format is `System.Security.Cryptography.ECKeyXmlFormat.Rfc4050`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`format` specifies an invalid format. The only accepted value is `System.Security.Cryptography.ECKeyXmlFormat.Rfc4050`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+: In all cases.</exception>
  /// <returns>A string object that contains the key information, serialized to an XML string, according to the requested format.</returns>
  public string ToXmlString(ECKeyXmlFormat format);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The byte span to receive the PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The byte span to receive the PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 PrivateKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the PKCS#8 PrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportPkcs8PrivateKey(Span<byte> destination, out int bytesWritten);
}
