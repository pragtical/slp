using System.Security.Cryptography;

/// <summary>Represents the base class from which all implementations of the `System.Security.Cryptography.RSA` algorithm inherit.</summary>
public class RSA : AsymmetricAlgorithm {

  /// <summary>Gets the name of the key exchange algorithm available with this implementation of `System.Security.Cryptography.RSA`.</summary>
  /// <returns>Returns "RSA".</returns>
  public string KeyExchangeAlgorithm { get; }

  /// <summary>Gets the name of the signature algorithm available with this implementation of `System.Security.Cryptography.RSA`.</summary>
  /// <returns>Returns "RSA".</returns>
  public string SignatureAlgorithm { get; }

  /// <summary>Creates an instance of the default implementation of the `System.Security.Cryptography.RSA` algorithm.</summary>
  /// <returns>A new instance of the default implementation of `System.Security.Cryptography.RSA`.</returns>
  public static RSA Create();

  /// <summary>Creates a new ephemeral RSA key with the specified key size.</summary>
  /// <param name="keySizeInBits">The key size, in bits.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`keySizeInBits` is not supported by the default implementation.</exception>
  /// <returns>A new ephemeral RSA key with the specified key size.</returns>
  public static RSA Create(int keySizeInBits);

  /// <summary>Creates a new ephemeral RSA key with the specified RSA key parameters.</summary>
  /// <param name="parameters">The parameters for the `System.Security.Cryptography.RSA` algorithm.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` does not represent a valid RSA key.</exception>
  /// <returns>A new ephemeral RSA key.</returns>
  public static RSA Create(RSAParameters parameters);

  /// <summary>Creates an instance of the specified implementation of `System.Security.Cryptography.RSA`.</summary>
  /// <param name="algName">The name of the implementation of `System.Security.Cryptography.RSA` to use.</param>
  /// <returns>A new instance of the specified implementation of `System.Security.Cryptography.RSA`.</returns>
  public static RSA Create(string algName);

  /// <summary>When overridden in a derived class, decrypts the input data using the specified padding mode.</summary>
  /// <param name="data">The data to decrypt.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `padding` is `null`.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived class must override this method.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- The length of `data` is not equal to the number of bytes for `System.Security.Cryptography.AsymmetricAlgorithm.KeySize`. -or- This instance represents only a public key. -or- The decryption operation failed.</exception>
  /// <returns>The decrypted data.</returns>
  public byte[] Decrypt(byte[] data, RSAEncryptionPadding padding);

  /// <summary>Decrypts the input data using the specified padding mode.</summary>
  /// <param name="data">The data to decrypt.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- The decryption operation failed.</exception>
  /// <exception cref="T:System.NotImplementedException">This implementation has not implemented one of `System.Security.Cryptography.RSA.Decrypt(System.Byte[],System.Security.Cryptography.RSAEncryptionPadding)` or `System.Security.Cryptography.RSA.TryDecrypt(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.RSAEncryptionPadding,System.Int32@)`.</exception>
  /// <returns>The decrypted data.</returns>
  public byte[] Decrypt(ReadOnlySpan<byte> data, RSAEncryptionPadding padding);

  /// <summary>Decrypts the input data using the specified padding mode.</summary>
  /// <param name="data">The data to decrypt.</param>
  /// <param name="destination">The buffer to receive the decrypted data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the decrypted data.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- The decryption operation failed.</exception>
  /// <exception cref="T:System.NotImplementedException">This implementation has not implemented one of `System.Security.Cryptography.RSA.Decrypt(System.Byte[],System.Security.Cryptography.RSAEncryptionPadding)` or `System.Security.Cryptography.RSA.TryDecrypt(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.RSAEncryptionPadding,System.Int32@)`.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int Decrypt(ReadOnlySpan<byte> data, Span<byte> destination, RSAEncryptionPadding padding);

  /// <summary>When overridden in a derived class, decrypts the input data using the private key.</summary>
  /// <param name="rgb">The cipher text to be decrypted.</param>
  /// <exception cref="T:System.NotSupportedException">This method call is not supported. This exception is thrown starting with the .NET Framework 4.6.</exception>
  /// <returns>The resulting decryption of the `rgb` parameter in plain text.</returns>
  public byte[] DecryptValue(byte[] rgb);

  /// <summary>When overridden in a derived class, encrypts the input data using the specified padding mode.</summary>
  /// <param name="data">The data to encrypt.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `padding` is `null`.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived class must override this method.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- The length of `data` is too long for the combination of `System.Security.Cryptography.AsymmetricAlgorithm.KeySize` and the selected padding. -or- The encryption operation failed.</exception>
  /// <returns>The encrypted data.</returns>
  public byte[] Encrypt(byte[] data, RSAEncryptionPadding padding);

