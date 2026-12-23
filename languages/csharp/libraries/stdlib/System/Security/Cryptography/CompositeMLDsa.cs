using System.Security.Cryptography;

/// <summary>Represents a Composite ML-DSA key.</summary>
public class CompositeMLDsa {

  /// <summary>Gets the specific Composite ML-DSA algorithm for this key.</summary>
  public CompositeMLDsaAlgorithm Algorithm { get; }

  /// <summary>Gets a value indicating whether the current platform supports Composite ML-DSA.</summary>
  /// <returns>`true` if the current platform supports Composite ML-DSA; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Releases all resources used by the `System.Security.Cryptography.CompositeMLDsa` class.</summary>
  public void Dispose();

  /// <summary>Exports the private-key portion of the current key.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance cannot export a private key. -or- An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The Composite ML-DSA private key.</returns>
  public byte[] ExportCompositeMLDsaPrivateKey();

  /// <summary>Exports the private-key portion of the current key into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the Composite ML-DSA private key value.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`destination` wasn't large enough to hold the result. -or- An error occurred while exporting the key.</exception>
  /// <returns>The number of bytes written to the `destination` buffer.</returns>
  public int ExportCompositeMLDsaPrivateKey(Span<byte> destination);

  /// <summary>Exports the public-key portion of the current key.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The Composite ML-DSA public key.</returns>
  public byte[] ExportCompositeMLDsaPublicKey();

  /// <summary>Exports the public-key portion of the current key into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the Composite ML-DSA public key value.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`destination` was too not large enough to hold the result. -or- An error occurred while exporting the key.</exception>
  /// <returns>The number of bytes written to the `destination` buffer.</returns>
  public int ExportCompositeMLDsaPublicKey(Span<byte> destination);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pbeParameters` specifies a KDF that requires a char-based password. -or- `pbeParameters` does not represent a valid password-based encryption algorithm. -or- This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of the this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pbeParameters` does not represent a valid password-based encryption algorithm. -or- This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of the this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `pbeParameters` is `null`.</exception>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of the this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(string password, PbeParameters pbeParameters);

