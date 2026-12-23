using System.Security.Cryptography.X509Certificates;

/// <summary>Provides methods that help you use X.509 v.3 certificates.</summary>
public class X509Certificate {

  /// <summary>Gets a handle to a Microsoft Cryptographic API certificate context described by an unmanaged `PCCERT_CONTEXT` structure.</summary>
  /// <returns>An `System.IntPtr` structure that represents an unmanaged `PCCERT_CONTEXT` structure.</returns>
  public IntPtr Handle { get; }

  /// <summary>Gets the name of the certificate authority that issued the X.509v3 certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate handle is invalid.</exception>
  /// <returns>The name of the certificate authority that issued the X.509v3 certificate.</returns>
  public string Issuer { get; }

  /// <summary>Gets the big-endian representation of the certificate's serial number.</summary>
  /// <returns>The big-endian representation of the certificate's serial number.</returns>
  public ReadOnlyMemory<byte> SerialNumberBytes { get; }

  /// <summary>Gets the subject distinguished name from the certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate handle is invalid.</exception>
  /// <returns>The subject distinguished name from the certificate.</returns>
  public string Subject { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class.</summary>
  public X509Certificate();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class defined from a sequence of bytes representing an X.509v3 certificate.</summary>
  /// <param name="data">A byte array containing data from an X.509 certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `data` parameter is `null`. -or- The length of the `data` parameter is 0.</exception>
  public X509Certificate(byte[] data);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using a byte array and a password.</summary>
  /// <param name="rawData">A byte array that contains data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `rawData` parameter is `null`. -or- The length of the `rawData` parameter is 0.</exception>
  public X509Certificate(byte[] rawData, SecureString password);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using a byte array, a password, and a key storage flag.</summary>
  /// <param name="rawData">A byte array that contains data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `rawData` parameter is `null`. -or- The length of the `rawData` parameter is 0.</exception>
  public X509Certificate(byte[] rawData, SecureString password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using a byte array and a password.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `rawData` parameter is `null`. -or- The length of the `rawData` parameter is 0.</exception>
  public X509Certificate(byte[] rawData, string password);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using a byte array, a password, and a key storage flag.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `rawData` parameter is `null`. -or- The length of the `rawData` parameter is 0.</exception>
  public X509Certificate(byte[] rawData, string password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using a handle to an unmanaged `PCCERT_CONTEXT` structure.</summary>
  /// <param name="handle">A handle to an unmanaged `PCCERT_CONTEXT` structure.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The handle parameter does not represent a valid `PCCERT_CONTEXT` structure.</exception>
  public X509Certificate(IntPtr handle);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using a `System.Runtime.Serialization.SerializationInfo` object and a `System.Runtime.Serialization.StreamingContext` structure.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object that describes serialization information.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` structure that describes how serialization should be performed.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  public X509Certificate(SerializationInfo info, StreamingContext context);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using another `System.Security.Cryptography.X509Certificates.X509Certificate` class.</summary>
  /// <param name="cert">A `System.Security.Cryptography.X509Certificates.X509Certificate` class from which to initialize this class.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentNullException">The value of the `cert` parameter is `null`.</exception>
  public X509Certificate(X509Certificate cert);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using the name of a PKCS7 signed file.</summary>
  /// <param name="fileName">The name of a PKCS7 signed file.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `fileName` parameter is `null`.</exception>
  public X509Certificate(string fileName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using a certificate file name and a password.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `fileName` parameter is `null`.</exception>
  public X509Certificate(string fileName, SecureString password);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using a certificate file name, a password, and a key storage flag.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `fileName` parameter is `null`.</exception>
  public X509Certificate(string fileName, SecureString password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using the name of a PKCS7 signed file and a password to access the certificate.</summary>
  /// <param name="fileName">The name of a PKCS7 signed file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `fileName` parameter is `null`.</exception>
  public X509Certificate(string fileName, string password);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class using the name of a PKCS7 signed file, a password to access the certificate, and a key storage flag.</summary>
  /// <param name="fileName">The name of a PKCS7 signed file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <exception cref="T:System.ArgumentException">The `fileName` parameter is `null`.</exception>
  public X509Certificate(string fileName, string password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Creates an X.509v3 certificate from the specified PKCS7 signed file.</summary>
  /// <param name="filename">The path of the PKCS7 signed file from which to create the X.509 certificate.</param>
  /// <exception cref="T:System.ArgumentException">The `filename` parameter is `null`.</exception>
  /// <returns>The newly created X.509 certificate.</returns>
  public static X509Certificate CreateFromCertFile(string filename);

  /// <summary>Creates an X.509v3 certificate from the specified signed file.</summary>
  /// <param name="filename">The path of the signed file from which to create the X.509 certificate.</param>
  /// <returns>The newly created X.509 certificate.</returns>
  public static X509Certificate CreateFromSignedFile(string filename);

  /// <summary>Releases all resources used by the current `System.Security.Cryptography.X509Certificates.X509Certificate` object.</summary>
  public void Dispose();

  /// <summary>Compares two `System.Security.Cryptography.X509Certificates.X509Certificate` objects for equality.</summary>
  /// <param name="obj">An `System.Security.Cryptography.X509Certificates.X509Certificate` object to compare to the current object.</param>
  /// <returns>`true` if the current `System.Security.Cryptography.X509Certificates.X509Certificate` object is equal to the object specified by the `obj` parameter; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares two `System.Security.Cryptography.X509Certificates.X509Certificate` objects for equality.</summary>
  /// <param name="other">An `System.Security.Cryptography.X509Certificates.X509Certificate` object to compare to the current object.</param>
  /// <returns>`true` if the current `System.Security.Cryptography.X509Certificates.X509Certificate` object is equal to the object specified by the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(X509Certificate other);

  /// <summary>Exports the current `System.Security.Cryptography.X509Certificates.X509Certificate` object to a byte array in a format described by one of the `System.Security.Cryptography.X509Certificates.X509ContentType` values.</summary>
  /// <param name="contentType">One of the `System.Security.Cryptography.X509Certificates.X509ContentType` values that describes how to format the output data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A value other than `System.Security.Cryptography.X509Certificates.X509ContentType.Cert`, `System.Security.Cryptography.X509Certificates.X509ContentType.SerializedCert`, or `System.Security.Cryptography.X509Certificates.X509ContentType.Pkcs12` was passed to the `contentType` parameter. -or- The certificate could not be exported.</exception>
  /// <returns>An array of bytes that represents the current `System.Security.Cryptography.X509Certificates.X509Certificate` object.</returns>
  public byte[] Export(X509ContentType contentType);

  /// <summary>Exports the current `System.Security.Cryptography.X509Certificates.X509Certificate` object to a byte array using the specified format and a password.</summary>
  /// <param name="contentType">One of the `System.Security.Cryptography.X509Certificates.X509ContentType` values that describes how to format the output data.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A value other than `System.Security.Cryptography.X509Certificates.X509ContentType.Cert`, `System.Security.Cryptography.X509Certificates.X509ContentType.SerializedCert`, or `System.Security.Cryptography.X509Certificates.X509ContentType.Pkcs12` was passed to the `contentType` parameter. -or- The certificate could not be exported.</exception>
  /// <returns>A byte array that represents the current `System.Security.Cryptography.X509Certificates.X509Certificate` object.</returns>
  public byte[] Export(X509ContentType contentType, SecureString password);

  /// <summary>Exports the current `System.Security.Cryptography.X509Certificates.X509Certificate` object to a byte array in a format described by one of the `System.Security.Cryptography.X509Certificates.X509ContentType` values, and using the specified password.</summary>
  /// <param name="contentType">One of the `System.Security.Cryptography.X509Certificates.X509ContentType` values that describes how to format the output data.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A value other than `System.Security.Cryptography.X509Certificates.X509ContentType.Cert`, `System.Security.Cryptography.X509Certificates.X509ContentType.SerializedCert`, or `System.Security.Cryptography.X509Certificates.X509ContentType.Pkcs12` was passed to the `contentType` parameter. -or- The certificate could not be exported.</exception>
  /// <returns>An array of bytes that represents the current `System.Security.Cryptography.X509Certificates.X509Certificate` object.</returns>
  public byte[] Export(X509ContentType contentType, string password);

  /// <summary>Exports the certificate and private key in PKCS#12 / PFX format.</summary>
  /// <param name="exportParameters">The algorithm parameters to use for the export.</param>
  /// <param name="password">The password to use for the export.</param>
  /// <exception cref="T:System.ArgumentException">`password` contains a Unicode 'NULL' character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`exportParameters` is `null` .</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance is disposed. -or- The export operation failed. -or- `exportParameters` specifies a `System.Security.Cryptography.PbeParameters.HashAlgorithm` value that is not supported for the `System.Security.Cryptography.PbeParameters.EncryptionAlgorithm` value. -or- `exportParameters` contains an invalid encryption algorithm for `System.Security.Cryptography.PbeParameters.EncryptionAlgorithm`.</exception>
  /// <returns>A byte array containing the encoded PKCS#12.</returns>
  public byte[] ExportPkcs12(PbeParameters exportParameters, string password);

  /// <summary>Exports the certificate and private key in PKCS#12 / PFX format.</summary>
  /// <param name="exportParameters">The algorithm parameters to use for the export.</param>
  /// <param name="password">The password to use for the export.</param>
  /// <exception cref="T:System.ArgumentException">`password` contains a Unicode 'NULL' character.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`exportParameters` is not a valid value.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance is disposed. -or- The export operation failed.</exception>
  /// <returns>A byte array containing the encoded PKCS#12.</returns>
  public byte[] ExportPkcs12(Pkcs12ExportPbeParameters exportParameters, string password);

  /// <summary>Returns the hash value for the X.509v3 certificate as an array of bytes.</summary>
  /// <returns>The hash value for the X.509 certificate.</returns>
  public byte[] GetCertHash();

  /// <summary>Returns the hash value for the X.509v3 certificate that is computed by using the specified cryptographic hash algorithm.</summary>
  /// <param name="hashAlgorithm">The name of the cryptographic hash algorithm to use.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or an empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known hash algorithm.</exception>
  /// <returns>A byte array that contains the hash value for the X.509 certificate.</returns>
  public byte[] GetCertHash(HashAlgorithmName hashAlgorithm);

  /// <summary>Returns the SHA-1 hash value for the X.509v3 certificate as a hexadecimal string.</summary>
  /// <returns>The hexadecimal string representation of the X.509 certificate hash value.</returns>
  public string GetCertHashString();

  /// <summary>Returns a hexadecimal string containing the hash value for the X.509v3 certificate computed using the specified cryptographic hash algorithm.</summary>
  /// <param name="hashAlgorithm">The name of the cryptographic hash algorithm to use.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or an empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known hash algorithm.</exception>
  /// <returns>The hexadecimal string representation of the X.509 certificate hash value.</returns>
  public string GetCertHashString(HashAlgorithmName hashAlgorithm);

  /// <summary>Returns the effective date of this X.509v3 certificate.</summary>
  /// <returns>The effective date for this X.509 certificate.</returns>
  public string GetEffectiveDateString();

  /// <summary>Returns the expiration date of this X.509v3 certificate.</summary>
  /// <returns>The expiration date for this X.509 certificate.</returns>
  public string GetExpirationDateString();

  /// <summary>Returns the name of the format of this X.509v3 certificate.</summary>
  /// <returns>The format of this X.509 certificate.</returns>
  public string GetFormat();

  /// <summary>Returns the hash code for the X.509v3 certificate as an integer.</summary>
  /// <returns>The hash code for the X.509 certificate as an integer.</returns>
  public int GetHashCode();

  /// <summary>Returns the name of the certification authority that issued the X.509v3 certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error with the certificate occurs. For example: - The certificate file does not exist. - The certificate is invalid. - The certificate's password is incorrect.</exception>
  /// <returns>The name of the certification authority that issued the X.509 certificate.</returns>
  public string GetIssuerName();

  /// <summary>Returns the key algorithm information for this X.509v3 certificate as a string.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate context is invalid.</exception>
  /// <returns>The key algorithm information for this X.509 certificate as a string.</returns>
  public string GetKeyAlgorithm();

  /// <summary>Returns the key algorithm parameters for the X.509v3 certificate as an array of bytes.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate context is invalid.</exception>
  /// <returns>The key algorithm parameters for the X.509 certificate as an array of bytes.</returns>
  public byte[] GetKeyAlgorithmParameters();

  /// <summary>Returns the key algorithm parameters for the X.509v3 certificate as a hexadecimal string.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate context is invalid.</exception>
  /// <returns>The key algorithm parameters for the X.509 certificate as a hexadecimal string.</returns>
  public string GetKeyAlgorithmParametersString();

  /// <summary>Returns the name of the principal to which the certificate was issued.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate context is invalid.</exception>
  /// <returns>The name of the principal to which the certificate was issued.</returns>
  public string GetName();

  /// <summary>Returns the public key for the X.509v3 certificate as an array of bytes.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate context is invalid.</exception>
  /// <returns>The public key for the X.509 certificate as an array of bytes.</returns>
  public byte[] GetPublicKey();

  /// <summary>Returns the public key for the X.509v3 certificate as a hexadecimal string.</summary>
  /// <returns>The public key for the X.509 certificate as a hexadecimal string.</returns>
  public string GetPublicKeyString();

  /// <summary>Returns the raw data for the entire X.509v3 certificate as an array of bytes.</summary>
  /// <returns>A byte array containing the X.509 certificate data.</returns>
  public byte[] GetRawCertData();

  /// <summary>Returns the raw data for the entire X.509v3 certificate as a hexadecimal string.</summary>
  /// <returns>The X.509 certificate data as a hexadecimal string.</returns>
  public string GetRawCertDataString();

  /// <summary>Returns the serial number of the X.509v3 certificate as an array of bytes in little-endian order.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate context is invalid.</exception>
  /// <returns>The serial number of the X.509 certificate as an array of bytes in little-endian order.</returns>
  public byte[] GetSerialNumber();

  /// <summary>Returns the serial number of the X.509v3 certificate as a big-endian hexadecimal string.</summary>
  /// <returns>The serial number of the X.509 certificate as a big-endian hexadecimal string.</returns>
  public string GetSerialNumberString();

  /// <summary>Populates the `System.Security.Cryptography.X509Certificates.X509Certificate` object with data from a byte array.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  /// <exception cref="T:System.ArgumentException">The `rawData` parameter is `null`. -or- The length of the `rawData` parameter is 0.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  public void Import(byte[] rawData);

  /// <summary>Populates an `System.Security.Cryptography.X509Certificates.X509Certificate` object using data from a byte array, a password, and a key storage flag.</summary>
  /// <param name="rawData">A byte array that contains data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.ArgumentException">The `rawData` parameter is `null`. -or- The length of the `rawData` parameter is 0.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  public void Import(byte[] rawData, SecureString password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Populates the `System.Security.Cryptography.X509Certificates.X509Certificate` object using data from a byte array, a password, and flags for determining how the private key is imported.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.ArgumentException">The `rawData` parameter is `null`. -or- The length of the `rawData` parameter is 0.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  public void Import(byte[] rawData, string password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Populates the `System.Security.Cryptography.X509Certificates.X509Certificate` object with information from a certificate file.</summary>
  /// <param name="fileName">The name of a certificate file represented as a string.</param>
  /// <exception cref="T:System.ArgumentException">The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  public void Import(string fileName);

  /// <summary>Populates an `System.Security.Cryptography.X509Certificates.X509Certificate` object with information from a certificate file, a password, and a key storage flag.</summary>
  /// <param name="fileName">The name of a certificate file.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.ArgumentException">The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  public void Import(string fileName, SecureString password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Populates the `System.Security.Cryptography.X509Certificates.X509Certificate` object with information from a certificate file, a password, and a `System.Security.Cryptography.X509Certificates.X509KeyStorageFlags` value.</summary>
  /// <param name="fileName">The name of a certificate file represented as a string.</param>
  /// <param name="password">The password required to access the X.509 certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  /// <exception cref="T:System.ArgumentException">The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  public void Import(string fileName, string password, X509KeyStorageFlags keyStorageFlags);

  /// <summary>Resets the state of the `System.Security.Cryptography.X509Certificates.X509Certificate2` object.</summary>
  public void Reset();

  /// <summary>Returns a string representation of the current `System.Security.Cryptography.X509Certificates.X509Certificate` object.</summary>
  /// <returns>A string representation of the current `System.Security.Cryptography.X509Certificates.X509Certificate` object.</returns>
  public string ToString();

  /// <summary>Returns a string representation of the current `System.Security.Cryptography.X509Certificates.X509Certificate` object, with extra information, if specified.</summary>
  /// <param name="fVerbose">`true` to produce the verbose form of the string representation; otherwise, `false`.</param>
  /// <returns>A string representation of the current `System.Security.Cryptography.X509Certificates.X509Certificate` object.</returns>
  public string ToString(bool fVerbose);

  /// <summary>Attempts to produce a "thumbprint" for the certificate by hashing the encoded representation of the certificate with the specified hash algorithm.</summary>
  /// <param name="hashAlgorithm">The algorithm to use for the thumbprint.</param>
  /// <param name="destination">The buffer to receive the certificate thumbprint.</param>
  /// <param name="bytesWritten">When this method returns, the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or an empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known hash algorithm.</exception>
  /// <returns>`true` if `destination` is long enough to receive the hash value; otherwise, `false`.</returns>
  public bool TryGetCertHash(HashAlgorithmName hashAlgorithm, Span<byte> destination, out int bytesWritten);
}
