using System.Security.Cryptography.X509Certificates;

/// <summary>Represents an X.509 certificate.</summary>
public class X509Certificate2 : X509Certificate {

  /// <summary>Gets or sets a value indicating that an X.509 certificate is archived.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is unreadable.</exception>
  /// <returns>`true` if the certificate is archived, `false` if the certificate is not archived.</returns>
  public bool Archived { get; set; }

  /// <summary>Gets a collection of `System.Security.Cryptography.X509Certificates.X509Extension` objects.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is unreadable.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` object.</returns>
  public X509ExtensionCollection Extensions { get; }

  /// <summary>Gets or sets the associated alias for a certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is unreadable.</exception>
  /// <returns>The certificate's friendly name.</returns>
  public string FriendlyName { get; set; }

  /// <summary>Gets a value that indicates whether an `System.Security.Cryptography.X509Certificates.X509Certificate2` object contains a private key.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate context is invalid.</exception>
  /// <returns>`true` if the `System.Security.Cryptography.X509Certificates.X509Certificate2` object contains a private key; otherwise, `false`.</returns>
  public bool HasPrivateKey { get; }

  /// <summary>Gets the distinguished name of the certificate issuer.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate context is invalid.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X500DistinguishedName` object that contains the name of the certificate issuer.</returns>
  public X500DistinguishedName IssuerName { get; }

  /// <summary>Gets the date in local time after which a certificate is no longer valid.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is unreadable.</exception>
  /// <returns>A `System.DateTime` object that represents the expiration date for the certificate.</returns>
  public DateTime NotAfter { get; }

  /// <summary>Gets the date in local time on which a certificate becomes valid.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is unreadable.</exception>
  /// <returns>A `System.DateTime` object that represents the effective date of the certificate.</returns>
  public DateTime NotBefore { get; }

  /// <summary>Gets or sets the `System.Security.Cryptography.AsymmetricAlgorithm` object that represents the private key associated with a certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key value is not an RSA or DSA key, or the key is unreadable.</exception>
  /// <exception cref="T:System.ArgumentNullException">The value being set for this property is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The key algorithm for this private key is not supported.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The X.509 keys do not match.</exception>
  /// <exception cref="T:System.ArgumentException">The cryptographic service provider key is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: An attempt was made to set this property.</exception>
  /// <returns>An `System.Security.Cryptography.AsymmetricAlgorithm` object, which is either an RSA or DSA cryptographic service provider.</returns>
  public AsymmetricAlgorithm PrivateKey { get; set; }

  /// <summary>Gets a `System.Security.Cryptography.X509Certificates.X509Certificate2.PublicKey` object associated with a certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key value is not an RSA or DSA key, or the key is unreadable.</exception>
  /// <returns>A `System.Security.Cryptography.X509Certificates.X509Certificate2.PublicKey` object.</returns>
  public PublicKey PublicKey { get; }

  /// <summary>Gets the raw X.509 public data of a certificate.</summary>
  /// <returns>The raw X.509 public data of a certificate.</returns>
  public byte[] RawData { get; }

  /// <summary>Gets the raw X.509 public data of a certificate.</summary>
  /// <returns>The raw X.509 public data of a certificate.</returns>
  public ReadOnlyMemory<byte> RawDataMemory { get; }

  /// <summary>Gets the serial number of a certificate as a big-endian hexadecimal string.</summary>
  /// <returns>The serial number of the certificate as a big-endian hexadecimal string.</returns>
  public string SerialNumber { get; }

  /// <summary>Gets the algorithm used to create the signature of a certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is unreadable.</exception>
  /// <returns>The object identifier of the signature algorithm.</returns>
  public Oid SignatureAlgorithm { get; }

  /// <summary>Gets the subject distinguished name from a certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate context is invalid.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X500DistinguishedName` object that represents the name of the certificate subject.</returns>
  public X500DistinguishedName SubjectName { get; }

  /// <summary>Gets the thumbprint of a certificate.</summary>
  /// <returns>The thumbprint of the certificate.</returns>
  public string Thumbprint { get; }

