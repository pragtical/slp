using System.Security.Cryptography;

/// <summary>Performs asymmetric encryption and decryption using the implementation of the `System.Security.Cryptography.RSA` algorithm provided by the cryptographic service provider (CSP). This class cannot be inherited.</summary>
public class RSACryptoServiceProvider : RSA {

  /// <summary>Gets a `System.Security.Cryptography.CspKeyContainerInfo` object that describes additional information about a cryptographic key pair.</summary>
  /// <returns>A `System.Security.Cryptography.CspKeyContainerInfo` object that describes additional information about a cryptographic key pair.</returns>
  public CspKeyContainerInfo CspKeyContainerInfo { get; }

  /// <summary>Gets the name of the key exchange algorithm available with this implementation of `System.Security.Cryptography.RSA`.</summary>
  /// <returns>The name of the key exchange algorithm if it exists; otherwise, `null`.</returns>
  public string KeyExchangeAlgorithm { get; }

  /// <summary>Gets the size of the current key.</summary>
  /// <returns>The size of the key in bits.</returns>
  public int KeySize { get; }

  /// <summary>Gets the key sizes that are supported by the asymmetric algorithm.</summary>
  /// <returns>An array that contains the key sizes supported by the asymmetric algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Gets or sets a value indicating whether the key should be persisted in the cryptographic service provider (CSP).</summary>
  /// <returns>`true` if the key should be persisted in the CSP; otherwise, `false`.</returns>
  public bool PersistKeyInCsp { get; set; }

  /// <summary>Gets a value that indicates whether the `System.Security.Cryptography.RSACryptoServiceProvider` object contains only a public key.</summary>
  /// <returns>`true` if the `System.Security.Cryptography.RSACryptoServiceProvider` object contains only a public key; otherwise, `false`.</returns>
  public bool PublicOnly { get; }

  /// <summary>Gets the name of the signature algorithm available with this implementation of `System.Security.Cryptography.RSA`.</summary>
  /// <returns>The name of the signature algorithm.</returns>
  public string SignatureAlgorithm { get; }