  /// <summary>Encrypts the input data using the specified padding mode.</summary>
  /// <param name="data">The data to encrypt.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- The length of data is too long for the combination of `System.Security.Cryptography.AsymmetricAlgorithm.KeySize` and the selected padding. -or- The encryption operation failed.</exception>
  /// <exception cref="T:System.NotImplementedException">This implementation has not implemented one of `System.Security.Cryptography.RSA.Encrypt(System.Byte[],System.Security.Cryptography.RSAEncryptionPadding)` or `System.Security.Cryptography.RSA.TryEncrypt(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.RSAEncryptionPadding,System.Int32@)`.</exception>
  /// <returns>The encrypted data.</returns>
  public byte[] Encrypt(ReadOnlySpan<byte> data, RSAEncryptionPadding padding);

  /// <summary>Encrypts the input data using the specified padding mode.</summary>
  /// <param name="data">The data to encrypt.</param>
  /// <param name="destination">The buffer to receive the encrypted data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the encrypted data.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- The length of data is too long for the combination of `System.Security.Cryptography.AsymmetricAlgorithm.KeySize` and the selected padding. -or- The encryption operation failed.</exception>
  /// <exception cref="T:System.NotImplementedException">This implementation has not implemented one of `System.Security.Cryptography.RSA.Encrypt(System.Byte[],System.Security.Cryptography.RSAEncryptionPadding)` or `System.Security.Cryptography.RSA.TryEncrypt(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.RSAEncryptionPadding,System.Int32@)`.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int Encrypt(ReadOnlySpan<byte> data, Span<byte> destination, RSAEncryptionPadding padding);

  /// <summary>When overridden in a derived class, encrypts the input data using the public key.</summary>
  /// <param name="rgb">The plain text to be encrypted.</param>
  /// <exception cref="T:System.NotSupportedException">This method call is not supported. This exception is thrown starting with the .NET Framework 4.6.</exception>
  /// <returns>The resulting encryption of the `rgb` parameter as cipher text.</returns>
  public byte[] EncryptValue(byte[] rgb);

  /// <summary>When overridden in a derived class, exports the `System.Security.Cryptography.RSAParameters`.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The parameters could not be exported.</exception>
  /// <returns>The parameters for `System.Security.Cryptography.RSA`.</returns>
  public RSAParameters ExportParameters(bool includePrivateParameters);

  /// <summary>Exports the current key in the PKCS#1 RSAPrivateKey format.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A byte array containing the PKCS#1 RSAPrivateKey representation of this key.</returns>
  public byte[] ExportRSAPrivateKey();

  /// <summary>Exports the current key in the PKCS#1 RSAPrivateKey format, PEM encoded.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#1 RSAPrivateKey.</returns>
  public string ExportRSAPrivateKeyPem();

  /// <summary>Exports the public-key portion of the current key in the PKCS#1 RSAPublicKey format.</summary>
  /// <returns>A byte array containing the PKCS#1 RSAPublicKey representation of this key.</returns>
  public byte[] ExportRSAPublicKey();

  /// <summary>Exports the public-key portion of the current key in the PKCS#1 RSAPublicKey format, PEM encoded.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#1 RSAPublicKey.</returns>
  public string ExportRSAPublicKeyPem();

  /// <summary>Initializes an `System.Security.Cryptography.RSA` object from the key information from an XML string.</summary>
  /// <param name="xmlString">The XML string containing `System.Security.Cryptography.RSA` key information.</param>
  /// <exception cref="T:System.ArgumentNullException">The `xmlString` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The format of the `xmlString` parameter is not valid.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  public void FromXmlString(string xmlString);

  /// <summary>Gets the maximum number of bytes an RSA operation can produce.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`System.Security.Cryptography.AsymmetricAlgorithm.KeySize` returned a value that is not a possible RSA key size.</exception>
  /// <returns>The maximum number of bytes an RSA operation can produce.</returns>
  public int GetMaxOutputSize();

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

  /// <summary>When overridden in a derived class, imports the specified `System.Security.Cryptography.RSAParameters`.</summary>
  /// <param name="parameters">The parameters for `System.Security.Cryptography.RSA`.</param>
  public void ImportParameters(RSAParameters parameters);

