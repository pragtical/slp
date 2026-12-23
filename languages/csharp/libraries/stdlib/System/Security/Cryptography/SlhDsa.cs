using System.Security.Cryptography;

/// <summary>Represents an SLH-DSA key.</summary>
public class SlhDsa {

  /// <summary>Gets the specific SLH-DSA algorithm for this key.</summary>
  /// <returns>The specific SLH-DSA algorithm for this key.</returns>
  public SlhDsaAlgorithm Algorithm { get; }

  /// <summary>Gets a value indicating whether the current platform supports SLH-DSA.</summary>
  /// <returns>`true` if the current platform supports SLH-DSA; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Releases all resources used by the `System.Security.Cryptography.SlhDsa` class.</summary>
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

  /// <summary>Exports the current key in the PKCS#8 PrivateKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>A byte array containing the PKCS#8 PrivateKeyInfo representation of the this key.</returns>
  public byte[] ExportPkcs8PrivateKey();

  /// <summary>Exports the current key in a PEM-encoded representation of the PKCS#8 PrivateKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded representation of the PKCS#8 PrivateKeyInfo.</returns>
  public string ExportPkcs8PrivateKeyPem();

  /// <summary>Exports the current key in the FIPS 205 private key format.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance cannot export a private key. -or- An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The FIPS 205 private key.</returns>
  public byte[] ExportSlhDsaPrivateKey();

  /// <summary>Exports the current key in the FIPS 205 private key format.</summary>
  /// <param name="destination">The buffer to receive the private key. Its length must be exactly `System.Security.Cryptography.SlhDsaAlgorithm.PrivateKeySizeInBytes`.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is the incorrect length to receive the private key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance cannot export a private key. -or- An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void ExportSlhDsaPrivateKey(Span<byte> destination);

  /// <summary>Exports the public-key portion of the current key in the FIPS 205 public key format.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The FIPS 205 public key.</returns>
  public byte[] ExportSlhDsaPublicKey();

  /// <summary>Exports the public-key portion of the current key in the FIPS 205 public key format.</summary>
  /// <param name="destination">The buffer to receive the public key. Its length must be exactly `System.Security.Cryptography.SlhDsaAlgorithm.PublicKeySizeInBytes`.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is the incorrect length to receive the public key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void ExportSlhDsaPublicKey(Span<byte> destination);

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

  /// <summary>Generates a new SLH-DSA key for the specified algorithm.</summary>
  /// <param name="algorithm">An algorithm identifying what kind of SLH-DSA key to generate.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred generating the SLH-DSA key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  /// <returns>The generated object.</returns>
  public static SlhDsa GenerateKey(SlhDsaAlgorithm algorithm);

  /// <summary>Imports an SLH-DSA private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The specified password is incorrect. -or- The EncryptedPrivateKeyInfo indicates the Key Derivation Function (KDF) to apply is the legacy PKCS#12 KDF, which requires `System.Char`-based passwords. -or- The value does not represent an SLH-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source);

  /// <summary>Imports an SLH-DSA private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="password">The password to use when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The specified password is incorrect. -or- The value does not represent an SLH-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, ReadOnlySpan<byte> source);

  /// <summary>Imports an SLH-DSA private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="password">The password to use when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportEncryptedPkcs8PrivateKey(string password, byte[] source);

  /// <summary>Imports an SLH-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not contain a PEM-encoded key with a recognized label. -or- `source` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `source` represent the key in a format that is not supported. -or- An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  public static SlhDsa ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<byte> passwordBytes);

  /// <summary>Imports an SLH-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not contain a PEM-encoded key with a recognized label. -or- `source` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `source` represent the key in a format that is not supported. -or- An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  public static SlhDsa ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<char> password);

  /// <summary>Imports an SLH-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `passwordBytes` is `null`.</exception>
  public static SlhDsa ImportFromEncryptedPem(string source, byte[] passwordBytes);

  /// <summary>Imports an SLH-DSA key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `password` is `null`.</exception>
  public static SlhDsa ImportFromEncryptedPem(string source, string password);

  /// <summary>Imports an SLH-DSA key from an RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The text of the PEM key to import.</param>
  /// <exception cref="T:System.ArgumentException">`source` contains an encrypted PEM-encoded key. -or- `source` contains multiple PEM-encoded SLH-DSA keys. -or- `source` contains no PEM-encoded SLH-DSA keys.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  /// <returns>The imported SLH-DSA key.</returns>
  public static SlhDsa ImportFromPem(ReadOnlySpan<char> source);

  /// <summary>Imports an SLH-DSA key from an RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The text of the PEM key to import.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The imported SLH-DSA key.</returns>
  public static SlhDsa ImportFromPem(string source);

  /// <summary>Imports an SLH-DSA private key from a PKCS#8 PrivateKeyInfo structure.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportPkcs8PrivateKey(byte[] source);

