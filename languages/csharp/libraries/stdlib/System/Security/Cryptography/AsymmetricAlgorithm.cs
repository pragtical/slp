using System.Security.Cryptography;

/// <summary>Represents the abstract base class from which all implementations of asymmetric algorithms must inherit.</summary>
public class AsymmetricAlgorithm {

  /// <summary>When overridden in a derived class, gets the name of the key exchange algorithm. Otherwise, throws an `System.NotImplementedException`.</summary>
  /// <returns>The name of the key exchange algorithm.</returns>
  public string KeyExchangeAlgorithm { get; }

  /// <summary>Gets or sets the size, in bits, of the key modulus used by the asymmetric algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key modulus size is invalid.</exception>
  /// <returns>The size, in bits, of the key modulus used by the asymmetric algorithm.</returns>
  public int KeySize { get; set; }

  /// <summary>Gets the key sizes that are supported by the asymmetric algorithm.</summary>
  /// <returns>An array that contains the key sizes supported by the asymmetric algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>When implemented in a derived class, gets the name of the signature algorithm. Otherwise, always throws a `System.NotImplementedException`.</summary>
  /// <returns>The name of the signature algorithm.</returns>
  public string SignatureAlgorithm { get; }

  /// <summary>Releases all resources used by the `System.Security.Cryptography.AsymmetricAlgorithm` class.</summary>
  public void Clear();

  /// <summary>Creates a default cryptographic object used to perform the asymmetric algorithm.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core 2.0 - 3.1 and .NET 5 and later: In all cases.</exception>
  /// <returns>A new `System.Security.Cryptography.RSACryptoServiceProvider` instance, unless the default settings have been changed with the &lt;cryptoClass&gt; element.</returns>
  public static AsymmetricAlgorithm Create();

  /// <summary>Creates an instance of the specified implementation of an asymmetric algorithm.</summary>
  /// <param name="algName">The asymmetric algorithm implementation to use. The following table shows the valid values for the `algName` parameter and the algorithms they map to. ``` Parameter value`` Implements```` System.Security.Cryptography.AsymmetricAlgorithm```System.Security.Cryptography.AsymmetricAlgorithm````` RSA```System.Security.Cryptography.RSA````` System.Security.Cryptography.RSA```System.Security.Cryptography.RSA````` DSA```System.Security.Cryptography.DSA````` System.Security.Cryptography.DSA```System.Security.Cryptography.DSA````` ECDsa```System.Security.Cryptography.ECDsa````` ECDsaCng```System.Security.Cryptography.ECDsaCng````` System.Security.Cryptography.ECDsaCng```System.Security.Cryptography.ECDsaCng````` ECDH```System.Security.Cryptography.ECDiffieHellman````` ECDiffieHellman```System.Security.Cryptography.ECDiffieHellman````` ECDiffieHellmanCng```System.Security.Cryptography.ECDiffieHellmanCng````` System.Security.Cryptography.ECDiffieHellmanCng```System.Security.Cryptography.ECDiffieHellmanCng````</param>
  /// <returns>A new instance of the specified asymmetric algorithm implementation.</returns>
  public static AsymmetricAlgorithm Create(string algName);

  /// <summary>Releases all resources used by the current instance of the `System.Security.Cryptography.AsymmetricAlgorithm` class.</summary>
  public void Dispose();

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported. -or- `pbeParameters` indicates that `System.Security.Cryptography.PbeEncryptionAlgorithm.TripleDes3KeyPkcs12` should be used, which requires `System.Char`-based passwords.</exception>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a byte-based password, PEM encoded.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.NotImplementedException">An implementation for `System.Security.Cryptography.AsymmetricAlgorithm.ExportEncryptedPkcs8PrivateKey(System.ReadOnlySpan{System.Byte},System.Security.Cryptography.PbeParameters)` or `System.Security.Cryptography.AsymmetricAlgorithm.TryExportEncryptedPkcs8PrivateKey(System.ReadOnlySpan{System.Byte},System.Security.Cryptography.PbeParameters,System.Span{System.Byte},System.Int32@)` has not been provided.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo.</returns>
  public string ExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a char-based password, PEM encoded.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.NotImplementedException">An implementation for `System.Security.Cryptography.AsymmetricAlgorithm.ExportEncryptedPkcs8PrivateKey(System.ReadOnlySpan{System.Char},System.Security.Cryptography.PbeParameters)` or `System.Security.Cryptography.AsymmetricAlgorithm.TryExportEncryptedPkcs8PrivateKey(System.ReadOnlySpan{System.Char},System.Security.Cryptography.PbeParameters,System.Span{System.Byte},System.Int32@)` has not been provided.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo.</returns>
  public string ExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<char> password, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 PrivateKeyInfo format.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A byte array containing the PKCS#8 PrivateKeyInfo representation of this key.</returns>
  public byte[] ExportPkcs8PrivateKey();