  /// <summary>Imports the public/private keypair from a PKCS#8 PrivateKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 PrivateKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportPkcs8PrivateKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the public/private keypair from a PKCS#1 RSAPrivateKey structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of a PKCS#1 RSAPrivateKey structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#1 RSAPrivateKey structure. -or- The key import failed.</exception>
  public void ImportRSAPrivateKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the public key from a PKCS#1 RSAPublicKey structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of a PKCS#1 RSAPublicKey structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#1 RSAPublicKey structure. -or- The key import failed.</exception>
  public void ImportRSAPublicKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the public key from an X.509 SubjectPublicKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-DER-encoded X.509 SubjectPublicKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Computes the hash value of a portion of the specified byte array using the specified hash algorithm and padding mode, and signs the resulting hash value.</summary>
  /// <param name="data">The input data to hash and sign.</param>
  /// <param name="offset">The offset into the array at which to begin using data.</param>
  /// <param name="count">The number of bytes in the array to use as data.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <returns>The RSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, int offset, int count, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Computes the hash value of the specified byte array using the specified hash algorithm and padding mode, and signs the resulting hash value.</summary>
  /// <param name="data">The input data to hash and sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <returns>The RSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Computes the hash value of the specified stream using the specified hash algorithm and padding mode, and signs the resulting hash value.</summary>
  /// <param name="data">The input stream to hash and sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <returns>The RSA signature for the specified data.</returns>
  public byte[] SignData(Stream data, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Computes the hash value of the specified data and signs it.</summary>
  /// <param name="data">The input data to hash and sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` or `hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is an empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <exception cref="T:System.NotImplementedException">This implementation has not implemented one of `System.Security.Cryptography.RSA.TrySignData(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding,System.Int32@)`, `System.Security.Cryptography.RSA.TrySignHash(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding,System.Int32@)`, or `System.Security.Cryptography.RSA.SignHash(System.Byte[],System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding)`.</exception>
  /// <returns>The RSA signature for the specified data.</returns>
  public byte[] SignData(ReadOnlySpan<byte> data, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Computes the hash of the provided data with the specified algorithm and sign the hash with the current key, writing the signature into a provided buffer.</summary>
  /// <param name="data">The input data to hash and sign.</param>
  /// <param name="destination">The buffer to receive the RSA signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` or `hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is an empty string. -or- The buffer in `destination` is too small to hold the signature.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <exception cref="T:System.NotImplementedException">This implementation has not implemented one of `System.Security.Cryptography.RSA.TrySignData(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding,System.Int32@)`, `System.Security.Cryptography.RSA.TrySignHash(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding,System.Int32@)`, or `System.Security.Cryptography.RSA.SignHash(System.Byte[],System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding)`.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int SignData(ReadOnlySpan<byte> data, Span<byte> destination, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>When overridden in a derived class, computes the signature for the specified hash value using the specified padding.</summary>
  /// <param name="hash">The hash value of the data to be signed.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <param name="padding">The padding.</param>
  /// <exception cref="T:System.NotImplementedException">A derived class must override this method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <returns>The RSA signature for the specified hash value.</returns>
  public byte[] SignHash(byte[] hash, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Computes the signature for the specified hash value using the specified padding.</summary>
  /// <param name="hash">The hash value of the data to be signed.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash of `hash`.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` or `hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is an empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <exception cref="T:System.NotImplementedException">This implementation has not implemented one of `System.Security.Cryptography.RSA.TrySignHash(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding,System.Int32@)` or `System.Security.Cryptography.RSA.SignHash(System.Byte[],System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding)`.</exception>
  /// <returns>The RSA signature for the specified hash value.</returns>
  public byte[] SignHash(ReadOnlySpan<byte> hash, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Signs the hash with the current key, writing the signature into a provided buffer.</summary>
  /// <param name="hash">The hash value of the data to be signed.</param>
  /// <param name="destination">The buffer to receive the RSA signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash of `hash`.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` or `hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is an empty string. -or- The buffer in `destination` is too small to hold the signature.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <exception cref="T:System.NotImplementedException">This implementation has not implemented one of `System.Security.Cryptography.RSA.TrySignHash(System.ReadOnlySpan{System.Byte},System.Span{System.Byte},System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding,System.Int32@)` or `System.Security.Cryptography.RSA.SignHash(System.Byte[],System.Security.Cryptography.HashAlgorithmName,System.Security.Cryptography.RSASignaturePadding)`.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int SignHash(ReadOnlySpan<byte> hash, Span<byte> destination, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Creates and returns an XML string containing the key of the current `System.Security.Cryptography.RSA` object.</summary>
  /// <param name="includePrivateParameters">`true` to include a public and private RSA key; `false` to include only the public key.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>An XML string containing the key of the current `System.Security.Cryptography.RSA` object.</returns>
  public string ToXmlString(bool includePrivateParameters);

  /// <summary>Attempts to decrypt the input data using the specified padding mode, writing the result into a provided buffer.</summary>
  /// <param name="data">The data to decrypt.</param>
  /// <param name="destination">The buffer to receive the decrypted data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- The length of `data` is not equal to the number of bytes for `System.Security.Cryptography.AsymmetricAlgorithm.KeySize`. -or- This instance represents only a public key. -or- The decryption operation failed.</exception>
  /// <returns>`true` if `destination` is long enough to receive the decrypted data; otherwise, `false`.</returns>
  public bool TryDecrypt(ReadOnlySpan<byte> data, Span<byte> destination, RSAEncryptionPadding padding, out int bytesWritten);

  /// <summary>Attempts to encrypt the input data with a specified padding mode into a provided buffer.</summary>
  /// <param name="data">The data to encrypt.</param>
  /// <param name="destination">The buffer to receive the encrypted data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- The length of `data` is too long for the combination of `System.Security.Cryptography.AsymmetricAlgorithm.KeySize` and the selected padding. -or- The encryption operation failed.</exception>
  /// <returns>`true` if `destination` is long enough to receive the encrypted data; otherwise, `false`.</returns>
  public bool TryEncrypt(ReadOnlySpan<byte> data, Span<byte> destination, RSAEncryptionPadding padding, out int bytesWritten);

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

  /// <summary>Attempts to export the current key in the PKCS#1 RSAPrivateKey format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the PKCS#1 RSAPrivateKey data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportRSAPrivateKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PEM-encoded PKCS#1 RSAPrivateKey format into a provided buffer.</summary>
  /// <param name="destination">The character span to receive the PEM-encoded PKCS#1 RSAPrivateKey data.</param>
  /// <param name="charsWritten">When this method returns, contains a value that indicates the number of characters written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportRSAPrivateKeyPem(Span<char> destination, out int charsWritten);

  /// <summary>Attempts to export the current key in the PKCS#1 RSAPublicKey format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the PKCS#1 RSAPublicKey data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportRSAPublicKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PEM-encoded PKCS#1 RSAPublicKey format into a provided buffer.</summary>
  /// <param name="destination">The character span to receive the PEM-encoded PKCS#1 RSAPublicKey data.</param>
  /// <param name="charsWritten">When this method returns, contains a value that indicates the number of characters written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportRSAPublicKeyPem(Span<char> destination, out int charsWritten);

  /// <summary>Attempts to export the current key in the X.509 SubjectPublicKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the X.509 SubjectPublicKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportSubjectPublicKeyInfo(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to hash the provided data with the specified algorithm and sign the hash with the current key, writing the signature into a provided buffer.</summary>
  /// <param name="data">The input data to hash and sign.</param>
  /// <param name="destination">The buffer to receive the RSA signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <returns>`true` if `destination` is long enough to receive the RSA signature; otherwise, `false`.</returns>
  public bool TrySignData(ReadOnlySpan<byte> data, Span<byte> destination, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding, out int bytesWritten);

  /// <summary>Attempts to sign the hash with the current key, writing the signature into a provided buffer.</summary>
  /// <param name="hash">The hash value of the data to be signed.</param>
  /// <param name="destination">The buffer to receive the RSA signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <param name="padding">The padding.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation. -or- This instance represents only a public key. -or- An error occurred creating the signature.</exception>
  /// <returns>`true` if `destination` is long enough to receive the RSA signature; otherwise, `false`.</returns>
  public bool TrySignHash(ReadOnlySpan<byte> hash, Span<byte> destination, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding, out int bytesWritten);

  /// <summary>Verifies that a digital signature is valid by calculating the hash value of the specified data using the specified hash algorithm and padding, and comparing it to the provided signature.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `signature` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, byte[] signature, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Verifies that a digital signature is valid by calculating the hash value of the data in a portion of a byte array using the specified hash algorithm and padding, and comparing it to the provided signature.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="offset">The starting index at which to compute the hash.</param>
  /// <param name="count">The number of bytes to hash.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `signature` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, int offset, int count, byte[] signature, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Verifies that a digital signature is valid by calculating the hash value of the specified stream using the specified hash algorithm and padding, and comparing it to the provided signature.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `signature` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(Stream data, byte[] signature, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Verifies that a digital signature is valid by calculating the hash value of the specified data using the specified hash algorithm and padding, and comparing it to the provided signature.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(ReadOnlySpan<byte> data, ReadOnlySpan<byte> signature, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Verifies that a digital signature is valid by determining the hash value in the signature using the specified hash algorithm and padding, and comparing it to the provided hash value.</summary>
  /// <param name="hash">The hash value of the signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.NotImplementedException">A derived class must override this method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(byte[] hash, byte[] signature, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Verifies that a digital signature is valid by determining the hash value in the signature using the specified hash algorithm and padding, and comparing it to the provided hash value.</summary>
  /// <param name="hash">The hash value of the signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value.</param>
  /// <param name="padding">The padding mode.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`padding` is unknown, or not supported by this implementation.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(ReadOnlySpan<byte> hash, ReadOnlySpan<byte> signature, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);
}
