using System.Security.Cryptography;

/// <summary>Provides a Cryptography Next Generation (CNG) implementation of the RSA algorithm.</summary>
public class RSACng : RSA {

  /// <summary>Gets the key that will be used by the `System.Security.Cryptography.RSACng` object for any cryptographic operation that it performs.</summary>
  /// <returns>The key used by the `System.Security.Cryptography.RSACng` object.</returns>
  public CngKey Key { get; }

  /// <summary>Gets the key sizes, in bits, that are supported by this implementation of RSA.</summary>
  /// <returns>An array that contains the key sizes supported by the algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSACng` class with a random 2,048-bit key pair.</summary>
  public RSACng();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSACng` class with a randomly generated key of the specified size.</summary>
  /// <param name="keySize">The size of the key to generate in bits.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`keySize` is not valid.</exception>
  public RSACng(int keySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSACng` class with the specified key.</summary>
  /// <param name="key">The key to use for RSA operations.</param>
  /// <exception cref="T:System.ArgumentException">`key` is not a valid RSA key.</exception>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public RSACng(CngKey key);

  /// <summary>Decrypts input data using the specified padding mode.</summary>
  /// <param name="data">The data to decrypt.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding`.`System.Security.Cryptography.RSAEncryptionPadding.Mode` isn't equal to `System.Security.Cryptography.RSAEncryptionPaddingMode.Pkcs1` or `System.Security.Cryptography.RSAEncryptionPaddingMode.Oaep`.</exception>
  /// <returns>The decrypted data.</returns>
  public byte[] Decrypt(byte[] data, RSAEncryptionPadding padding);

  /// <summary>Encrypts the input data using the specified padding.</summary>
  /// <param name="data">The data to encrypt.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding`.`System.Security.Cryptography.RSAEncryptionPadding.Mode` isn't equal to `System.Security.Cryptography.RSAEncryptionPaddingMode.Pkcs1` or `System.Security.Cryptography.RSAEncryptionPaddingMode.Oaep`.</exception>
  /// <returns>The encrypted data.</returns>
  public byte[] Encrypt(byte[] data, RSAEncryptionPadding padding);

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

  /// <summary>Exports the key used by the RSA object into a `System.Security.Cryptography.RSAParameters` object.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <returns>The key used by the RSA object.</returns>
  public RSAParameters ExportParameters(bool includePrivateParameters);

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
  /// <param name="parameters">The RSA parameters.</param>
  /// <exception cref="T:System.ArgumentException">`parameters` contains neither an exponent nor a modulus.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` is not a valid RSA key. -or- `parameters` is a full key pair and the default KSP is used.</exception>
  public void ImportParameters(RSAParameters parameters);

  /// <summary>Imports the public/private keypair from a PKCS#8 PrivateKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  public void ImportPkcs8PrivateKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Signs data that was hashed by using the specified hashing algorithm and padding mode.</summary>
  /// <param name="hash">The hash to sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm name.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value of the `System.Security.Cryptography.HashAlgorithmName.Name` property of `hashAlgorithm` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` does not equal `System.Security.Cryptography.RSASignaturePadding.Pkcs1` or `System.Security.Cryptography.RSASignaturePadding.Pss`.</exception>
  /// <returns>The signed data.</returns>
  public byte[] SignHash(byte[] hash, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Decrypts data using the private key.</summary>
  /// <param name="data">The data to decrypt.</param>
  /// <param name="destination">The buffer to receive the decrypted data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if `destination` is long enough to receive the decrypted data; otherwise, `false`.</returns>
  public bool TryDecrypt(ReadOnlySpan<byte> data, Span<byte> destination, RSAEncryptionPadding padding, out int bytesWritten);

  /// <summary>Encrypts data using the public key.</summary>
  /// <param name="data">The data to encrypt.</param>
  /// <param name="destination">The buffer to receive the encrypted data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if `destination` is long enough to receive the encrypted data; otherwise, `false`.</returns>
  public bool TryEncrypt(ReadOnlySpan<byte> data, Span<byte> destination, RSAEncryptionPadding padding, out int bytesWritten);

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

  /// <summary>Attempts to sign the hash with the current key, writing the signature into a provided buffer.</summary>
  /// <param name="hash">The hash value of the data to be signed.</param>
  /// <param name="destination">The buffer to receive the RSA signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <param name="padding">The padding.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if `destination` is long enough to receive the RSA signature; otherwise, `false`.</returns>
  public bool TrySignHash(ReadOnlySpan<byte> hash, Span<byte> destination, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding, out int bytesWritten);

  /// <summary>Verifies data that was signed and already hashed with the specified algorithm and padding mode.</summary>
  /// <param name="hash">The hash to verify.</param>
  /// <param name="signature">The signature of the data.</param>
  /// <param name="hashAlgorithm">The hash algorithm name.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` is `null`. -or- `signature` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value of the `System.Security.Cryptography.HashAlgorithmName.Name` property of `hashAlgorithm` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` does not equal `System.Security.Cryptography.RSASignaturePadding.Pkcs1` or `System.Security.Cryptography.RSASignaturePadding.Pss`. -or- The signature is badly formatted. (In the .NET Framework 4.6 and 4.6.1 only; starting with the .NET Framework 4.6.2, the method returns `false` if a signature is badly formatted.</exception>
  /// <returns>`true` if the signature verifies for the hash; otherwise, `false`.</returns>
  public bool VerifyHash(byte[] hash, byte[] signature, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Verifies that a digital signature is valid by determining the hash value in the signature using the specified hash algorithm and padding, and comparing it to the provided hash value.</summary>
  /// <param name="hash">The hash value of the signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value.</param>
  /// <param name="padding">The padding mode.</param>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(ReadOnlySpan<byte> hash, ReadOnlySpan<byte> signature, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);
}