  /// <summary>Exports the current key in the PKCS#8 PrivateKeyInfo format, PEM encoded.</summary>
  /// <exception cref="T:System.NotImplementedException">An implementation for `System.Security.Cryptography.AsymmetricAlgorithm.ExportPkcs8PrivateKey` or `System.Security.Cryptography.AsymmetricAlgorithm.TryExportPkcs8PrivateKey(System.Span{System.Byte},System.Int32@)` has not been provided.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#8 PrivateKeyInfo.</returns>
  public string ExportPkcs8PrivateKeyPem();

  /// <summary>Exports the public-key portion of the current key in the X.509 SubjectPublicKeyInfo format.</summary>
  /// <returns>A byte array containing the X.509 SubjectPublicKeyInfo representation of the public-key portion of this key.</returns>
  public byte[] ExportSubjectPublicKeyInfo();

  /// <summary>Exports the public-key portion of the current key in the X.509 SubjectPublicKeyInfo format, PEM encoded.</summary>
  /// <exception cref="T:System.NotImplementedException">An implementation for `System.Security.Cryptography.AsymmetricAlgorithm.ExportSubjectPublicKeyInfo` or `System.Security.Cryptography.AsymmetricAlgorithm.TryExportSubjectPublicKeyInfo(System.Span{System.Byte},System.Int32@)` has not been provided.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A string containing the PEM-encoded X.509 SubjectPublicKeyInfo.</returns>
  public string ExportSubjectPublicKeyInfoPem();

  /// <summary>When overridden in a derived class, reconstructs an `System.Security.Cryptography.AsymmetricAlgorithm` object from an XML string. Otherwise, throws a `System.NotImplementedException`.</summary>
  /// <param name="xmlString">The XML string to use to reconstruct the `System.Security.Cryptography.AsymmetricAlgorithm` object.</param>
  public void FromXmlString(string xmlString);

  /// <summary>When overridden in a derived class, imports the public/private keypair from a PKCS#8 EncryptedPrivateKeyInfo structure after decrypting with a byte-based password, replacing the keys for this object.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The contents of `source` indicate the Key Derivation Function (KDF) to apply is the legacy PKCS#12 KDF, which requires `System.Char`-based passwords. -or- The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overriden this member.</exception>
  public void ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>When overridden in a derived class, imports the public/private keypair from a PKCS#8 EncryptedPrivateKeyInfo structure after decrypting with a char-based password, replacing the keys for this object.</summary>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overriden this member.</exception>
  public void ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>When overridden in a derived class, imports an encrypted RFC 7468 PEM-encoded key, replacing the keys for this object.</summary>
  /// <param name="input">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overridden this member.</exception>
  /// <exception cref="T:System.ArgumentException">`input` does not contain a PEM-encoded key with a recognized label. -or- `input` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `input` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `input` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `input` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportFromEncryptedPem(ReadOnlySpan<char> input, ReadOnlySpan<byte> passwordBytes);

  /// <summary>When overridden in a derived class, imports an encrypted RFC 7468 PEM-encoded key, replacing the keys for this object.</summary>
  /// <param name="input">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overridden this member.</exception>
  /// <exception cref="T:System.ArgumentException">`input` does not contain a PEM-encoded key with a recognized label. -or- `input` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `input` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `input` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `input` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  public void ImportFromEncryptedPem(ReadOnlySpan<char> input, ReadOnlySpan<char> password);