  /// <summary>Gets the X.509 format version of a certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is unreadable.</exception>
  /// <returns>The certificate format.</returns>
  public int Version { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class.</summary>
  public X509Certificate2();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using information from a byte array.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(byte[] rawData);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a byte array and a password.</summary>
  /// <param name="rawData">A byte array that contains data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(byte[] rawData, SecureString password);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a byte array, a password, and a key storage flag.</summary>
  /// <param name="rawData">A byte array that contains data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(byte[] rawData, SecureString password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a byte array and a password.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(byte[] rawData, string password);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a byte array, a password, and a key storage flag.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(byte[] rawData, string password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using an unmanaged handle.</summary>
  /// <param name="handle">A pointer to a certificate context in unmanaged code. The C structure is called `PCCERT_CONTEXT`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(IntPtr handle);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class from certificate data.</summary>
  /// <param name="rawData">The certificate data to process.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs.</exception>
  public X509Certificate2(ReadOnlySpan<byte> rawData);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class from certificate data, a password, and key storage flags.</summary>
  /// <param name="rawData">The certificate data to process.</param>
  /// <param name="password">The password required to access the certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs.</exception>
  public X509Certificate2(ReadOnlySpan<byte> rawData, ReadOnlySpan<char> password, X509KeyStorageFlags keyStorageFlags = 0);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using an `System.Security.Cryptography.X509Certificates.X509Certificate` object.</summary>
  /// <param name="certificate">An `System.Security.Cryptography.X509Certificates.X509Certificate` object.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(X509Certificate certificate);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a certificate file name.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(string fileName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a certificate file name, a password, and a key storage flag.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(string fileName, ReadOnlySpan<char> password, X509KeyStorageFlags keyStorageFlags = 0);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a certificate file name and a password.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(string fileName, SecureString password);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a certificate file name, a password, and a key storage flag.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(string fileName, SecureString password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a certificate file name and a password used to access the certificate.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(string fileName, string password);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2` class using a certificate file name, a password used to access the certificate, and a key storage flag.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate2(string fileName, string password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Combines a private key with a certificate containing the associated public key into a new instance that can access the private key.</summary>
  /// <param name="privateKey">The Composite ML-DSA private key that corresponds to the Composite ML-DSA public key in this certificate.</param>
  /// <exception cref="T:System.ArgumentNullException">`privateKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The specified private key doesn't match the public key for this certificate.</exception>
  /// <exception cref="T:System.InvalidOperationException">The certificate already has an associated private key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Combining a certificate and a Composite ML-DSA private key is not supported on this platform.</exception>
  /// <returns>A new certificate with the `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey` property set to `true`. The current certificate isn't modified.</returns>
  public X509Certificate2 CopyWithPrivateKey(CompositeMLDsa privateKey);

  /// <summary>Call `CopyWithPrivateKey(privateKey)` to obtain a `X509Certificate2` value.</summary>
  public X509Certificate2 CopyWithPrivateKey(CompositeMLKem privateKey);

  /// <summary>Combines a private key with the public key of an `System.Security.Cryptography.ECDiffieHellman` certificate to generate a new ECDiffieHellman certificate.</summary>
  /// <param name="privateKey">The private ECDiffieHellman key.</param>
  /// <exception cref="T:System.ArgumentNullException">`privateKey` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The certificate already has an associated private key.</exception>
  /// <exception cref="T:System.ArgumentException">The certificate doesn't have a public key. -or- The specified private key doesn't match the public key for this certificate.</exception>
  /// <returns>A new ECDiffieHellman certificate with the `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey` property set to `true`. The current certificate isn't modified.</returns>
  public X509Certificate2 CopyWithPrivateKey(ECDiffieHellman privateKey);

  /// <summary>Combines a private key with a certificate containing the associated public key into a new instance that can access the private key.</summary>
  /// <param name="privateKey">The ML-DSA private key that corresponds to the ML-DSA public key in this certificate.</param>
  /// <exception cref="T:System.ArgumentNullException">`privateKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The specified private key doesn't match the public key for this certificate.</exception>
  /// <exception cref="T:System.InvalidOperationException">The certificate already has an associated private key.</exception>
  /// <returns>A new certificate with the `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey` property set to `true`. The current certificate isn't modified.</returns>
  public X509Certificate2 CopyWithPrivateKey(MLDsa privateKey);

  /// <summary>Combines a private key with a certificate containing the associated public key into a new instance that can access the private key.</summary>
  /// <param name="privateKey">The ML-KEM private key that corresponds to the ML-KEM public key in this certificate.</param>
  /// <exception cref="T:System.ArgumentNullException">`privateKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The specified private key doesn't match the public key for this certificate.</exception>
  /// <exception cref="T:System.InvalidOperationException">The certificate already has an associated private key.</exception>
  /// <returns>A new certificate with the `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey` property set to `true`. The current certificate isn't modified.</returns>
  public X509Certificate2 CopyWithPrivateKey(MLKem privateKey);

  /// <summary>Combines a private key with a certificate containing the associated public key into a new instance that can access the private key.</summary>
  /// <param name="privateKey">The SLH-DSA private key that corresponds to the SLH-DSA public key in this certificate.</param>
  /// <exception cref="T:System.ArgumentNullException">`privateKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The specified private key doesn't match the public key for this certificate.</exception>
  /// <exception cref="T:System.InvalidOperationException">The certificate already has an associated private key.</exception>
  /// <returns>A new certificate with the `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey` property set to `true`. The current certificate isn't modified.</returns>
  public X509Certificate2 CopyWithPrivateKey(SlhDsa privateKey);

  /// <summary>Creates a new X509 certificate from the contents of an RFC 7468 PEM-encoded certificate and password protected private key.</summary>
  /// <param name="certPem">The text of the PEM-encoded X509 certificate.</param>
  /// <param name="keyPem">The text of the password protected PEM-encoded private key.</param>
  /// <param name="password">The password for the encrypted PEM.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `certPem` do not contain a PEM-encoded certificate, or it is malformed. -or- The contents of `keyPem` do not contain a password protected PEM-encoded private key, or it is malformed. -or- The contents of `keyPem` contains a key that does not match the public key in the certificate. -or- The certificate uses an unknown public key algorithm. -or- The password specified for the private key is incorrect.</exception>
  /// <returns>A new certificate with the private key.</returns>
  public static X509Certificate2 CreateFromEncryptedPem(ReadOnlySpan<char> certPem, ReadOnlySpan<char> keyPem, ReadOnlySpan<char> password);

  /// <summary>Creates a new X509 certificate from the file contents of an RFC 7468 PEM-encoded certificate and password protected private key.</summary>
  /// <param name="certPemFilePath">The path for the PEM-encoded X509 certificate.</param>
  /// <param name="password">The password for the encrypted PEM.</param>
  /// <param name="keyPemFilePath">If specified, the path for the password protected PEM-encoded private key. If unspecified, the `certPemFilePath` file will be used to load the private key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of the file path in `certPemFilePath` do not contain a PEM-encoded certificate, or it is malformed. -or- The contents of the file path in `keyPemFilePath` do not contain a password protected PEM-encoded private key, or it is malformed. -or- The contents of the file path in `keyPemFilePath` contains a key that does not match the public key in the certificate. -or- The certificate uses an unknown public key algorithm. -or- The password specified for the private key is incorrect.</exception>
  /// <exception cref="T:System.ArgumentNullException">`certPemFilePath` is `null`.</exception>
  /// <returns>A new certificate with the private key.</returns>
  public static X509Certificate2 CreateFromEncryptedPemFile(string certPemFilePath, ReadOnlySpan<char> password, string keyPemFilePath = default);

  /// <summary>Creates a new X509 certificate from the contents of an RFC 7468 PEM-encoded certificate.</summary>
  /// <param name="certPem">The text of the PEM-encoded X509 certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `certPem` do not contain a PEM-encoded certificate, or it is malformed.</exception>
  /// <returns>A new X509 certificate.</returns>
  public static X509Certificate2 CreateFromPem(ReadOnlySpan<char> certPem);

  /// <summary>Creates a new X509 certificate from the contents of an RFC 7468 PEM-encoded certificate and private key.</summary>
  /// <param name="certPem">The text of the PEM-encoded X509 certificate.</param>
  /// <param name="keyPem">The text of the PEM-encoded private key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `certPem` do not contain a PEM-encoded certificate, or it is malformed. -or- The contents of `keyPem` do not contain a PEM-encoded private key, or it is malformed. -or- The contents of `keyPem` contains a key that does not match the public key in the certificate. -or- The certificate uses an unknown public key algorithm.</exception>
  /// <returns>A new certificate with the private key.</returns>
  public static X509Certificate2 CreateFromPem(ReadOnlySpan<char> certPem, ReadOnlySpan<char> keyPem);

  /// <summary>Creates a new X509 certificate from the file contents of an RFC 7468 PEM-encoded certificate and private key.</summary>
  /// <param name="certPemFilePath">The path for the PEM-encoded X509 certificate.</param>
  /// <param name="keyPemFilePath">If specified, the path for the PEM-encoded private key. If unspecified, the `certPemFilePath` file will be used to load the private key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of the file path in `certPemFilePath` do not contain a PEM-encoded certificate, or it is malformed. -or- The contents of the file path in `keyPemFilePath` do not contain a PEM-encoded private key, or it is malformed. -or- The contents of the file path in `keyPemFilePath` contains a key that does not match the public key in the certificate. -or- The certificate uses an unknown public key algorithm.</exception>
  /// <exception cref="T:System.ArgumentNullException">`certPemFilePath` is `null`.</exception>
  /// <returns>A new certificate with the private key.</returns>
  public static X509Certificate2 CreateFromPemFile(string certPemFilePath, string keyPemFilePath = default);

  /// <summary>Exports the public X.509 certificate, encoded as PEM.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is corrupt, in an invalid state, or could not be exported to PEM.</exception>
  /// <returns>The PEM encoding of the certificate.</returns>
  public string ExportCertificatePem();

  /// <summary>Indicates the type of certificate contained in a byte array.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  /// <exception cref="T:System.ArgumentException">`rawData` has a zero length or is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The type of contents in `rawData` could not be determined or is unknown.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509ContentType` object.</returns>
  public static X509ContentType GetCertContentType(byte[] rawData);

  /// <summary>Indicates the type of certificate contained in the provided data.</summary>
  /// <param name="rawData">The data to identify.</param>
  /// <returns>One of the enumeration values that indicate the content type of the provided data.</returns>
  public static X509ContentType GetCertContentType(ReadOnlySpan<byte> rawData);

  /// <summary>Indicates the type of certificate contained in a file.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509ContentType` object.</returns>
  public static X509ContentType GetCertContentType(string fileName);

  /// <summary>Gets the `System.Security.Cryptography.CompositeMLDsa` private key from this certificate.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">Retrieving a Composite ML-DSA private key from a certificate is not supported on this platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred accessing the private key.</exception>
  /// <returns>The private key, or `null` if this certificate does not have a Composite ML-DSA private key.</returns>
  public CompositeMLDsa GetCompositeMLDsaPrivateKey();

  /// <summary>Gets the `System.Security.Cryptography.CompositeMLDsa` public key from this certificate.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The certificate has a Composite ML-DSA public key, but the platform does not support Composite ML-DSA.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The public key was invalid, or otherwise could not be imported.</exception>
  /// <returns>The public key, or `null` if this certificate does not have a Composite ML-DSA public key.</returns>
  public CompositeMLDsa GetCompositeMLDsaPublicKey();

  /// <summary>Call `GetCompositeMLKemPrivateKey()` to obtain a `CompositeMLKem` value.</summary>
  public CompositeMLKem GetCompositeMLKemPrivateKey();

  /// <summary>Call `GetCompositeMLKemPublicKey()` to obtain a `CompositeMLKem` value.</summary>
  public CompositeMLKem GetCompositeMLKemPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.ECDiffieHellman` private key from this certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The handle is invalid.</exception>
  /// <returns>The private key, or `null` if this certificate does not have an ECDiffieHellman private key.</returns>
  public ECDiffieHellman GetECDiffieHellmanPrivateKey();

  /// <summary>Gets the `System.Security.Cryptography.ECDiffieHellman` public key from this certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The handle is invalid.</exception>
  /// <returns>The public key, or `null` if this certificate does not have an ECDiffieHellman public key.</returns>
  public ECDiffieHellman GetECDiffieHellmanPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.MLDsa` private key from this certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred accessing the private key.</exception>
  /// <returns>The private key, or `null` if this certificate does not have an ML-DSA private key.</returns>
  public MLDsa GetMLDsaPrivateKey();

  /// <summary>Gets the `System.Security.Cryptography.MLDsa` public key from this certificate.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The certificate has an ML-DSA public key, but the platform does not support ML-DSA.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The public key was invalid, or otherwise could not be imported.</exception>
  /// <returns>The public key, or `null` if this certificate does not have an ML-DSA public key.</returns>
  public MLDsa GetMLDsaPublicKey();

  /// <summary>Gets the `System.Security.Cryptography.MLKem` private key from this certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred accessing the private key.</exception>
  /// <returns>The private key, or `null` if this certificate does not have an ML-KEM private key.</returns>
  public MLKem GetMLKemPrivateKey();

  /// <summary>Gets the `System.Security.Cryptography.MLKem` public key from this certificate.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The certificate has an ML-KEM public key, but the platform does not support ML-KEM.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The public key was invalid, or otherwise could not be imported.</exception>
  /// <returns>The public key, or `null` if this certificate does not have an ML-KEM public key.</returns>
  public MLKem GetMLKemPublicKey();

  /// <summary>Gets the subject and issuer names from a certificate.</summary>
  /// <param name="nameType">The `System.Security.Cryptography.X509Certificates.X509NameType` value for the subject.</param>
  /// <param name="forIssuer">`true` to include the issuer name; otherwise, `false`.</param>
  /// <returns>The name of the certificate.</returns>
  public string GetNameInfo(X509NameType nameType, bool forIssuer);

  /// <summary>Gets the `System.Security.Cryptography.SlhDsa` private key from this certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred accessing the private key.</exception>
  /// <returns>The private key, or `null` if this certificate does not have an SLH-DSA private key.</returns>
  public SlhDsa GetSlhDsaPrivateKey();

  /// <summary>Gets the `System.Security.Cryptography.SlhDsa` public key from this certificate.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The certificate has an SLH-DSA public key, but the platform does not support SLH-DSA.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The public key was invalid, or otherwise could not be imported.</exception>
  /// <returns>The public key, or `null` if this certificate does not have an SLH-DSA public key.</returns>
  public SlhDsa GetSlhDsaPublicKey();

  /// <summary>Populates an `System.Security.Cryptography.X509Certificates.X509Certificate2` object with data from a byte array.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  public void Import(byte[] rawData);

  /// <summary>Populates an `System.Security.Cryptography.X509Certificates.X509Certificate2` object using data from a byte array, a password, and a key storage flag.</summary>
  /// <param name="rawData">A byte array that contains data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  public void Import(byte[] rawData, SecureString password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Populates an `System.Security.Cryptography.X509Certificates.X509Certificate2` object using data from a byte array, a password, and flags for determining how to import the private key.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  public void Import(byte[] rawData, string password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Populates an `System.Security.Cryptography.X509Certificates.X509Certificate2` object with information from a certificate file.</summary>
  /// <param name="fileName">The name of a certificate.</param>
  public void Import(string fileName);

  /// <summary>Populates an `System.Security.Cryptography.X509Certificates.X509Certificate2` object with information from a certificate file, a password, and a key storage flag.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  public void Import(string fileName, SecureString password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Populates an `System.Security.Cryptography.X509Certificates.X509Certificate2` object with information from a certificate file, a password, and a `System.Security.Cryptography.X509Certificates.X509KeyStorageFlags` value.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  public void Import(string fileName, string password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Checks to see if the certificate matches the provided host name.</summary>
  /// <param name="hostname">The host name to match against.</param>
  /// <param name="allowWildcards">`true` to allow wildcard matching for `dNSName` values in the Subject Alternative Name extension; otherwise, `false`.</param>
  /// <param name="allowCommonName">`true` to allow matching against the subject Common Name value; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">The `hostname` parameter is not a valid DNS hostname or IP address.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate contains multiple Subject Alternative Name extensions. -or- The Subject Alternative Name extension or Subject Name could not be decoded.</exception>
  /// <returns>`true` if the certificate is a match for the requested hostname; otherwise, `false`</returns>
  public bool MatchesHostname(string hostname, bool allowWildcards = true, bool allowCommonName = true);

  /// <summary>Resets the state of an `System.Security.Cryptography.X509Certificates.X509Certificate2` object.</summary>
  public void Reset();

  /// <summary>Displays an X.509 certificate in text format.</summary>
  /// <returns>The certificate information.</returns>
  public string ToString();

  /// <summary>Displays an X.509 certificate in text format.</summary>
  /// <param name="verbose">`true` to display the public key, private key, extensions, and so forth; `false` to display information that is similar to the `System.Security.Cryptography.X509Certificates.X509Certificate2` class, including thumbprint, serial number, subject and issuer names, and so on.</param>
  /// <returns>The certificate information.</returns>
  public string ToString(bool verbose);

  /// <summary>Attempts to export the public X.509 certificate, encoded as PEM.</summary>
  /// <param name="destination">The buffer to receive the PEM encoded certificate.</param>
  /// <param name="charsWritten">When this method returns, the total number of characters written to `destination`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is corrupt, in an invalid state, or could not be exported to PEM.</exception>
  /// <returns>`true` if `destination` was large enough to receive the encoded PEM; otherwise, `false`.</returns>
  public bool TryExportCertificatePem(Span<char> destination, out int charsWritten);

  /// <summary>Performs a X.509 chain validation using basic validation policy.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is unreadable.</exception>
  /// <returns>`true` if the validation succeeds; `false` if the validation fails.</returns>
  public bool Verify();
}
