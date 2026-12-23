using System.Security.Cryptography;

/// <summary>Represents the abstract class from which elliptic-curve asymmetric algorithms can inherit.</summary>
public class ECAlgorithm : AsymmetricAlgorithm {

  /// <summary>Exports the current key in the ECPrivateKey format.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A byte array containing the ECPrivateKey representation of this key.</returns>
  public byte[] ExportECPrivateKey();

  /// <summary>Exports the current key in the ECPrivateKey format, PEM encoded.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>A string containing the PEM-encoded ECPrivateKey.</returns>
  public string ExportECPrivateKeyPem();

  /// <summary>When overridden in a derived class, exports the explicit `System.Security.Cryptography.ECParameters` for an ECCurve.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters, otherwise, `false`.</param>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation.</exception>
  /// <returns>The exported explicit parameters.</returns>
  public ECParameters ExportExplicitParameters(bool includePrivateParameters);

  /// <summary>When overridden in a derived class, exports the named or explicit `System.Security.Cryptography.ECParameters` for an ECCurve. If the curve has a name, the Curve property will contain named curve parameters otherwise it will contain explicit parameters.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters, otherwise, `false`.</param>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation.</exception>
  /// <returns>The exported parameters.</returns>
  public ECParameters ExportParameters(bool includePrivateParameters);

  /// <summary>When overridden in a derived class, generates a new public/private keypair for the specified curve.</summary>
  /// <param name="curve">The curve to use.</param>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation.</exception>
  public void GenerateKey(ECCurve curve);

  /// <summary>Imports the public/private keypair from an ECPrivateKey structure, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of an ECPrivateKey structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ImportParameters(System.Security.Cryptography.ECParameters)`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">` The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 ECPrivateKey structure.``-or-``The key import failed.`</exception>
  public void ImportECPrivateKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the public/private keypair from a PKCS#8 EncryptedPrivateKeyInfo structure after decrypting with a byte-based password, replacing the keys for this object.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`The password is incorrect.``-or-`` The contents of `source` indicate the Key Derivation Function (KDF) to apply is the legacy PKCS#12 KDF, which requires `char`-based passwords.``-or-`` The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure.``-or-`` The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance.``-or-`` The contents of `source` represent the key in a format that is not supported.``-or-``The algorithm-specific key import failed.`</exception>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ImportParameters(System.Security.Cryptography.ECParameters)`.</exception>
  public void ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the public/private keypair from a PKCS#8 EncryptedPrivateKeyInfo structure after decrypting with a byte-based password, replacing the keys for this object.</summary>
  /// <param name="password">The password to use when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">` The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure.``-or-`` The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance.``-or-`` The contents of `source` represent the key in a format that is not supported.``-or-``The algorithm-specific key import failed.`</exception>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ImportParameters(System.Security.Cryptography.ECParameters)`.</exception>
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

  /// <summary>When overridden in a derived class, imports the specified `System.Security.Cryptography.ECParameters`.</summary>
  /// <param name="parameters">The curve parameters.</param>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation.</exception>
  public void ImportParameters(ECParameters parameters);

  /// <summary>Imports the public/private keypair from a PKCS#8 PrivateKeyInfo structure after decryption, replacing the keys for this object.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ImportParameters(System.Security.Cryptography.ECParameters)`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">` The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 PrivateKeyInfo structure.``-or-`` The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance.``-or-``The contents of `source` represent the key in a format that is not supported.``-or-`` The algorithm-specific key import failed.`</exception>
  public void ImportPkcs8PrivateKey(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Imports the public key from an X.509 SubjectPublicKeyInfo structure after decryption, replacing the keys for this object</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <param name="bytesRead">When this method returns, contains a value that indicates the number of bytes read from `source`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ImportParameters(System.Security.Cryptography.ECParameters)`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">` The contents of `source` do not represent an ASN.1-DER-encoded X.509 SubjectPublicKeyInfo structure.``-or-`` The contents of `source` indicate the key is for an algorithm other than the algorithm represented by this instance.``-or-`` The contents of `source` represent the key in a format that is not supported.``-or-``The algorithm-specific key import failed.`</exception>
  public void ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source, out int bytesRead);

  /// <summary>Attempts to export the current key in the ECPrivateKey format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the ECPrivateKey data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ExportParameters(System.Boolean)`.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportECPrivateKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PEM-encoded ECPrivateKey format into a provided buffer.</summary>
  /// <param name="destination">The character span to receive the PEM-encoded ECPrivateKey data.</param>
  /// <param name="charsWritten">When this method returns, contains a value that indicates the number of characters written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportECPrivateKeyPem(Span<char> destination, out int charsWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The byte span to receive the PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ExportParameters(System.Boolean)`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">` The key could not be exported.``-or-```pbeParameters` indicates that `System.Security.Cryptography.PbeEncryptionAlgorithm.TripleDes3KeyPkcs12` should be used, which requires `char`-based passwords.`</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The byte span to receive the PKCS#8 EncryptedPrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ExportParameters(System.Boolean)`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 PrivateKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the PKCS#8 PrivateKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ExportParameters(System.Boolean)`.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportPkcs8PrivateKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the X.509 SubjectPublicKeyInfo format into a provided buffer.</summary>
  /// <param name="destination">The byte span to receive the X.509 SubjectPublicKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be exported.</exception>
  /// <exception cref="T:System.NotSupportedException">A derived class has not provided an implementation for `System.Security.Cryptography.ECAlgorithm.ExportParameters(System.Boolean)`.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportSubjectPublicKeyInfo(Span<byte> destination, out int bytesWritten);
}
