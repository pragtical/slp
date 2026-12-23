using System.Security.Cryptography;

/// <summary>Represents the abstract base class from which all implementations of the Digital Signature Algorithm (`System.Security.Cryptography.DSA`) must inherit.</summary>
public class DSA : AsymmetricAlgorithm {

  /// <summary>Creates the default cryptographic object used to perform the asymmetric algorithm.</summary>
  /// <returns>A cryptographic object used to perform the asymmetric algorithm.</returns>
  public static DSA Create();

  /// <summary>Creates a new ephemeral DSA key with the specified key size.</summary>
  /// <param name="keySizeInBits">The key size, in bits.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`keySizeInBits` is not permitted by `System.Security.Cryptography.AsymmetricAlgorithm.LegalKeySizes`.</exception>
  /// <returns>A new ephemeral DSA key with the specified key size.</returns>
  public static DSA Create(int keySizeInBits);

  /// <summary>Creates a new ephemeral DSA key with the specified DSA key parameters.</summary>
  /// <param name="parameters">The parameters for the `System.Security.Cryptography.DSA` algorithm.</param>
  /// <returns>A new ephemeral DSA key.</returns>
  public static DSA Create(DSAParameters parameters);

  /// <summary>Creates the specified cryptographic object used to perform the asymmetric algorithm.</summary>
  /// <param name="algName">The name of the specific implementation of `System.Security.Cryptography.DSA` to use.</param>
  /// <returns>A cryptographic object used to perform the asymmetric algorithm.</returns>
  public static DSA Create(string algName);

  /// <summary>When overridden in a derived class, creates the `System.Security.Cryptography.DSA` signature for the specified hash value.</summary>
  /// <param name="rgbHash">The hash value to be signed.</param>
  /// <returns>The digital signature for the specified hash value.</returns>
  public byte[] CreateSignature(byte[] rgbHash);

  /// <summary>Creates the DSA signature for the specified hash value in the indicated format.</summary>
  /// <param name="rgbHash">The hash value to sign.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbHash` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <returns>The DSA signature for the specified data.</returns>
  public byte[] CreateSignature(byte[] rgbHash, DSASignatureFormat signatureFormat);

  /// <summary>When overridden in a derived class, exports the `System.Security.Cryptography.DSAParameters`.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <returns>The parameters for `System.Security.Cryptography.DSA`.</returns>
  public DSAParameters ExportParameters(bool includePrivateParameters);

  /// <summary>Reconstructs a `System.Security.Cryptography.DSA` object from an XML string.</summary>
  /// <param name="xmlString">The XML string to use to reconstruct the `System.Security.Cryptography.DSA` object.</param>
  /// <exception cref="T:System.ArgumentNullException">The `xmlString` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The format of the `xmlString` parameter is not valid.</exception>
  public void FromXmlString(string xmlString);

  /// <summary>Gets the largest size, in bytes, for a signature produced by this key in the indicated format.</summary>
  /// <param name="signatureFormat">The encoding format for a signature.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <returns>The largest size, in bytes, for a signature produced by this key in the indicated format.</returns>
  public int GetMaxSignatureSize(DSASignatureFormat signatureFormat);

  /// <summary>Imports the public/private keypair from a PKCS#8 EncryptedPrivateKeyInfo structure after decrypting with a byte-based password, replacing the keys for this object.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The contents of `source` indicate the Key Derivation Function (KDF) to apply is the legacy PKCS#12 KDF, which requires `System.Char`-based passwords. -or- The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the public/private keypair from a PKCS#8 EncryptedPrivateKeyInfo structure after decrypting with a char-based password, replacing the keys for this object.</summary>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports an encrypted RFC 7468 PEM-encoded private key, replacing the keys for this object.</summary>
  /// <param name="input">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`input` does not contain a PEM-encoded key with a recognized label. -or- `input` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `input` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `input` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `input` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportFromEncryptedPem(ReadOnlySpan<char> input, ReadOnlySpan<byte> passwordBytes);

  /// <summary>Imports an encrypted RFC 7468 PEM-encoded private key, replacing the keys for this object.</summary>
  /// <param name="input">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`input` does not contain a PEM-encoded key with a recognized label. -or- `input` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `input` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `input` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `input` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportFromEncryptedPem(ReadOnlySpan<char> input, ReadOnlySpan<char> password);

  /// <summary>Imports an RFC 7468 PEM-encoded key, replacing the keys for this object.</summary>
  /// <param name="input">The PEM text of the key to import.</param>
  /// <exception cref="T:System.ArgumentException">`input` does not contain a PEM-encoded key with a recognized label. -or- `input` contains multiple PEM-encoded keys with a recognized label. -or- `input` contains an encrypted PEM-encoded key.</exception>
  public void ImportFromPem(ReadOnlySpan<char> input);