  /// <summary>Exports the current key in a PEM-encoded representation of the PKCS#8 EncryptedPrivateKeyInfo representation of this key, using a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pbeParameters` specifies a KDF that requires a char-based password. -or- `pbeParameters` does not represent a valid password-based encryption algorithm. -or- This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo.</returns>
  public string ExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters);

  /// <summary>Exports the current key in a PEM-encoded representation of the PKCS#8 EncryptedPrivateKeyInfo representation of this key, using a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pbeParameters` does not represent a valid password-based encryption algorithm. -or- This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo.</returns>
  public string ExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<char> password, PbeParameters pbeParameters);

  /// <summary>`Exports the current key in a PEM-encoded representation of the PKCS#8 EncryptedPrivateKeyInfo representation of this key, using a char-based password.`</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `pbeParameters` is `null`.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo.</returns>
  public string ExportEncryptedPkcs8PrivateKeyPem(string password, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 PrivateKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>A byte array containing the PKCS#8 PrivateKeyInfo representation of the this key.</returns>
  public byte[] ExportPkcs8PrivateKey();

  /// <summary>Exports the current key in a PEM-encoded representation of the PKCS#8 PrivateKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded representation of the PKCS#8 PrivateKeyInfo representation of the public-key portion of this key.</returns>
  public string ExportPkcs8PrivateKeyPem();

  /// <summary>Exports the public-key portion of the current key in the X.509 SubjectPublicKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>A byte array containing the X.509 SubjectPublicKeyInfo representation of the public-key portion of this key.</returns>
  public byte[] ExportSubjectPublicKeyInfo();

  /// <summary>Exports the public-key portion of the current key in a PEM-encoded representation of the X.509 SubjectPublicKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded representation of the X.509 SubjectPublicKeyInfo representation of the public-key portion of this key.</returns>
  public string ExportSubjectPublicKeyInfoPem();

  /// <summary>Generates a new Composite ML-DSA key.</summary>
  /// <param name="algorithm">An algorithm identifying what kind of Composite ML-DSA key to generate.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred generating the Composite ML-DSA key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support the specified Composite ML-DSA algorithm. Callers can use `System.Security.Cryptography.CompositeMLDsa.IsAlgorithmSupported(System.Security.Cryptography.CompositeMLDsaAlgorithm)` to determine if the algorithm is supported.</exception>
  /// <returns>The generated key.</returns>
  public static CompositeMLDsa GenerateKey(CompositeMLDsaAlgorithm algorithm);

  /// <summary>Imports a Composite ML-DSA private key.</summary>
  /// <param name="algorithm">The specific Composite ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of the public key.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportCompositeMLDsaPrivateKey(CompositeMLDsaAlgorithm algorithm, byte[] source);

  /// <summary>Imports a Composite ML-DSA private key.</summary>
  /// <param name="algorithm">The specific Composite ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of the public key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`source` length is the wrong size for the specified algorithm. -or- An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support the specified Composite ML-DSA algorithm. Callers can use `System.Security.Cryptography.CompositeMLDsa.IsAlgorithmSupported(System.Security.Cryptography.CompositeMLDsaAlgorithm)` to determine if the algorithm is supported.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportCompositeMLDsaPrivateKey(CompositeMLDsaAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports a Composite ML-DSA public key.</summary>
  /// <param name="algorithm">The specific Composite ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of the public key.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportCompositeMLDsaPublicKey(CompositeMLDsaAlgorithm algorithm, byte[] source);

  /// <summary>Imports a Composite ML-DSA public key.</summary>
  /// <param name="algorithm">The specific Composite ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of the public key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`source` length is the wrong size for the specified algorithm. -or- An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support the specified Composite ML-DSA algorithm. Callers can use `System.Security.Cryptography.CompositeMLDsa.IsAlgorithmSupported(System.Security.Cryptography.CompositeMLDsaAlgorithm)` to determine if the algorithm is supported.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportCompositeMLDsaPublicKey(CompositeMLDsaAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports a Composite ML-DSA private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The specified password is incorrect. -or- The EncryptedPrivateKeyInfo indicates the Key Derivation Function (KDF) to apply is the legacy PKCS#12 KDF, which requires `System.Char`-based passwords. -or- The value does not represent a Composite ML-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed. -or- The specified Composite ML-DSA algorithm is not supported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support Composite ML-DSA. Callers can use the `System.Security.Cryptography.CompositeMLDsa.IsSupported` property to determine if the platform supports Composite ML-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source);

  /// <summary>Imports a Composite ML-DSA private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="password">The password to use when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The specified password is incorrect. -or- The value does not represent a Composite ML-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed. -or- The specified Composite ML-DSA algorithm is not supported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support Composite ML-DSA. Callers can use the `System.Security.Cryptography.CompositeMLDsa.IsSupported` property to determine if the platform supports Composite ML-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, ReadOnlySpan<byte> source);

  /// <summary>Imports a Composite ML-DSA private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="password">The password to use when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportEncryptedPkcs8PrivateKey(string password, byte[] source);

  /// <summary>Imports a Composite ML-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not contain a PEM-encoded key with a recognized label. -or- `source` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `source` represent the key in a format that is not supported. -or- An error occurred while importing the key. -or- The specified Composite ML-DSA algorithm is not supported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support Composite ML-DSA. Callers can use the `System.Security.Cryptography.CompositeMLDsa.IsSupported` property to determine if the platform supports Composite ML-DSA.</exception>
  public static CompositeMLDsa ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<byte> passwordBytes);

  /// <summary>Imports a Composite ML-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not contain a PEM-encoded key with a recognized label. -or- `source` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `source` represent the key in a format that is not supported. -or- An error occurred while importing the key. -or- The specified Composite ML-DSA algorithm is not supported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support Composite ML-DSA. Callers can use the `System.Security.Cryptography.CompositeMLDsa.IsSupported` property to determine if the platform supports Composite ML-DSA.</exception>
  public static CompositeMLDsa ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<char> password);

  /// <summary>Imports a Composite ML-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `passwordBytes` is `null`.</exception>
  public static CompositeMLDsa ImportFromEncryptedPem(string source, byte[] passwordBytes);

  /// <summary>Imports a Composite ML-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `password` is `null`.</exception>
  public static CompositeMLDsa ImportFromEncryptedPem(string source, string password);

  /// <summary>Imports a Composite ML-DSA key from an RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The text of the PEM key to import.</param>
  /// <exception cref="T:System.ArgumentException">`source` contains an encrypted PEM-encoded key. -or- `source` contains multiple PEM-encoded Composite ML-DSA keys. -or- `source` contains no PEM-encoded Composite ML-DSA keys.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key. -or- The specified Composite ML-DSA algorithm is not supported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support Composite ML-DSA. Callers can use the `System.Security.Cryptography.CompositeMLDsa.IsSupported` property to determine if the platform supports Composite ML-DSA.</exception>
  /// <returns>The imported Composite ML-DSA key.</returns>
  public static CompositeMLDsa ImportFromPem(ReadOnlySpan<char> source);

  /// <summary>Imports a Composite ML-DSA key from an RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The text of the PEM key to import.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The imported Composite ML-DSA key.</returns>
  public static CompositeMLDsa ImportFromPem(string source);

  /// <summary>Imports a Composite ML-DSA private key from a PKCS#8 PrivateKeyInfo structure.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportPkcs8PrivateKey(byte[] source);

  /// <summary>Imports a Composite ML-DSA private key from a PKCS#8 PrivateKeyInfo structure.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 PrivateKeyInfo structure. -or- The PrivateKeyInfo value does not represent a Composite ML-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed. -or- The specified Composite ML-DSA algorithm is not supported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support Composite ML-DSA. Callers can use the `System.Security.Cryptography.CompositeMLDsa.IsSupported` property to determine if the platform supports Composite ML-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportPkcs8PrivateKey(ReadOnlySpan<byte> source);

  /// <summary>Imports a Composite ML-DSA public key from an X.509 SubjectPublicKeyInfo structure.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportSubjectPublicKeyInfo(byte[] source);

  /// <summary>Imports a Composite ML-DSA public key from an X.509 SubjectPublicKeyInfo structure.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-DER-encoded X.509 SubjectPublicKeyInfo structure. -or- The SubjectPublicKeyInfo value does not represent a Composite ML-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed. -or- The specified Composite ML-DSA algorithm is not supported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support Composite ML-DSA. Callers can use the `System.Security.Cryptography.CompositeMLDsa.IsSupported` property to determine if the platform supports Composite ML-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static CompositeMLDsa ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source);

  /// <summary>Determines whether the specified algorithm is supported by the current platform.</summary>
  /// <param name="algorithm">The `System.Security.Cryptography.CompositeMLDsaAlgorithm` to check for support.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <returns>`true` if the algorithm is supported; otherwise, `false`.</returns>
  public static bool IsAlgorithmSupported(CompositeMLDsaAlgorithm algorithm);

  /// <summary>Signs the specified data.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="context">An optional context-specific value to limit the scope of the signature. The default value is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a length in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The instance represents only a public key. -or- An error occurred while signing the data.</exception>
  /// <returns>The Composite ML-DSA signature of the specified data.</returns>
  public byte[] SignData(byte[] data, byte[] context = default);

  /// <summary>Signs the specified data, writing the signature into the provided buffer.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="destination">The buffer to receive the signature. Its length must be at least `System.Security.Cryptography.CompositeMLDsaAlgorithm.MaxSignatureSizeInBytes`.</param>
  /// <param name="context">An optional context-specific value to limit the scope of the signature. The default value is an empty buffer.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is less than `System.Security.Cryptography.CompositeMLDsaAlgorithm.MaxSignatureSizeInBytes` in length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a `System.ReadOnlySpan.Length` in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The instance represents only a public key. -or- An error occurred while signing the data.</exception>
  /// <returns>The number of bytes written to the `destination` buffer.</returns>
  public int SignData(ReadOnlySpan<byte> data, Span<byte> destination, ReadOnlySpan<byte> context = default);

  /// <summary>Attempts to export private key portion of the current key into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the private key value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportCompositeMLDsaPrivateKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export public key portion of the current key into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the public key value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportCompositeMLDsaPublicKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The buffer to receive the PKCS#8 EncryptedPrivateKeyInfo value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pbeParameters` specifies a KDF that requires a char-based password. -or- `pbeParameters` does not represent a valid password-based encryption algorithm. -or- This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The buffer to receive the PKCS#8 EncryptedPrivateKeyInfo value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pbeParameters` does not represent a valid password-based encryption algorithm. -or- This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>`Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a char-based password.`</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The buffer to receive the PKCS#8 EncryptedPrivateKeyInfo value.</param>
  /// <param name="bytesWritten">`When this method returns, contains the number of bytes written to the `destination` buffer.``This parameter is treated as uninitialized.`</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `pbeParameters` is `null`.</exception>
  /// <returns>``true` if `destination` was large enough to hold the result; otherwise, `false`.`</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(string password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 PrivateKeyInfo format into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the PKCS#8 PrivateKeyInfo value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportPkcs8PrivateKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the public-key portion of the current key in the X.509 SubjectPublicKeyInfo format into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the X.509 SubjectPublicKeyInfo value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportSubjectPublicKeyInfo(Span<byte> destination, out int bytesWritten);

  /// <summary>Verifies that the specified signature is valid for this key and the provided data.</summary>
  /// <param name="data">The data to verify.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="context">The context value which was provided during signing. The default value is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a length in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while verifying the data.</exception>
  /// <returns>`true` if the signature validates the data; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, byte[] signature, byte[] context = default);

  /// <summary>Verifies that the specified signature is valid for this key and the provided data.</summary>
  /// <param name="data">The data to verify.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="context">The context value which was provided during signing. The default value is an empty buffer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a `System.ReadOnlySpan.Length` in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while verifying the data.</exception>
  /// <returns>`true` if the signature validates the data; otherwise, `false`.</returns>
  public bool VerifyData(ReadOnlySpan<byte> data, ReadOnlySpan<byte> signature, ReadOnlySpan<byte> context = default);
}
