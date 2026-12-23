using System.Security.Cryptography;

/// <summary>Represents an ML-DSA key.</summary>
public class MLDsa {

  /// <summary>Gets the specific ML-DSA algorithm for this key.</summary>
  /// <returns>The specific ML-DSA algorithm for this key.</returns>
  public MLDsaAlgorithm Algorithm { get; }

  /// <summary>Gets a value indicating whether the current platform supports ML-DSA.</summary>
  /// <returns>`true` if the current platform supports ML-DSA; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Releases all resources used by the `System.Security.Cryptography.MLDsa` class.</summary>
  public void Dispose();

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

  /// <summary>Exports the current key in the FIPS 204 private key format.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance cannot export a private key. -or- An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The FIPS 204 private key.</returns>
  public byte[] ExportMLDsaPrivateKey();

  /// <summary>Exports the current key in the FIPS 204 private key format.</summary>
  /// <param name="destination">The buffer to receive the private key. Its length must be exactly `System.Security.Cryptography.MLDsaAlgorithm.PrivateKeySizeInBytes`.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is the incorrect length to receive the private key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  public void ExportMLDsaPrivateKey(Span<byte> destination);

  /// <summary>Exports the private seed in the FIPS 204 private seed format.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The FIPS 204 private seed.</returns>
  public byte[] ExportMLDsaPrivateSeed();

  /// <summary>Exports the private seed of the current key.</summary>
  /// <param name="destination">The buffer to receive the private seed. Its length must be exactly `System.Security.Cryptography.MLDsaAlgorithm.PrivateSeedSizeInBytes`.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is the incorrect length to receive the private seed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the private seed.</exception>
  public void ExportMLDsaPrivateSeed(Span<byte> destination);

  /// <summary>Exports the public-key portion of the current key in the FIPS 204 public key format.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The FIPS 204 public key.</returns>
  public byte[] ExportMLDsaPublicKey();

  /// <summary>Exports the public-key portion of the current key in the FIPS 204 public key format.</summary>
  /// <param name="destination">The buffer to receive the public key. Its length must be exactly `System.Security.Cryptography.MLDsaAlgorithm.PublicKeySizeInBytes`.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is the incorrect length to receive the public key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void ExportMLDsaPublicKey(Span<byte> destination);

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

  /// <summary>Generates a new ML-DSA key.</summary>
  /// <param name="algorithm">An algorithm identifying what kind of ML-DSA key to generate.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occured generating the ML-DSA key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-DSA. Callers can use the `System.Security.Cryptography.MLDsa.IsSupported` property to determine if the platform supports ML-DSA.</exception>
  /// <returns>The generated key.</returns>
  public static MLDsa GenerateKey(MLDsaAlgorithm algorithm);

  /// <summary>Imports an ML-DSA private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The specified password is incorrect. -or- The EncryptedPrivateKeyInfo indicates the Key Derivation Function (KDF) to apply is the legacy PKCS#12 KDF, which requires `System.Char`-based passwords. -or- The value does not represent an ML-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-DSA. Callers can use the `System.Security.Cryptography.MLDsa.IsSupported` property to determine if the platform supports ML-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-DSA private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="password">The password to use when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The specified password is incorrect. -or- The value does not represent an ML-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-DSA. Callers can use the `System.Security.Cryptography.MLDsa.IsSupported` property to determine if the platform supports ML-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-DSA private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="password">The password to use when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportEncryptedPkcs8PrivateKey(string password, byte[] source);

