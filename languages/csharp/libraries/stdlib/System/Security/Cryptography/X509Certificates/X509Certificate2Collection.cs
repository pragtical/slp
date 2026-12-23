using System.Security.Cryptography.X509Certificates;

/// <summary>Represents a collection of `System.Security.Cryptography.X509Certificates.X509Certificate2` objects. This class cannot be inherited.</summary>
public class X509Certificate2Collection : X509CertificateCollection {

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than the `System.Collections.CollectionBase.Count` property.</exception>
  /// <exception cref="T:System.ArgumentNullException">`index` is `null`.</exception>
  /// <returns>The element at the specified index.</returns>
  public X509Certificate2 Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` class without any `System.Security.Cryptography.X509Certificates.X509Certificate2` information.</summary>
  public X509Certificate2Collection();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` class using an `System.Security.Cryptography.X509Certificates.X509Certificate2` object.</summary>
  /// <param name="certificate">An `System.Security.Cryptography.X509Certificates.X509Certificate2` object to start the collection from.</param>
  public X509Certificate2Collection(X509Certificate2 certificate);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` class using the specified certificate collection.</summary>
  /// <param name="certificates">An `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</param>
  public X509Certificate2Collection(X509Certificate2Collection certificates);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` class using an array of `System.Security.Cryptography.X509Certificates.X509Certificate2` objects.</summary>
  /// <param name="certificates">An array of `System.Security.Cryptography.X509Certificates.X509Certificate2` objects.</param>
  public X509Certificate2Collection(X509Certificate2[] certificates);

  /// <summary>Adds an object to the end of the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection`.</summary>
  /// <param name="certificate">An X.509 certificate represented as an `System.Security.Cryptography.X509Certificates.X509Certificate2` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <returns>The `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` index at which the `certificate` has been added.</returns>
  public int Add(X509Certificate2 certificate);

  /// <summary>Adds multiple `System.Security.Cryptography.X509Certificates.X509Certificate2` objects in an `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object to another `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <param name="certificates">An `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificates` is `null`.</exception>
  public void AddRange(X509Certificate2Collection certificates);

  /// <summary>Adds multiple `System.Security.Cryptography.X509Certificates.X509Certificate2` objects in an array to the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <param name="certificates">An array of `System.Security.Cryptography.X509Certificates.X509Certificate2` objects.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificates` is `null`.</exception>
  public void AddRange(X509Certificate2[] certificates);

  /// <summary>Determines whether the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object contains a specific certificate.</summary>
  /// <param name="certificate">The `System.Security.Cryptography.X509Certificates.X509Certificate2` object to locate in the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <returns>`true` if the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` contains the specified `certificate`; otherwise, `false`.</returns>
  public bool Contains(X509Certificate2 certificate);

  /// <summary>Exports X.509 certificate information into a byte array.</summary>
  /// <param name="contentType">A supported `System.Security.Cryptography.X509Certificates.X509ContentType` object.</param>
  /// <returns>X.509 certificate information in a byte array.</returns>
  public byte[] Export(X509ContentType contentType);

  /// <summary>Exports X.509 certificate information into a byte array using a password.</summary>
  /// <param name="contentType">A supported `System.Security.Cryptography.X509Certificates.X509ContentType` object.</param>
  /// <param name="password">A string used to protect the byte array.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate is unreadable, the content is invalid or, in the case of a certificate requiring a password, the private key could not be exported because the password provided was incorrect.</exception>
  /// <returns>X.509 certificate information in a byte array.</returns>
  public byte[] Export(X509ContentType contentType, string password);

  /// <summary>Exports the public X.509 certificates, encoded as PEM.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A certificate is corrupt, in an invalid state, or could not be exported to PEM.</exception>
  /// <exception cref="T:System.OverflowException">The combined size of encoding all certificates exceeds `System.Int32.MaxValue`.</exception>
  /// <returns>The PEM encoding of the certificates.</returns>
  public string ExportCertificatePems();

  /// <summary>Exports the certificates and private keys in PKCS#12 / PFX format.</summary>
  /// <param name="exportParameters">The algorithm parameters to use for the export.</param>
  /// <param name="password">The password to use for the export.</param>
  /// <exception cref="T:System.ArgumentException">`password` contains a Unicode 'NULL' character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`exportParameters` is `null` .</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The export operation failed. -or- `exportParameters` specifies a `System.Security.Cryptography.PbeParameters.HashAlgorithm` value that is not supported for the `System.Security.Cryptography.PbeParameters.EncryptionAlgorithm` value. -or- `exportParameters` contains an invalid encryption algorithm for `System.Security.Cryptography.PbeParameters.EncryptionAlgorithm`.</exception>
  /// <returns>A byte array containing the encoded PKCS#12.</returns>
  public byte[] ExportPkcs12(PbeParameters exportParameters, string password);