  /// <summary>Imports an SLH-DSA private key from a PKCS#8 PrivateKeyInfo structure.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 PrivateKeyInfo structure. -or- The PrivateKeyInfo value does not represent an SLH-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportPkcs8PrivateKey(ReadOnlySpan<byte> source);

  /// <summary>Imports an SLH-DSA private key in the FIPS 205 private key format.</summary>
  /// <param name="algorithm">The specific SLH-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of a FIPS 205 private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportSlhDsaPrivateKey(SlhDsaAlgorithm algorithm, byte[] source);

  /// <summary>Imports an SLH-DSA private key in the FIPS 205 private key format.</summary>
  /// <param name="algorithm">The specific SLH-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of a FIPS 205 private key.</param>
  /// <exception cref="T:System.ArgumentException">`source` has a length that is not valid for the SLH-DSA algorithm.</exception>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportSlhDsaPrivateKey(SlhDsaAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports an SLH-DSA public key in the FIPS 205 public key format.</summary>
  /// <param name="algorithm">The specific SLH-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of a FIPS 205 public key.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` or `source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportSlhDsaPublicKey(SlhDsaAlgorithm algorithm, byte[] source);

  /// <summary>Imports an SLH-DSA public key in the FIPS 205 public key format.</summary>
  /// <param name="algorithm">The specific SLH-DSA algorithm for this key.</param>
  /// <param name="source">The bytes of a FIPS 205 public key.</param>
  /// <exception cref="T:System.ArgumentException">`source` has a length that is not valid for the SLH-DSA algorithm.</exception>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportSlhDsaPublicKey(SlhDsaAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports an SLH-DSA public key from an X.509 SubjectPublicKeyInfo structure.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportSubjectPublicKeyInfo(byte[] source);

  /// <summary>Imports an SLH-DSA public key from an X.509 SubjectPublicKeyInfo structure.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-DER-encoded X.509 SubjectPublicKeyInfo structure. -or- The SubjectPublicKeyInfo value does not represent an SLH-DSA key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SLH-DSA. Callers can use the `System.Security.Cryptography.SlhDsa.IsSupported` property to determine if the platform supports SLH-DSA.</exception>
  /// <returns>The imported key.</returns>
  public static SlhDsa ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source);

  /// <summary>Signs the specified data.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="context">An optional context-specific value to limit the scope of the signature. The default value is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a length in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The instance represents only a public key. -or- An error occurred while signing the data.</exception>
  public byte[] SignData(byte[] data, byte[] context = default);

  /// <summary>Signs the specified data, writing the signature into the provided buffer.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="destination">The buffer to receive the signature. Its length must be exactly `System.Security.Cryptography.SlhDsaAlgorithm.SignatureSizeInBytes`.</param>
  /// <param name="context">An optional context-specific value to limit the scope of the signature. The default value is an empty buffer.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is the incorrect length to receive the signature.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a `System.ReadOnlySpan.Length` in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The instance represents only a public key. -or- An error occurred while signing the data.</exception>
  public void SignData(ReadOnlySpan<byte> data, Span<byte> destination, ReadOnlySpan<byte> context = default);

  /// <summary>Signs the specified hash using the FIPS 205 pre-hash signing algorithm.</summary>
  /// <param name="hash">The hash to sign.</param>
  /// <param name="hashAlgorithmOid">The OID of the hash algorithm used to create the hash.</param>
  /// <param name="context">An optional context-specific value to limit the scope of the signature. The default value is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `hashAlgorithmOid` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`context` has a length in excess of 255 bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithmOid` is not a well-formed OID. -or- `hashAlgorithmOid` is a well-known algorithm and `hash` does not have the expected length. -or- The instance represents only a public key. -or- An error occurred while signing the hash.</exception>
  public byte[] SignPreHash(byte[] hash, string hashAlgorithmOid, byte[] context = default);

  /// <summary>Signs the specified hash using the FIPS 205 pre-hash signing algorithm, writing the signature into the provided buffer.</summary>
  /// <param name="hash">The hash to sign.</param>
  /// <param name="destination">The buffer to receive the signature. Its length must be exactly `System.Security.Cryptography.SlhDsaAlgorithm.SignatureSizeInBytes`.</param>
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
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while verifying the data.</exception>
  /// <returns>`true` if the signature validates the data; otherwise, `false`.</returns>
  public bool VerifyData(ReadOnlySpan<byte> data, ReadOnlySpan<byte> signature, ReadOnlySpan<byte> context = default);

  /// <summary>Verifies that the specified FIPS 205 pre-hash signature is valid for this key and the provided hash.</summary>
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

  /// <summary>Verifies that the specified FIPS 205 pre-hash signature is valid for this key and the provided hash.</summary>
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
