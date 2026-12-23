using System.Security.Cryptography;

/// <summary>Provides a Cryptography Next Generation (CNG) implementation of the Digital Signature Algorithm (DSA).</summary>
public class DSACng : DSA {

  /// <summary>Gets the key that will be used by the `System.Security.Cryptography.DSACng` object for any cryptographic operation that it performs.</summary>
  /// <returns>The key used by the `System.Security.Cryptography.DSACng` object to perform cryptographic operations.</returns>
  public CngKey Key { get; }

  /// <summary>Gets the name of the key exchange algorithm.</summary>
  /// <returns>Always `null`.</returns>
  public string KeyExchangeAlgorithm { get; }

  /// <summary>Gets the key sizes, in bits, that are supported by the DSA algorithm.</summary>
  /// <returns>An array that contains the key sizes supported by the algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Gets the name of the signature algorithm.</summary>
  /// <returns>The string "DSA".</returns>
  public string SignatureAlgorithm { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSACng` class with a random 2,048-bit key pair.</summary>
  public DSACng();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSACng` class with a randomly generated key of the specified size.</summary>
  /// <param name="keySize">The size of the key to generate in bits.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`keySize` is not valid.</exception>
  public DSACng(int keySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSACng` class with the specified key.</summary>
  /// <param name="key">The key to use for DSA operations.</param>
  /// <exception cref="T:System.ArgumentException">`key` is not a valid DSA key.</exception>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public DSACng(CngKey key);

  /// <summary>Creates the `System.Security.Cryptography.DSA` signature for the specified data.</summary>
  /// <param name="rgbHash">The hash value to be signed.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbHash` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance represents only a public key. -or- An error occurred during signature creation.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`rgbHash` is shorter in length than the Q value of the DSA key.</exception>
  /// <returns>The digital signature for the specified data.</returns>
  public byte[] CreateSignature(byte[] rgbHash);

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

  /// <summary>Exports the DSA algorithm parameters.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">DSA key is not a valid public or private key.</exception>
  /// <returns>The DSA algorithm parameters.</returns>
  public DSAParameters ExportParameters(bool includePrivateParameters);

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
  /// <param name="parameters">The DSA parameters.</param>
  /// <exception cref="T:System.ArgumentException">The specified DSA parameters are not valid.</exception>
  public void ImportParameters(DSAParameters parameters);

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

  /// <summary>Verifies if the specified digital signature matches the specified hash.</summary>
  /// <param name="rgbHash">The signed hash.</param>
  /// <param name="rgbSignature">The digital signature to be verified.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbHash` or `rgbSignature` is `null`.</exception>
  /// <returns>`true` if `rgbSignature` matches the signature computed using the specified hash; otherwise, `false`.</returns>
  public bool VerifySignature(byte[] rgbHash, byte[] rgbSignature);
}