  /// <summary>Exports the certificate and private key in PKCS#12 / PFX format.</summary>
  /// <param name="exportParameters">The algorithm parameters to use for the export.</param>
  /// <param name="password">The password to use for the export.</param>
  /// <exception cref="T:System.ArgumentException">`password` contains a Unicode 'NULL' character.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`exportParameters` is not a valid value.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The export operation failed.</exception>
  /// <returns>A byte array containing the encoded PKCS#12.</returns>
  public byte[] ExportPkcs12(Pkcs12ExportPbeParameters exportParameters, string password);

  /// <summary>Exports the X.509 public certificates as a PKCS7 certificate collection, encoded as PEM.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A certificate is corrupt, in an invalid state, or could not be exported to PEM.</exception>
  /// <returns>The PEM encoded PKCS7 collection.</returns>
  public string ExportPkcs7Pem();

  /// <summary>Searches an `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object using the search criteria specified by the `System.Security.Cryptography.X509Certificates.X509FindType` enumeration and the `findValue` object.</summary>
  /// <param name="findType">One of the `System.Security.Cryptography.X509Certificates.X509FindType` values.</param>
  /// <param name="findValue">The search criteria as an object.</param>
  /// <param name="validOnly">`true` to allow only valid certificates to be returned from the search; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`findType` is invalid.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</returns>
  public X509Certificate2Collection Find(X509FindType findType, object findValue, bool validOnly);

  /// <summary>Searches the collection for certificates with a matching thumbprint.</summary>
  /// <param name="hashAlgorithm">The name of the hash algorithm to compute the thumbprint.</param>
  /// <param name="thumbprintBytes">The thumbprint to match.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or empty.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm. -or- An error occured while finding the certificates with a matching thumbprint.</exception>
  /// <returns>A collection of certificates with a matching thumbprint.</returns>
  public X509Certificate2Collection FindByThumbprint(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> thumbprintBytes);

  /// <summary>Searches the collection for certificates with a matching thumbprint.</summary>
  /// <param name="hashAlgorithm">The name of the hash algorithm to compute the thumbprint.</param>
  /// <param name="thumbprintHex">The thumbprint to match, hex-encoded.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or empty. -or- `thumbprintHex` contains invalid hexadecimal characters. -or- `thumbprintHex` does not decode evenly and contains an odd number of characters.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm. -or- An error occured while finding the certificates with a matching thumbprint.</exception>
  /// <returns>A collection of certificates with a matching thumbprint.</returns>
  public X509Certificate2Collection FindByThumbprint(HashAlgorithmName hashAlgorithm, ReadOnlySpan<char> thumbprintHex);

  /// <summary>Searches the collection for certificates with a matching thumbprint.</summary>
  /// <param name="hashAlgorithm">The name of the hash algorithm to compute the thumbprint.</param>
  /// <param name="thumbprintHex">The thumbprint to match, hex-encoded.</param>
  /// <exception cref="T:System.ArgumentNullException">`thumbprintHex` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or empty. -or- `thumbprintHex` contains invalid hexadecimal characters. -or- `thumbprintHex` does not decode evenly and contains an odd number of characters.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm. -or- An error occured while finding the certificates with a matching thumbprint.</exception>
  /// <returns>A collection of certificates with a matching thumbprint.</returns>
  public X509Certificate2Collection FindByThumbprint(HashAlgorithmName hashAlgorithm, string thumbprintHex);

  /// <summary>Returns an enumerator that can iterate through a `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate2Enumerator` object that can iterate through the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</returns>
  public X509Certificate2Enumerator GetEnumerator();

  /// <summary>Imports a certificate in the form of a byte array into a `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <param name="rawData">A byte array containing data from an X.509 certificate.</param>
  public void Import(byte[] rawData);

  /// <summary>Imports a certificate, in the form of a byte array that requires a password to access the certificate, into a `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <param name="rawData">A byte array containing data from an `System.Security.Cryptography.X509Certificates.X509Certificate2` object.</param>
  /// <param name="password">The password required to access the certificate information.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control how and where the certificate is imported.</param>
  public void Import(byte[] rawData, string password, X509KeyStorageFlags keyStorageFlags = 0);

  /// <summary>Imports the certificates from the provided data into this collection.</summary>
  /// <param name="rawData">The certificate data to read.</param>
  public void Import(ReadOnlySpan<byte> rawData);