  /// <summary>When overridden in a derived class, imports the specified `System.Security.Cryptography.DSAParameters`.</summary>
  /// <param name="parameters">The parameters for `System.Security.Cryptography.DSA`.</param>
  /// <exception cref="T:System.ArgumentException">`parameters` is missing required fields. -or- `parameters` has fields with inconsistent lengths for a valid key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` does not represent a valid DSA key parameter set.</exception>
  public void ImportParameters(DSAParameters parameters);

  /// <summary>Imports the public/private keypair from a PKCS#8 PrivateKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 PrivateKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportPkcs8PrivateKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the public key from an X.509 SubjectPublicKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-DER-encoded X.509 SubjectPublicKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Computes the hash value of a portion of the specified byte array using the specified hash algorithm and signs the resulting hash value.</summary>
  /// <param name="data">The input data for which to compute the hash.</param>
  /// <param name="offset">The offset into the array at which to begin using data.</param>
  /// <param name="count">The number of bytes in the array to use as data.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <returns>The DSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, int offset, int count, HashAlgorithmName hashAlgorithm);

  /// <summary>Computes the hash value of the specified data and signs it using the specified signature format.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="offset">The offset into `data` at which to begin hashing.</param>
  /// <param name="count">The number of bytes to read from `data`.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format. -or- `offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or signing operation.</exception>
  /// <returns>The DSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, int offset, int count, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Computes the hash value of the specified byte array using the specified hash algorithm and signs the resulting hash value.</summary>
  /// <param name="data">The input data for which to compute the hash.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <returns>The DSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, HashAlgorithmName hashAlgorithm);

  /// <summary>Computes the hash value of the specified data and signs it using the specified signature format.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or signing operation.</exception>
  /// <returns>The DSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Computes the hash value of the specified stream using the specified hash algorithm and signs the resulting hash value.</summary>
  /// <param name="data">The input stream for which to compute the hash.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <returns>The DSA signature for the specified data.</returns>
  public byte[] SignData(Stream data, HashAlgorithmName hashAlgorithm);

