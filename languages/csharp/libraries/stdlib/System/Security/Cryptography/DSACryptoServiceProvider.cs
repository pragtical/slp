using System.Security.Cryptography;

/// <summary>Defines a wrapper object to access the cryptographic service provider (CSP) implementation of the `System.Security.Cryptography.DSA` algorithm. This class cannot be inherited.</summary>
public class DSACryptoServiceProvider : DSA {

  /// <summary>Gets a `System.Security.Cryptography.CspKeyContainerInfo` object that describes additional information about a cryptographic key pair.</summary>
  /// <returns>A `System.Security.Cryptography.CspKeyContainerInfo` object that describes additional information about a cryptographic key pair.</returns>
  public CspKeyContainerInfo CspKeyContainerInfo { get; }

  /// <summary>Gets the name of the key exchange algorithm.</summary>
  /// <returns>The name of the key exchange algorithm.</returns>
  public string KeyExchangeAlgorithm { get; }

  /// <summary>Gets the size of the key used by the asymmetric algorithm in bits.</summary>
  /// <returns>The size of the key used by the asymmetric algorithm.</returns>
  public int KeySize { get; }

  /// <summary>Gets the key sizes that are supported by the asymmetric algorithm.</summary>
  /// <returns>Only key sizes that match an entry in this array are supported by the asymmetric algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Gets or sets a value indicating whether the key should be persisted in the cryptographic service provider (CSP).</summary>
  /// <returns>`true` if the key should be persisted in the CSP; otherwise, `false`.</returns>
  public bool PersistKeyInCsp { get; set; }

  /// <summary>Gets a value that indicates whether the `System.Security.Cryptography.DSACryptoServiceProvider` object contains only a public key.</summary>
  /// <returns>`true` if the `System.Security.Cryptography.DSACryptoServiceProvider` object contains only a public key; otherwise, `false`.</returns>
  public bool PublicOnly { get; }

  /// <summary>Gets the name of the signature algorithm.</summary>
  /// <returns>The name of the signature algorithm.</returns>
  public string SignatureAlgorithm { get; }

  /// <summary>Gets or sets a value indicating whether the key should be persisted in the computer's key store instead of the user profile store.</summary>
  /// <returns>`true` if the key should be persisted in the computer key store; otherwise, `false`.</returns>
  public static bool UseMachineKeyStore { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSACryptoServiceProvider` class.</summary>
  public DSACryptoServiceProvider();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSACryptoServiceProvider` class with the specified key size.</summary>
  /// <param name="dwKeySize">The size of the key for the asymmetric algorithm in bits.</param>
  public DSACryptoServiceProvider(int dwKeySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSACryptoServiceProvider` class with the specified key size and parameters for the cryptographic service provider (CSP).</summary>
  /// <param name="dwKeySize">The size of the key for the cryptographic algorithm in bits.</param>
  /// <param name="parameters">The parameters for the CSP.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The CSP cannot be acquired. -or- The key cannot be created.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`dwKeySize` is out of range.</exception>
  public DSACryptoServiceProvider(int dwKeySize, CspParameters parameters);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSACryptoServiceProvider` class with the specified parameters for the cryptographic service provider (CSP).</summary>
  /// <param name="parameters">The parameters for the CSP.</param>
  public DSACryptoServiceProvider(CspParameters parameters);

  /// <summary>Creates the `System.Security.Cryptography.DSA` signature for the specified data.</summary>
  /// <param name="rgbHash">The data to be signed.</param>
  /// <returns>The digital signature for the specified data.</returns>
  public byte[] CreateSignature(byte[] rgbHash);

  /// <summary>Exports a blob containing the key information associated with a `System.Security.Cryptography.DSACryptoServiceProvider` object.</summary>
  /// <param name="includePrivateParameters">`true` to include the private key; otherwise, `false`.</param>
  /// <returns>A byte array containing the key information associated with a `System.Security.Cryptography.DSACryptoServiceProvider` object.</returns>
  public byte[] ExportCspBlob(bool includePrivateParameters);

  /// <summary>Exports the `System.Security.Cryptography.DSAParameters`.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key cannot be exported.</exception>
  /// <returns>The parameters for `System.Security.Cryptography.DSA`.</returns>
  public DSAParameters ExportParameters(bool includePrivateParameters);

  /// <summary>Imports a blob that represents DSA key information.</summary>
  /// <param name="keyBlob">A byte array that represents a DSA key blob.</param>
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

  /// <summary>Imports the specified `System.Security.Cryptography.DSAParameters`.</summary>
  /// <param name="parameters">The parameters for `System.Security.Cryptography.DSA`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired. -or- The `parameters` parameter has missing fields.</exception>
  public void ImportParameters(DSAParameters parameters);

  /// <summary>Computes the hash value of the specified byte array and signs the resulting hash value.</summary>
  /// <param name="buffer">The input data for which to compute the hash.</param>
  /// <returns>The `System.Security.Cryptography.DSA` signature for the specified data.</returns>
  public byte[] SignData(byte[] buffer);

  /// <summary>Signs a byte array from the specified start point to the specified end point.</summary>
  /// <param name="buffer">The input data to sign.</param>
  /// <param name="offset">The offset into the array from which to begin using data.</param>
  /// <param name="count">The number of bytes in the array to use as data.</param>
  /// <returns>The `System.Security.Cryptography.DSA` signature for the specified data.</returns>
  public byte[] SignData(byte[] buffer, int offset, int count);

  /// <summary>Computes the hash value of the specified input stream and signs the resulting hash value.</summary>
  /// <param name="inputStream">The input data for which to compute the hash.</param>
  /// <returns>The `System.Security.Cryptography.DSA` signature for the specified data.</returns>
  public byte[] SignData(Stream inputStream);

  /// <summary>Computes the signature for the specified hash value by encrypting it with the private key.</summary>
  /// <param name="rgbHash">The hash value of the data to be signed.</param>
  /// <param name="str">The name of the hash algorithm used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rgbHash` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired. -or- There is no private key.</exception>
  /// <returns>The `System.Security.Cryptography.DSA` signature for the specified hash value.</returns>
  public byte[] SignHash(byte[] rgbHash, string str);

  /// <summary>Verifies the specified signature data by comparing it to the signature computed for the specified data.</summary>
  /// <param name="rgbData">The data that was signed.</param>
  /// <param name="rgbSignature">The signature data to be verified.</param>
  /// <returns>`true` if the signature verifies as valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] rgbData, byte[] rgbSignature);

  /// <summary>Verifies the specified signature data by comparing it to the signature computed for the specified hash value.</summary>
  /// <param name="rgbHash">The hash value of the data to be signed.</param>
  /// <param name="str">The name of the hash algorithm used to create the hash value of the data.</param>
  /// <param name="rgbSignature">The signature data to be verified.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rgbHash` parameter is `null`. -or- The `rgbSignature` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired. -or- The signature cannot be verified.</exception>
  /// <returns>`true` if the signature verifies as valid; otherwise, `false`.</returns>
  public bool VerifyHash(byte[] rgbHash, string str, byte[] rgbSignature);

  /// <summary>Verifies the `System.Security.Cryptography.DSA` signature for the specified data.</summary>
  /// <param name="rgbHash">The data signed with `rgbSignature`.</param>
  /// <param name="rgbSignature">The signature to be verified for `rgbHash`.</param>
  /// <returns>`true` if `rgbSignature` matches the signature computed using the specified hash algorithm and key on `rgbHash`; otherwise, `false`.</returns>
  public bool VerifySignature(byte[] rgbHash, byte[] rgbSignature);
}
