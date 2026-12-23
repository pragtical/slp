using System.Security.Cryptography;

/// <summary>Provides a Cryptography Next Generation (CNG) implementation of the Elliptic Curve Digital Signature Algorithm (ECDSA).</summary>
public class ECDsaCng : ECDsa {

  /// <summary>Gets or sets the hash algorithm to use when signing and verifying data.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value is `null`.</exception>
  /// <returns>An object that specifies the hash algorithm.</returns>
  public CngAlgorithm HashAlgorithm { get; set; }

  /// <summary>Gets or sets the key to use when signing and verifying data.</summary>
  /// <returns>An object that specifies the key.</returns>
  public CngKey Key { get; }

  /// <summary>Gets or sets the size, in bits, of the key modulus used by the asymmetric algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`value` is not permitted by `System.Security.Cryptography.ECDsaCng.LegalKeySizes`.</exception>
  /// <returns>The size, in bits, of the key modulus used by the asymmetric algorithm.</returns>
  public int KeySize { get; set; }

  /// <summary>Gets the key sizes, in bits, that are supported by the `System.Security.Cryptography.ECDsaCng.KeySize` property setter.</summary>
  /// <returns>An array that contains the key sizes supported by the `System.Security.Cryptography.ECDsaCng.KeySize` property setter.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDsaCng` class with a random key pair.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) classes are not supported on this system.</exception>
  public ECDsaCng();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDsaCng` class with a specified target key size.</summary>
  /// <param name="keySize">The size of the key. Valid key sizes are 256, 384, and 521 bits.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) classes are not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`keySize` specifies an invalid length.</exception>
  public ECDsaCng(int keySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDsaCng` class by using the specified `System.Security.Cryptography.CngKey` object.</summary>
  /// <param name="key">The key that will be used as input to the cryptographic operations performed by the current object.</param>
  /// <exception cref="T:System.ArgumentException">`key` does not specify an Elliptic Curve Digital Signature Algorithm (ECDSA) group.</exception>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) classes are not supported on this system.</exception>
  public ECDsaCng(CngKey key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDsaCng` class whose public/private key pair is generated over the specified curve.</summary>
  /// <param name="curve">The curve used to generate the public/private key pair.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`curve` does not validate.</exception>
  /// <exception cref="T:System.ArgumentNullException">`curve` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">if `curve` does not contain an Oid with a FriendlyName.</exception>
  public ECDsaCng(ECCurve curve);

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

  /// <summary>Exports the key and explicit curve parameters used by the Elliptic curve cryptography (ECC) object into an `System.Security.Cryptography.ECParameters` object.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while obtaining the curve values.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Explicit export is not supported by this platform. Windows 10 or higher is required.</exception>
  /// <returns>The key and explicit curve parameters used by the ECC object.</returns>
  public ECParameters ExportExplicitParameters(bool includePrivateParameters);

  /// <summary>Exports the key used by the Elliptic curve cryptography (ECC) object into an `System.Security.Cryptography.ECParameters` object. If the key was created as a named curve, the `System.Security.Cryptography.ECParameters.Curve` field contains named curve parameters; otherwise, it contains explicit parameters.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while obtaining the curve values.</exception>
  /// <returns>The key and named curve parameters used by the ECC object.</returns>
  public ECParameters ExportParameters(bool includePrivateParameters);

  /// <summary>Deserializes the key information from an XML string by using the specified format.</summary>
  /// <param name="xml">The XML-based key information to be deserialized.</param>
  /// <param name="format">One of the enumeration values that specifies the format of the XML string. The only currently accepted format is `System.Security.Cryptography.ECKeyXmlFormat.Rfc4050`.</param>
  /// <exception cref="T:System.ArgumentNullException">`xml` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`format` specifies an invalid format. The only accepted value is `System.Security.Cryptography.ECKeyXmlFormat.Rfc4050`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  public void FromXmlString(string xml, ECKeyXmlFormat format);

  /// <summary>Generates a new ephemeral public/private key pair for the specified curve, replacing the current key.</summary>
  /// <param name="curve">The curve to use to generate the key.</param>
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

  /// <summary>Replaces the existing key that the current instance is working with by creating a new `System.Security.Cryptography.CngKey` for the parameters structure.</summary>
  /// <param name="parameters">The curve parameters.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` does not contain valid values.</exception>
  /// <exception cref="T:System.NotSupportedException">`parameters` references a curve that cannot be imported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`parameters` references a curve that is not supported by this platform.</exception>
  public void ImportParameters(ECParameters parameters);

  /// <summary>Imports the public/private keypair from a PKCS#8 PrivateKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  public void ImportPkcs8PrivateKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Generates a signature for the specified data.</summary>
  /// <param name="data">The message data to be signed.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key information that is associated with the instance does not have a private key.</exception>
  /// <returns>A digital signature for the specified data.</returns>
  public byte[] SignData(byte[] data);

  /// <summary>Generates a digital signature for the specified length of data, beginning at the specified offset.</summary>
  /// <param name="data">The message data to be signed.</param>
  /// <param name="offset">The location in the string at which to start signing.</param>
  /// <param name="count">The length of the string, in characters, following `offset` that will be signed.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` or `offset` caused reading outside the bounds of the data string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key information that is associated with the instance does not have a private key.</exception>
  /// <returns>A digital signature for the specified length of data.</returns>
  public byte[] SignData(byte[] data, int offset, int count);

  /// <summary>Generates a signature for the specified data stream, reading to the end of the stream.</summary>
  /// <param name="data">The data stream to be signed.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key information that is associated with the instance does not have a private key.</exception>
  /// <returns>A digital signature for the specified data stream.</returns>
  public byte[] SignData(Stream data);

  /// <summary>Generates a signature for the specified hash value.</summary>
  /// <param name="hash">The hash value of the data to be signed.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key information that is associated with the instance does not have a private key.</exception>
  /// <returns>A digital signature for the specified hash value.</returns>
  public byte[] SignHash(byte[] hash);

  /// <summary>Serializes the key information to an XML string by using the specified format.</summary>
  /// <param name="format">One of the enumeration values that specifies the format of the XML string. The only currently accepted format is `System.Security.Cryptography.ECKeyXmlFormat.Rfc4050`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`format` specifies an invalid format. The only accepted value is `System.Security.Cryptography.ECKeyXmlFormat.Rfc4050`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>A string object that contains the key information, serialized to an XML string according to the requested format.</returns>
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

  /// <summary>Attempts to compute the ECDSA digital signature for the specified read-only span of bytes representing a data hash into the provided destination by using the current key.</summary>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`false` if `destination` is not long enough to receive the signature.</returns>
  public bool TrySignHash(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Verifies the digital signature of the specified data.</summary>
  /// <param name="data">The data that was signed.</param>
  /// <param name="signature">The signature to be verified.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, byte[] signature);

  /// <summary>Verifies a signature for the specified length of data, beginning at the specified offset.</summary>
  /// <param name="data">The data that was signed.</param>
  /// <param name="offset">The location in the data at which the signed data begins.</param>
  /// <param name="count">The length of the data, in characters, following `offset` that will be signed.</param>
  /// <param name="signature">The signature to be verified.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is less then zero. -or- `offset` or `count` is larger than the length of the byte array passed in the `data` parameter.</exception>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, int offset, int count, byte[] signature);

  /// <summary>Verifies the digital signature of the specified data stream, reading to the end of the stream.</summary>
  /// <param name="data">The data stream that was signed.</param>
  /// <param name="signature">The signature to be verified.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(Stream data, byte[] signature);

  /// <summary>Verifies that a digital signature is appropriate for the current key and provided data hash.</summary>
  /// <param name="hash">The hash value of the data to be verified.</param>
  /// <param name="signature">The digital signature of the data to be verified against the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `signature` is `null`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(byte[] hash, byte[] signature);

  /// <summary>Verifies that a digital signature is appropriate for the current key and provided data hash.</summary>
  /// <param name="hash">The hash value of the data to be verified.</param>
  /// <param name="signature">The digital signature of the data to be verified against the hash value.</param>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(ReadOnlySpan<byte> hash, ReadOnlySpan<byte> signature);
}