  /// <summary>When overridden in a derived class, imports an RFC 7468 textually encoded key, replacing the keys for this object.</summary>
  /// <param name="input">The text of the PEM key to import.</param>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overridden this member.</exception>
  /// <exception cref="T:System.ArgumentException">`input` does not contain a PEM-encoded key with a recognized label. -or- `input` contains multiple PEM-encoded keys with a recognized label. -or- `input` contains an encrypted PEM-encoded key.</exception>
  public void ImportFromPem(ReadOnlySpan<char> input);

  /// <summary>When overriden in a derived class, imports the public/private keypair from a PKCS#8 PrivateKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 PrivateKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overriden this member.</exception>
  public void ImportPkcs8PrivateKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>When overriden in a derived class, imports the public key from an X.509 SubjectPublicKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-DER-encoded X.509 SubjectPublicKeyInfo structure. -or- The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The contents of `source` represent the key in a format that is not supported. -or- The algorithm-specific key import failed.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overriden this member.</exception>
  public void ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>When overridden in a derived class, creates and returns an XML string representation of the current `System.Security.Cryptography.AsymmetricAlgorithm` object. Otherwise, throws a `System.NotImplementedException`.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <returns>An XML string encoding of the current `System.Security.Cryptography.AsymmetricAlgorithm` object.</returns>
  public string ToXmlString(bool includePrivateParameters);

  /// <summary>When overridden in a derived class, attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The byte span to receive the PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported. -or- `pbeParameters` indicates that `System.Security.Cryptography.PbeEncryptionAlgorithm.TripleDes3KeyPkcs12` should be used, which requires `System.Char`-based passwords.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overriden this member.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>When overriden in a derived class, attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The byte span to receive the PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overriden this member.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a byte-based password, PEM encoded.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The character span to receive the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="charsWritten">When this method returns, contains a value that indicates the number of characters written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.NotImplementedException">An implementation for `System.Security.Cryptography.AsymmetricAlgorithm.TryExportEncryptedPkcs8PrivateKey(System.ReadOnlySpan{System.Byte},System.Security.Cryptography.PbeParameters,System.Span{System.Byte},System.Int32@)` has not been provided.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters, Span<char> destination, out int charsWritten);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a char-based password, PEM encoded.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The character span to receive the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="charsWritten">When this method returns, contains a value that indicates the number of characters written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.NotImplementedException">An implementation for `System.Security.Cryptography.AsymmetricAlgorithm.TryExportEncryptedPkcs8PrivateKey(System.ReadOnlySpan{System.Char},System.Security.Cryptography.PbeParameters,System.Span{System.Byte},System.Int32@)` has not been provided.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<char> password, PbeParameters pbeParameters, Span<char> destination, out int charsWritten);

  /// <summary>When overridden in a derived class, attempts to export the current key in the PKCS#8 PrivateKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the PKCS#8 PrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overriden this member.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportPkcs8PrivateKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PEM-encoded PKCS#8 PrivateKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The character span to receive the PEM-encoded PKCS#8 PrivateKeyInfo data.</param>
  /// <param name="charsWritten">When this method returns, contains a value that indicates the number of characters written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.NotImplementedException">An implementation for `System.Security.Cryptography.AsymmetricAlgorithm.TryExportPkcs8PrivateKey(System.Span{System.Byte},System.Int32@)` has not been provided.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportPkcs8PrivateKeyPem(Span<char> destination, out int charsWritten);

  /// <summary>When overridden in a derived class, attempts to export the current key in the X.509 SubjectPublicKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the X.509 SubjectPublicKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived type has not overriden this member.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportSubjectPublicKeyInfo(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PEM-encoded X.509 SubjectPublicKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The character span to receive the PEM-encoded X.509 SubjectPublicKeyInfo data.</param>
  /// <param name="charsWritten">When this method returns, contains a value that indicates the number of characters written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.NotImplementedException">An implementation for `System.Security.Cryptography.AsymmetricAlgorithm.TryExportSubjectPublicKeyInfo(System.Span{System.Byte},System.Int32@)` has not been provided.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportSubjectPublicKeyInfoPem(Span<char> destination, out int charsWritten);
}