  /// <summary>Imports the certificates from the provided data into this collection.</summary>
  /// <param name="rawData">The certificate data to read.</param>
  /// <param name="password">The password required to access the certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  public void Import(ReadOnlySpan<byte> rawData, ReadOnlySpan<char> password, X509KeyStorageFlags keyStorageFlags = 0);

  /// <summary>Imports the certificates from the provided data into this collection.</summary>
  /// <param name="rawData">The certificate data to read.</param>
  /// <param name="password">The password required to access the certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  public void Import(ReadOnlySpan<byte> rawData, string password, X509KeyStorageFlags keyStorageFlags = 0);

  /// <summary>Imports a certificate file into a `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <param name="fileName">The name of the file containing the certificate information.</param>
  public void Import(string fileName);

  /// <summary>Imports the certificates from the specified file a into this collection.</summary>
  /// <param name="fileName">The name of the file containing the certificate information.</param>
  /// <param name="password">The password required to access the certificate data.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the certificate.</param>
  public void Import(string fileName, ReadOnlySpan<char> password, X509KeyStorageFlags keyStorageFlags = 0);

  /// <summary>Imports a certificate file that requires a password into a `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <param name="fileName">The name of the file containing the certificate information.</param>
  /// <param name="password">The password required to access the certificate information.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control how and where the certificate is imported.</param>
  public void Import(string fileName, string password, X509KeyStorageFlags keyStorageFlags = 0);

  /// <summary>Imports a collection of RFC 7468 PEM-encoded certificates.</summary>
  /// <param name="certPem">The text of the PEM-encoded X509 certificate collection.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The decoded contents of a PEM are invalid or corrupt and could not be imported.</exception>
  public void ImportFromPem(ReadOnlySpan<char> certPem);

  /// <summary>Imports a collection of RFC 7468 PEM-encoded certificates.</summary>
  /// <param name="certPemFilePath">The path for the PEM-encoded X509 certificate collection.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The decoded contents of a PEM are invalid or corrupt and could not be imported.</exception>
  /// <exception cref="T:System.ArgumentNullException">`certPemFilePath` is `null`.</exception>
  public void ImportFromPemFile(string certPemFilePath);

  /// <summary>Inserts an object into the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object at the specified index.</summary>
  /// <param name="index">The zero-based index at which to insert `certificate`.</param>
  /// <param name="certificate">The `System.Security.Cryptography.X509Certificates.X509Certificate2` object to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than the `System.Collections.CollectionBase.Count` property.</exception>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only. -or- The collection has a fixed size.</exception>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  public void Insert(int index, X509Certificate2 certificate);

  /// <summary>Removes the first occurrence of a certificate from the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <param name="certificate">The `System.Security.Cryptography.X509Certificates.X509Certificate2` object to be removed from the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  public void Remove(X509Certificate2 certificate);

  /// <summary>Removes multiple `System.Security.Cryptography.X509Certificates.X509Certificate2` objects in an `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object from another `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <param name="certificates">An `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificates` is `null`.</exception>
  public void RemoveRange(X509Certificate2Collection certificates);

  /// <summary>Removes multiple `System.Security.Cryptography.X509Certificates.X509Certificate2` objects in an array from an `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <param name="certificates">An array of `System.Security.Cryptography.X509Certificates.X509Certificate2` objects.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificates` is `null`.</exception>
  public void RemoveRange(X509Certificate2[] certificates);

  /// <summary>Attempts to export the public X.509 certificates, encoded as PEM.</summary>
  /// <param name="destination">The buffer to receive the PEM encoded certificates.</param>
  /// <param name="charsWritten">When this method returns, the total number of characters written to `destination`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A certificate is corrupt, in an invalid state, or could not be exported to PEM.</exception>
  /// <returns>`true` if `destination` was large enough to receive the encoded PEMs; otherwise, `false`.</returns>
  public bool TryExportCertificatePems(Span<char> destination, out int charsWritten);

  /// <summary>Attempts to export the X.509 public certificates as a PKCS7 certificate collection, encoded as PEM.</summary>
  /// <param name="destination">The buffer to receive the PEM encoded PKCS7 collection.</param>
  /// <param name="charsWritten">When this method returns, the total number of characters written to `destination`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A certificate is corrupt, in an invalid state, or could not be exported to PEM.</exception>
  /// <returns>`true` if `destination` was large enough to receive PEM encoded PKCS7 certificate collection; otherwise, `false`.</returns>
  public bool TryExportPkcs7Pem(Span<char> destination, out int charsWritten);
}