  /// <summary>Computes the hash value of the specified data and signs it using the specified signature format.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or signing operation.</exception>
  /// <returns>The DSA signature for the specified data.</returns>
  public byte[] SignData(Stream data, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Creates and returns an XML string representation of the current `System.Security.Cryptography.DSA` object.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <returns>An XML string encoding of the current `System.Security.Cryptography.DSA` object.</returns>
  public string ToXmlString(bool includePrivateParameters);

  /// <summary>Attempts to create the DSA signature for the specified hash into the provided buffer.</summary>
  /// <param name="hash">The hash to sign.</param>
  /// <param name="destination">The byte span to receive the signature.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance represents only a public key. -or- The implementation type only supports legacy DSA (FIPS 186-2), and `hash` is not a 20-byte value. -or- Creating the signature otherwise failed.</exception>
  /// <returns>`true` if `destination` is large enough to receive the result; otherwise, `false`.</returns>
  public bool TryCreateSignature(ReadOnlySpan<byte> hash, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to create the DSA signature for the specified hash value in the indicated format and place it into the provided buffer.</summary>
  /// <param name="hash">The hash value to sign.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <returns>`true` if `destination` is large enough to receive the signature; otherwise, `false`.</returns>
  public bool TryCreateSignature(ReadOnlySpan<byte> hash, Span<byte> destination, DSASignatureFormat signatureFormat, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The byte span to receive the PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported. -or- `pbeParameters` indicates that `System.Security.Cryptography.PbeEncryptionAlgorithm.TripleDes3KeyPkcs12` should be used, which requires `System.Char`-based passwords.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The byte span to receive the PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 PrivateKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the PKCS#8 PrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportPkcs8PrivateKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the X.509 SubjectPublicKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the X.509 SubjectPublicKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportSubjectPublicKeyInfo(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to create the DSA signature for the specified data into the provided buffer.</summary>
  /// <param name="data">The data to hash and sign.</param>
  /// <param name="destination">The byte span to receive the signature.</param>
  /// <param name="hashAlgorithm">The name of the hash algorithm to use.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`.</param>
  /// <returns>`true` if `destination` is large enough to receive the result; otherwise, `false`.</returns>
  public bool TrySignData(ReadOnlySpan<byte> data, Span<byte> destination, HashAlgorithmName hashAlgorithm, out int bytesWritten);

  /// <summary>Attempts to create the DSA signature for the specified data in the indicated format and place it into the provided buffer.</summary>
  /// <param name="data">The data to hash and sign.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <returns>`true` if `destination` is big enough to receive the signature; otherwise, `false`.</returns>
  public bool TrySignData(ReadOnlySpan<byte> data, Span<byte> destination, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat, out int bytesWritten);

  /// <summary>Verifies that a digital signature is valid by calculating the hash value of the specified data using the specified hash algorithm and comparing it to the provided signature.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `signature` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The implementation type only supports legacy DSA (FIPS 186-2), and the hash algorithm is not SHA-1. -or- Verifying the signature otherwise failed.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <returns>`true` if the digital signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, byte[] signature, HashAlgorithmName hashAlgorithm);

  /// <summary>Verifies that a digital signature is valid for the provided data.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to hash the data for the verification process.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, byte[] signature, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Verifies that a digital signature is valid by calculating the hash value of the data in a portion of a byte array using the specified hash algorithm and comparing it to the provided signature.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="offset">The starting index at which to compute the hash.</param>
  /// <param name="count">The number of bytes to hash.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The implementation type only supports legacy DSA (FIPS 186-2), and the hash algorithm is not SHA-1. -or- Verifying the signature otherwise failed.</exception>
  /// <returns>`true` if the digital signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, int offset, int count, byte[] signature, HashAlgorithmName hashAlgorithm);

  /// <summary>Verifies that a digital signature is valid for the provided data.</summary>
  /// <param name="data">An array that contains the signed data.</param>
  /// <param name="offset">The starting index of the signed portion of `data`.</param>
  /// <param name="count">The number of bytes in `data` that were signed.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to hash the data for the verification process.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format. -or- `offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, int offset, int count, byte[] signature, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Verifies that a digital signature is valid by calculating the hash value of the specified stream using the specified hash algorithm and comparing it to the provided signature.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The implementation type only supports legacy DSA (FIPS 186-2), and the hash algorithm is not SHA-1. -or- Verifying the signature otherwise failed.</exception>
  /// <returns>`true` if the digital signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(Stream data, byte[] signature, HashAlgorithmName hashAlgorithm);

  /// <summary>Verifies that a digital signature is valid for the provided data.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to hash the data for the verification process.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyData(Stream data, byte[] signature, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Verifies that a digital signature is valid by calculating the hash value of the data in a byte span using the specified hash algorithm and comparing it to the provided signature.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The implementation type only supports legacy DSA (FIPS 186-2), and the hash algorithm is not SHA-1. -or- Verifying the signature otherwise failed.</exception>
  /// <returns>`true` if the digital signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(ReadOnlySpan<byte> data, ReadOnlySpan<byte> signature, HashAlgorithmName hashAlgorithm);

  /// <summary>Verifies that a digital signature is valid for the provided data.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to hash the data for the verification process.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyData(ReadOnlySpan<byte> data, ReadOnlySpan<byte> signature, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>When overridden in a derived class, verifies the `System.Security.Cryptography.DSA` signature for the specified data.</summary>
  /// <param name="rgbHash">The hash of the data signed with `rgbSignature`.</param>
  /// <param name="rgbSignature">The signature to be verified for `rgbData`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The implementation type only supports legacy DSA (FIPS 186-2), and the hash value is not 20 bytes long. -or- Verifying the signature otherwise failed.</exception>
  /// <returns>`true` if `rgbSignature` matches the signature computed using the specified hash algorithm and key on `rgbHash`; otherwise, `false`.</returns>
  public bool VerifySignature(byte[] rgbHash, byte[] rgbSignature);

  /// <summary>Verifies that a digital signature is valid for the provided hash.</summary>
  /// <param name="rgbHash">The signed hash.</param>
  /// <param name="rgbSignature">The signature to verify.</param>
  /// <param name="signatureFormat">The encoding format for `rgbSignature`.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbHash` or `rgbSignature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifySignature(byte[] rgbHash, byte[] rgbSignature, DSASignatureFormat signatureFormat);

  /// <summary>Verifies that a digital signature is valid for a provided data hash.</summary>
  /// <param name="hash">The data hash to verify.</param>
  /// <param name="signature">The signature to be verify.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The implementation type only supports legacy DSA (FIPS 186-2), and the hash value is not 20 bytes long. -or- Verifying the signature otherwise failed.</exception>
  /// <returns>`true` if the digital signature is valid for the hash; otherwise, `false`.</returns>
  public bool VerifySignature(ReadOnlySpan<byte> hash, ReadOnlySpan<byte> signature);

  /// <summary>Verifies that a digital signature is valid for the provided hash.</summary>
  /// <param name="hash">The signed hash.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifySignature(ReadOnlySpan<byte> hash, ReadOnlySpan<byte> signature, DSASignatureFormat signatureFormat);
}