  /// <summary>Imports an ML-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not contain a PEM-encoded key with a recognized label. -or- `source` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `source` represent the key in a format that is not supported. -or- An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-DSA. Callers can use the `System.Security.Cryptography.MLDsa.IsSupported` property to determine if the platform supports ML-DSA.</exception>
  public static MLDsa ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<byte> passwordBytes);

  /// <summary>Imports an ML-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not contain a PEM-encoded key with a recognized label. -or- `source` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `source` represent the key in a format that is not supported. -or- An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-DSA. Callers can use the `System.Security.Cryptography.MLDsa.IsSupported` property to determine if the platform supports ML-DSA.</exception>
  public static MLDsa ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<char> password);

  /// <summary>Imports an ML-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `passwordBytes` is `null`.</exception>
  public static MLDsa ImportFromEncryptedPem(string source, byte[] passwordBytes);

  /// <summary>Imports an ML-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `password` is `null`.</exception>
  public static MLDsa ImportFromEncryptedPem(string source, string password);

  /// <summary>Imports an ML-DSA key from an RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The text of the PEM key to import.</param>
  /// <exception cref="T:System.ArgumentException">`source` contains an encrypted PEM-encoded key. -or- `source` contains multiple PEM-encoded ML-DSA keys. -or- `source` contains no PEM-encoded ML-DSA keys.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-DSA. Callers can use the `System.Security.Cryptography.MLDsa.IsSupported` property to determine if the platform supports ML-DSA.</exception>
  /// <returns>The imported ML-DSA key.</returns>
  public static MLDsa ImportFromPem(ReadOnlySpan<char> source);

  /// <summary>Imports an ML-DSA key from an RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The text of the PEM key to import.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The imported ML-DSA key.</returns>
  public static MLDsa ImportFromPem(string source);

  /// <summary>Imports an ML-DSA private key in the FIPS 204 private key format.</summary>
  /// <param name="algorithm">The specific ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of a FIPS 204 private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportMLDsaPrivateKey(MLDsaAlgorithm algorithm, byte[] source);

  /// <summary>Imports an ML-DSA private key in the FIPS 204 private key format.</summary>
  /// <param name="algorithm">The specific ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of a FIPS 204 private key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`algorithm` is not a valid ML-DSA algorithm identifier. -or- `source` is not the correct size for the specified algorithm. -or- An error occurred while importing the key.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportMLDsaPrivateKey(MLDsaAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-DSA private key from its private seed value.</summary>
  /// <param name="algorithm">The specific ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes the key seed.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportMLDsaPrivateSeed(MLDsaAlgorithm algorithm, byte[] source);

  /// <summary>Imports an ML-DSA private key from its private seed value.</summary>
  /// <param name="algorithm">The specific ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes the key seed.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`algorithm` is not a valid ML-DSA algorithm identifier. -or- `source` is not the correct size for the specified algorithm. -or- An error occurred while importing the key.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportMLDsaPrivateSeed(MLDsaAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-DSA public key in the FIPS 204 public key format.</summary>
  /// <param name="algorithm">The specific ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of a FIPS 204 public key.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportMLDsaPublicKey(MLDsaAlgorithm algorithm, byte[] source);

  /// <summary>Imports an ML-DSA public key in the FIPS 204 public key format.</summary>
  /// <param name="algorithm">The specific ML-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of a FIPS 204 public key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`algorithm` is not a valid ML-DSA algorithm identifier. -or- `source` is not the correct size for the specified algorithm. -or- An error occurred while importing the key.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportMLDsaPublicKey(MLDsaAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-DSA private key from a PKCS#8 PrivateKeyInfo structure.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportPkcs8PrivateKey(byte[] source);

  /// <summary>Imports an ML-DSA private key from a PKCS#8 PrivateKeyInfo structure.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 PrivateKeyInfo structure. -or- The PrivateKeyInfo value does not represent an ML-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-DSA. Callers can use the `System.Security.Cryptography.MLDsa.IsSupported` property to determine if the platform supports ML-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportPkcs8PrivateKey(ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-DSA public key from an X.509 SubjectPublicKeyInfo structure.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportSubjectPublicKeyInfo(byte[] source);

  /// <summary>Imports an ML-DSA public key from an X.509 SubjectPublicKeyInfo structure.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-DER-encoded X.509 SubjectPublicKeyInfo structure. -or- The SubjectPublicKeyInfo value does not represent an ML-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-DSA. Callers can use the `System.Security.Cryptography.MLDsa.IsSupported` property to determine if the platform supports ML-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static MLDsa ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source);

  /// <summary>Signs the specified data.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="context">An optional context-specific value to limit the scope of the signature. The default value is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a length in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The instance represents only a public key. -or- An error occurred while signing the data.</exception>
  /// <returns>ML-DSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, byte[] context = default);

  /// <summary>Signs the specified data, writing the signature into the provided buffer.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="destination">The buffer to receive the signature. Its length must be exactly `System.Security.Cryptography.MLDsaAlgorithm.SignatureSizeInBytes`.</param>
  /// <param name="context">An optional context-specific value to limit the scope of the signature. The default value is an empty buffer.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is the incorrect length to receive the signature.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a `System.ReadOnlySpan.Length` in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The instance represents only a public key. -or- An error occurred while signing the data.</exception>
  public void SignData(ReadOnlySpan<byte> data, Span<byte> destination, ReadOnlySpan<byte> context = default);

  /// <summary>Signs the specified externally computed signature mu (μ) value.</summary>
  /// <param name="externalMu">The signature mu value to sign.</param>
  /// <exception cref="T:System.ArgumentNullException">`externalMu` is `null`.</exception>
  /// <returns>ML-DSA signature for the specified mu value.</returns>
  public byte[] SignMu(byte[] externalMu);

  /// <summary>Signs the specified externally computed signature mu (μ) value.</summary>
  /// <param name="externalMu">The signature mu value to sign.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `externalMu` is the incorrect length for the signature mu value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The instance represents only a public key. -or- An error occurred while signing the hash.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not support signing with an externally computed mu value.</exception>
  /// <returns>ML-DSA signature for the specified mu value.</returns>
  public byte[] SignMu(ReadOnlySpan<byte> externalMu);

  /// <summary>Signs the specified externally computed signature mu (μ) value, writing the signature into the provided buffer.</summary>
  /// <param name="externalMu">The signature mu value to sign.</param>
  /// <param name="destination">The buffer to receive the signature. Its length must be exactly `System.Security.Cryptography.MLDsaAlgorithm.SignatureSizeInBytes`.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `externalMu` is the incorrect length for the signature mu value. -or- The buffer in `destination` is the incorrect length to receive the signature.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The instance represents only a public key. -or- An error occurred while signing the hash.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not support signing with an externally computed mu value.</exception>
  public void SignMu(ReadOnlySpan<byte> externalMu, Span<byte> destination);

  /// <summary>Signs the specified hash using the FIPS 204 pre-hash signing algorithm.</summary>
  /// <param name="hash">The hash to sign.</param>
  /// <param name="hashAlgorithmOid">The OID of the hash algorithm used to create the hash.</param>
  /// <param name="context">An optional context-specific value to limit the scope of the signature. The default value is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `hashAlgorithmOid` is `null`. An error occurred while verifying the data. `hashAlgorithmOid` is not a well-formed OID. -or- `hashAlgorithmOid` is a well-known algorithm and `hash` does not have the expected length. -or- The instance represents only a public key. -or- An error occurred while signing the hash.</exception>
  public byte[] SignPreHash(byte[] hash, string hashAlgorithmOid, byte[] context = default);

  /// <summary>Signs the specified hash using the FIPS 204 pre-hash signing algorithm, writing the signature into the provided buffer.</summary>
  /// <param name="hash">The hash to sign.</param>
  /// <param name="destination">The buffer to receive the signature. Its length must be exactly `System.Security.Cryptography.MLDsaAlgorithm.SignatureSizeInBytes`.</param>
  /// <param name="hashAlgorithmOid">The OID of the hash algorithm used to create the hash.</param>
  /// <param name="context">An optional context-specific value to limit the scope of the signature. The default value is an empty buffer.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithmOid` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is the incorrect length to receive the signature.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a `System.ReadOnlySpan.Length` in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithmOid` is not a well-formed OID. -or- `hashAlgorithmOid` is a well-known algorithm and `hash` does not have the expected length. -or- The instance represents only a public key. -or- An error occurred while signing the hash.</exception>
  public void SignPreHash(ReadOnlySpan<byte> hash, Span<byte> destination, string hashAlgorithmOid, ReadOnlySpan<byte> context = default);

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
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The instance represents only a public key. -or- An error occurred while verifying the data.</exception>
  /// <returns>`true` if the signature validates the data; otherwise, `false`.</returns>
  public bool VerifyData(ReadOnlySpan<byte> data, ReadOnlySpan<byte> signature, ReadOnlySpan<byte> context = default);

  /// <summary>Verifies that a digital signature is valid for the provided externally computed signature mu (μ) value.</summary>
  /// <param name="externalMu">The signature mu value.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <exception cref="T:System.ArgumentNullException">`externalMu` or `signature` is `null`.</exception>
  /// <returns>``true` if the digital signature is valid for the provided mu value; otherwise, `false`.`</returns>
  public bool VerifyMu(byte[] externalMu, byte[] signature);

  /// <summary>Verifies that a digital signature is valid for the provided externally computed signature mu (μ) value.</summary>
  /// <param name="externalMu">The signature mu value.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while verifying the mu value.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not support verification with an externally computed mu value.</exception>
  /// <returns>`true` if the digital signature is valid for the provided mu value; otherwise, `false`.</returns>
  public bool VerifyMu(ReadOnlySpan<byte> externalMu, ReadOnlySpan<byte> signature);

  /// <summary>Verifies that the specified FIPS 204 pre-hash signature is valid for this key and the provided hash.</summary>
  /// <param name="hash">The hash to verify.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithmOid">The OID of the hash algorithm used to create the hash.</param>
  /// <param name="context">The context value which was provided during signing. The default value is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `signature` or `hashAlgorithmOid` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a length in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithmOid` is not a well-formed OID. -or- `hashAlgorithmOid` is a well-known algorithm and `hash` does not have the expected length. -or- An error occurred while verifying the hash.</exception>
  /// <returns>`true` if the signature validates the hash; otherwise, `false`.</returns>
  public bool VerifyPreHash(byte[] hash, byte[] signature, string hashAlgorithmOid, byte[] context = default);

  /// <summary>Verifies that the specified FIPS 204 pre-hash signature is valid for this key and the provided hash.</summary>
  /// <param name="hash">The hash to verify.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithmOid">The OID of the hash algorithm used to create the hash.</param>
  /// <param name="context">The context value which was provided during signing. The default value is an empty buffer.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithmOid` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a `System.ReadOnlySpan.Length` in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithmOid` is not a well-formed OID. -or- `hashAlgorithmOid` is a well-known algorithm and `hash` does not have the expected length. -or- An error occurred while verifying the hash.</exception>
  /// <returns>`true` if the signature validates the hash; otherwise, `false`.</returns>
  public bool VerifyPreHash(ReadOnlySpan<byte> hash, ReadOnlySpan<byte> signature, string hashAlgorithmOid, ReadOnlySpan<byte> context = default);
}