  /// <summary>Gets or sets a value indicating whether the key should be persisted in the computer's key store instead of the user profile store.</summary>
  /// <returns>`true` if the key should be persisted in the computer key store; otherwise, `false`.</returns>
  public static bool UseMachineKeyStore { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSACryptoServiceProvider` class with a random key pair.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired.</exception>
  public RSACryptoServiceProvider();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSACryptoServiceProvider` class with a random key pair of the specified key size.</summary>
  /// <param name="dwKeySize">The size of the key to use in bits.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired.</exception>
  public RSACryptoServiceProvider(int dwKeySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSACryptoServiceProvider` class with the specified key size and parameters.</summary>
  /// <param name="dwKeySize">The size of the key to use in bits.</param>
  /// <param name="parameters">The parameters to be passed to the cryptographic service provider (CSP).</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The CSP cannot be acquired. -or- The key cannot be created.</exception>
  public RSACryptoServiceProvider(int dwKeySize, CspParameters parameters);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSACryptoServiceProvider` class with the specified parameters.</summary>
  /// <param name="parameters">The parameters to be passed to the cryptographic service provider (CSP).</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The CSP cannot be acquired.</exception>
  public RSACryptoServiceProvider(CspParameters parameters);

  /// <summary>Decrypts data with the `System.Security.Cryptography.RSA` algorithm.</summary>
  /// <param name="rgb">The data to be decrypted.</param>
  /// <param name="fOAEP">`true` to perform direct `System.Security.Cryptography.RSA` decryption using OAEP padding; otherwise, `false` to use PKCS#1 v1.5 padding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired. -or- The `fOAEP` parameter is `true` and the length of the `rgb` parameter is greater than `System.Security.Cryptography.RSACryptoServiceProvider.KeySize`. -or- The key does not match the encrypted data. However, the exception wording may not be accurate. For example, it may say `Not enough storage is available to process this command`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`rgb` is `null`.</exception>
  /// <returns>The decrypted data, which is the original plain text before encryption.</returns>
  public byte[] Decrypt(byte[] rgb, bool fOAEP);

  /// <summary>Decrypts data that was previously encrypted with the `System.Security.Cryptography.RSA` algorithm by using the specified padding.</summary>
  /// <param name="data">The data to decrypt.</param>
  /// <param name="padding">The padding.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The padding mode is not supported.</exception>
  /// <returns>The decrypted data.</returns>
  public byte[] Decrypt(byte[] data, RSAEncryptionPadding padding);

  /// <summary>This method is not supported in the current version.</summary>
  /// <param name="rgb">The data to be decrypted.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported in the current version.</exception>
  /// <returns>The decrypted data, which is the original plain text before encryption.</returns>
  public byte[] DecryptValue(byte[] rgb);

  /// <summary>Encrypts data with the `System.Security.Cryptography.RSA` algorithm.</summary>
  /// <param name="rgb">The data to be encrypted.</param>
  /// <param name="fOAEP">`true` to perform direct `System.Security.Cryptography.RSA` encryption using OAEP padding (only available on a computer running Windows XP or later); otherwise, `false` to use PKCS#1 v1.5 padding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired. -or- The length of the `rgb` parameter is greater than the maximum allowed length.</exception>
  /// <exception cref="T:System.ArgumentNullException">`rgb` is `null`.</exception>
  /// <returns>The encrypted data.</returns>
  public byte[] Encrypt(byte[] rgb, bool fOAEP);

  /// <summary>Encrypts data with the `System.Security.Cryptography.RSA` algorithm using the specified padding.</summary>
  /// <param name="data">The data to encrypt.</param>
  /// <param name="padding">The padding.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The padding mode is not supported.</exception>
  /// <returns>The encrypted data.</returns>
  public byte[] Encrypt(byte[] data, RSAEncryptionPadding padding);

  /// <summary>This method is not supported in the current version.</summary>
  /// <param name="rgb">The data to be encrypted.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported in the current version.</exception>
  /// <returns>The encrypted data.</returns>
  public byte[] EncryptValue(byte[] rgb);

  /// <summary>Exports a blob containing the key information associated with an `System.Security.Cryptography.RSACryptoServiceProvider` object.</summary>
  /// <param name="includePrivateParameters">`true` to include the private key; otherwise, `false`.</param>
  /// <returns>A byte array containing the key information associated with an `System.Security.Cryptography.RSACryptoServiceProvider` object.</returns>
  public byte[] ExportCspBlob(bool includePrivateParameters);

  /// <summary>Exports the `System.Security.Cryptography.RSAParameters`.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key cannot be exported.</exception>
  /// <returns>The parameters for `System.Security.Cryptography.RSA`.</returns>
  public RSAParameters ExportParameters(bool includePrivateParameters);

  /// <summary>Imports a blob that represents RSA key information.</summary>
  /// <param name="keyBlob">A byte array that represents an RSA key blob.</param>
  public void ImportCspBlob(byte[] keyBlob);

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

  /// <summary>Imports the specified `System.Security.Cryptography.RSAParameters`.</summary>
  /// <param name="parameters">The parameters for `System.Security.Cryptography.RSA`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired. -or- The `parameters` parameter has missing fields.</exception>
  public void ImportParameters(RSAParameters parameters);

  /// <summary>Computes the hash value of a subset of the specified byte array using the specified hash algorithm, and signs the resulting hash value.</summary>
  /// <param name="buffer">The input data to hash and sign.</param>
  /// <param name="offset">The offset into the array from which to begin using data.</param>
  /// <param name="count">The number of bytes in the array to use as data.</param>
  /// <param name="halg">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">The `halg` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `halg` parameter is not a valid type.</exception>
  /// <returns>The `System.Security.Cryptography.RSA` signature for the specified data.</returns>
  public byte[] SignData(byte[] buffer, int offset, int count, object halg);

  /// <summary>Computes the hash value of the specified byte array using the specified hash algorithm, and signs the resulting hash value.</summary>
  /// <param name="buffer">The input data to hash and sign.</param>
  /// <param name="halg">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">The `halg` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `halg` parameter is not a valid type.</exception>
  /// <returns>The `System.Security.Cryptography.RSA` signature for the specified data.</returns>
  public byte[] SignData(byte[] buffer, object halg);

  /// <summary>Computes the hash value of the specified input stream using the specified hash algorithm, and signs the resulting hash value.</summary>
  /// <param name="inputStream">The input stream to hash and sign.</param>
  /// <param name="halg">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">The `halg` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `halg` parameter is not a valid type.</exception>
  /// <returns>The `System.Security.Cryptography.RSA` signature for the specified data.</returns>
  public byte[] SignData(Stream inputStream, object halg);

  /// <summary>Computes the signature for the specified hash value using the specified padding.</summary>
  /// <param name="hash">The hash value of the data to be signed.</param>
  /// <param name="hashAlgorithm">The hash algorithm name used to create the hash value of the data.</param>
  /// <param name="padding">The padding.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hash` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` does not equal `System.Security.Cryptography.RSASignaturePadding.Pkcs1`.</exception>
  /// <returns>The `System.Security.Cryptography.RSA` signature for the specified hash value.</returns>
  public byte[] SignHash(byte[] hash, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Computes the signature for the specified hash value.</summary>
  /// <param name="rgbHash">The hash value of the data to be signed.</param>
  /// <param name="str">The hash algorithm identifier (OID) used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rgbHash` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired. -or- There is no private key.</exception>
  /// <returns>The `System.Security.Cryptography.RSA` signature for the specified hash value.</returns>
  public byte[] SignHash(byte[] rgbHash, string str);

  /// <summary>Verifies that a digital signature is valid by determining the hash value in the signature using the provided public key and comparing it to the hash value of the provided data.</summary>
  /// <param name="buffer">The data that was signed.</param>
  /// <param name="halg">The name of the hash algorithm used to create the hash value of the data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <exception cref="T:System.ArgumentNullException">The `halg` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `halg` parameter is not a valid type.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] buffer, object halg, byte[] signature);

  /// <summary>Verifies that a digital signature is valid by determining the hash value in the signature using the specified hashing algorithm and padding, and comparing it to the provided hash value.</summary>
  /// <param name="hash">The hash value of the signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm name used to create the hash value.</param>
  /// <param name="padding">The padding.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hash` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` does not equal `System.Security.Cryptography.RSASignaturePadding.Pkcs1`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(byte[] hash, byte[] signature, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Verifies that a digital signature is valid by determining the hash value in the signature using the provided public key and comparing it to the provided hash value.</summary>
  /// <param name="rgbHash">The hash value of the signed data.</param>
  /// <param name="str">The hash algorithm identifier (OID) used to create the hash value of the data.</param>
  /// <param name="rgbSignature">The signature data to be verified.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rgbHash` parameter is `null`. -or- The `rgbSignature` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired. -or- The signature cannot be verified.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(byte[] rgbHash, string str, byte[] rgbSignature);
}
