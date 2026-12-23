using System.Security.Cryptography.X509Certificates;

/// <summary>Represents an abstraction over the PKCS#10 CertificationRequestInfo and the X.509 TbsCertificate.</summary>
public class CertificateRequest {

  /// <summary>Gets the X.509 Certificate Extensions collection, which is a mutable collection, to include in the certificate or certificate request.</summary>
  /// <returns>The X.509 Certificate Extensions collection to include in the certificate or certificate request.</returns>
  public Collection<X509Extension> CertificateExtensions { get; }

  /// <summary>Gets the hash algorithm to use when signing the certificate or certificate request.</summary>
  /// <returns>The hash algorithm to use when signing the certificate or certificate request.</returns>
  public HashAlgorithmName HashAlgorithm { get; }

  /// <summary>Gets a collection representing attributes, other than the extension request attribute, to include in a certificate request.</summary>
  /// <returns>A collection representing attributes, other than the extension request attribute, to include in a certificate request</returns>
  public Collection<AsnEncodedData> OtherRequestAttributes { get; }

  /// <summary>Gets a representation of the public key for the certificate or certificate request.</summary>
  /// <returns>The representation of the public key for the certificate or certificate request.</returns>
  public PublicKey PublicKey { get; }

  /// <summary>Gets the X.500 Distinguished Name to use as the Subject in a created certificate or certificate request.</summary>
  /// <returns>The X.500 Distinguished Name to use as the Subject in a created certificate or certificate request.</returns>
  public X500DistinguishedName SubjectName { get; }

  /// <summary>Create a CertificateRequest for the specified subject name and Composite ML-DSA key.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">A Composite ML-DSA key whose public key material will be included in the certificate or certificate request. This key will be used as a private key if `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` is called.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` or `key` is `null`.</exception>
  public CertificateRequest(X500DistinguishedName subjectName, CompositeMLDsa key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.CertificateRequest` class using the specified subject name, ECDSA key, and hash algorithm.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">An ECDSA key whose public key material will be included in the certificate or certificate request. If the `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` method is called, this key is used as a private key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use when signing the certificate or certificate request.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` is `null`. -or- `key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  public CertificateRequest(X500DistinguishedName subjectName, ECDsa key, HashAlgorithmName hashAlgorithm);

  /// <summary>Create a CertificateRequest for the specified subject name and ML-DSA key.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">An ML-DSA key whose public key material will be included in the certificate or certificate request. This key will be used as a private key if `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` is called.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` or `key` is `null`.</exception>
  public CertificateRequest(X500DistinguishedName subjectName, MLDsa key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.CertificateRequest` class using the specified subject name, RSA key, and hash algorithm.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">A RSA key whose public key material will be included in the certificate or certificate request. If the `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` method is called, this key is used as a private key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use when signing the certificate or certificate request.</param>
  /// <param name="padding">The RSA signature padding to apply if self-signing or being signed with an `System.Security.Cryptography.X509Certificates.X509Certificate2`.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` is `null`. -or- `key` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  public CertificateRequest(X500DistinguishedName subjectName, RSA key, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Create a CertificateRequest for the specified subject name and SLH-DSA key.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">An SLH-DSA key whose public key material will be included in the certificate or certificate request. This key will be used as a private key if `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` is called.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` or `key` is `null`.</exception>
  public CertificateRequest(X500DistinguishedName subjectName, SlhDsa key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.CertificateRequest` class using the specified subject name, encoded public key, and hash algorithm.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="publicKey">The encoded representation of the public key to include in the certificate or certificate request.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use when signing the certificate or certificate request.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` is `null`. -or- `publicKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  public CertificateRequest(X500DistinguishedName subjectName, PublicKey publicKey, HashAlgorithmName hashAlgorithm);

  /// <summary>Creates a CertificateRequest for the specified subject name, encoded public key, hash algorithm, and RSA signature padding.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="publicKey">The encoded representation of the public key to include in the certificate or certificate request.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use when signing the certificate or certificate request.</param>
  /// <param name="rsaSignaturePadding">The RSA signature padding to use when signing this request with an RSA certificate.</param>
  public CertificateRequest(X500DistinguishedName subjectName, PublicKey publicKey, HashAlgorithmName hashAlgorithm, RSASignaturePadding rsaSignaturePadding = default);

  /// <summary>Create a CertificateRequest for the specified subject name and Composite ML-DSA key.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">A Composite ML-DSA key whose public key material will be included in the certificate or certificate request. This key will be used as a private key if `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` is called.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` or `key` is `null`.</exception>
  public CertificateRequest(string subjectName, CompositeMLDsa key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.CertificateRequest` class using the specified subject name, ECDSA key, and hash algorithm.</summary>
  /// <param name="subjectName">The string representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">An ECDSA key whose public key material will be included in the certificate or certificate request. If the `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` method is called, this key is used as a private key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use when signing the certificate or certificate request.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` is `null`. -or- `key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  public CertificateRequest(string subjectName, ECDsa key, HashAlgorithmName hashAlgorithm);

  /// <summary>Create a CertificateRequest for the specified subject name and ML-DSA key.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">An ML-DSA key whose public key material will be included in the certificate or certificate request. This key will be used as a private key if `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` is called.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` or `key` is `null`.</exception>
  public CertificateRequest(string subjectName, MLDsa key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.CertificateRequest` class using the specified subject name, RSA key, and hash algorithm.</summary>
  /// <param name="subjectName">The string representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">A RSA key whose public key material will be included in the certificate or certificate request. If the `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` method is called, this key is used as a private key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use when signing the certificate or certificate request.</param>
  /// <param name="padding">The RSA signature padding to apply if self-signing or being signed with an `System.Security.Cryptography.X509Certificates.X509Certificate2`.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` is `null`. -or- `key` is `null`. -or- `padding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  public CertificateRequest(string subjectName, RSA key, HashAlgorithmName hashAlgorithm, RSASignaturePadding padding);

  /// <summary>Create a CertificateRequest for the specified subject name and SLH-DSA key.</summary>
  /// <param name="subjectName">The parsed representation of the subject name for the certificate or certificate request.</param>
  /// <param name="key">An SLH-DSA key whose public key material will be included in the certificate or certificate request. This key will be used as a private key if `System.Security.Cryptography.X509Certificates.CertificateRequest.CreateSelfSigned(System.DateTimeOffset,System.DateTimeOffset)` is called.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectName` or `key` is `null`.</exception>
  public CertificateRequest(string subjectName, SlhDsa key);

  /// <summary>Signs the current certificate request to create a chain-signed or self-signed certificate.</summary>
  /// <param name="issuerName">The `System.Security.Cryptography.X509Certificates.X500DistinguishedName` for the issuer.</param>
  /// <param name="generator">An `System.Security.Cryptography.X509Certificates.X509SignatureGenerator` object representing the issuing certificate authority.</param>
  /// <param name="notBefore">The oldest date and time when this certificate is considered valid. Typically `System.DateTimeOffset.UtcNow`, plus or minus a few seconds.</param>
  /// <param name="notAfter">The date and time when this certificate is no longer considered valid.</param>
  /// <param name="serialNumber">The serial number to use for the new certificate. This value should be unique per issuer. The value is interpreted as an unsigned integer of arbitrary size in big-endian byte ordering. RFC 3280 recommends confining it to 20 bytes or less.</param>
  /// <exception cref="T:System.ArgumentNullException">`issuerName` is `null`. -or- `generator` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`notAfter` represents a date and time that happens earlier than `notBefore`. -or- `serialNumber` is zero length or `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurs during the signing operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">The signature generator requires a non-default value for `System.Security.Cryptography.X509Certificates.CertificateRequest.HashAlgorithm`, but this object was created without one being provided.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate2` object with the specified values. The returned object won't assert `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey`.</returns>
  public X509Certificate2 Create(X500DistinguishedName issuerName, X509SignatureGenerator generator, DateTimeOffset notBefore, DateTimeOffset notAfter, byte[] serialNumber);

  /// <summary>Sign the current certificate request to create a chain-signed or self-signed certificate.</summary>
  /// <param name="issuerName">The distinguished name of the issuer.</param>
  /// <param name="generator">The issuing certificate authority.</param>
  /// <param name="notBefore">The oldest date and time where this certificate is considered valid. Typically `System.DateTimeOffset.UtcNow`, plus or minus a few seconds.</param>
  /// <param name="notAfter">The date and time where this certificate is no longer considered valid.</param>
  /// <param name="serialNumber">The serial number to use for the new certificate. This value should be unique per issuer. The value is interpreted as an unsigned (big) integer in big endian byte ordering.</param>
  /// <exception cref="T:System.ArgumentNullException">`issuerName` or `generator` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`notAfter` represents a date and time before `notBefore`. -or `serialNumber` has length 0.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred during the signing operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">The signature generator requires a non-default value for `System.Security.Cryptography.X509Certificates.CertificateRequest.HashAlgorithm`, but this object was created without one being provided.</exception>
  /// <returns>A certificate with the specified values. The returned object will not assert `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey`.</returns>
  public X509Certificate2 Create(X500DistinguishedName issuerName, X509SignatureGenerator generator, DateTimeOffset notBefore, DateTimeOffset notAfter, ReadOnlySpan<byte> serialNumber);

  /// <summary>Creates a certificate using the established subject, key, and optional extensions using the specified certificate as the issuer.</summary>
  /// <param name="issuerCertificate">An `System.Security.Cryptography.X509Certificates.X509Certificate2` instance representing the issuing Certificate Authority (CA).</param>
  /// <param name="notBefore">The oldest date and time when this certificate is considered valid. Typically `System.DateTimeOffset.UtcNow`, plus or minus a few seconds.</param>
  /// <param name="notAfter">The date and time when this certificate is no longer considered valid.</param>
  /// <param name="serialNumber">The serial number to use for the new certificate. This value should be unique per issuer. The value is interpreted as an unsigned integer of arbitrary size in big-endian byte ordering. RFC 3280 recommends confining it to 20 bytes or less.</param>
  /// <exception cref="T:System.ArgumentNullException">`issuerCertificate` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `issuerCertificate` doesn't contain a private key. -or- The type of signing key represented by `issuerCertificate` couldn't be determined. -or- `notAfter` represents a date and time that happens earlier than `notBefore`. -or- `serialNumber` is zero length or `null`. -or- `issuerCertificate` has a different key algorithm than the requested certificate. -or- The `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey` value for `issuerCertificate` is `false`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`issuerCertificate` is an RSA certificate and the current object was created using a constructor that doesn't accept a `padding` parameter.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `System.Security.Cryptography.X509Certificates.CertificateRequest.HashAlgorithm` property value is not supported.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate2` object with the specified values. The returned object won't assert `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey`.</returns>
  public X509Certificate2 Create(X509Certificate2 issuerCertificate, DateTimeOffset notBefore, DateTimeOffset notAfter, byte[] serialNumber);

  /// <summary>Create a certificate using the established subject, key, and optional extensions using the provided certificate as the issuer.</summary>
  /// <param name="issuerCertificate">An X509Certificate2 instance representing the issuing Certificate Authority (CA).</param>
  /// <param name="notBefore">The oldest date and time where this certificate is considered valid. Typically `System.DateTimeOffset.UtcNow`, plus or minus a few seconds.</param>
  /// <param name="notAfter">The date and time where this certificate is no longer considered valid.</param>
  /// <param name="serialNumber">The serial number to use for the new certificate. This value should be unique per issuer. The value is interpreted as an unsigned (big) integer in big endian byte ordering.</param>
  /// <exception cref="T:System.ArgumentNullException">`issuerCertificate` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey` value for `issuerCertificate` is `false`.</exception>
  /// <exception cref="T:System.ArgumentException">The type of signing key represented by `issuerCertificate` could not be determined.</exception>
  /// <exception cref="T:System.ArgumentException">`notAfter` represents a date and time before `notBefore`.</exception>
  /// <exception cref="T:System.ArgumentException">`serialNumber` has length 0.</exception>
  /// <exception cref="T:System.ArgumentException">`issuerCertificate` has a different key algorithm than the requested certificate.</exception>
  /// <exception cref="T:System.InvalidOperationException">`issuerCertificate` is an RSA certificate and this object was created via a constructor that doesn't accept an `System.Security.Cryptography.RSASignaturePadding` value.</exception>
  /// <returns>A certificate with the specified values. The returned object will not assert `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey`.</returns>
  public X509Certificate2 Create(X509Certificate2 issuerCertificate, DateTimeOffset notBefore, DateTimeOffset notAfter, ReadOnlySpan<byte> serialNumber);

  /// <summary>Creates a self-signed certificate using the established subject, key, and optional extensions.</summary>
  /// <param name="notBefore">The oldest date and time when this certificate is considered valid. Typically `System.DateTimeOffset.UtcNow`, plus or minus a few seconds.</param>
  /// <param name="notAfter">The date and time when this certificate is no longer considered valid.</param>
  /// <exception cref="T:System.ArgumentException">`notAfter` represents a date and time that happens earlier than `notBefore`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current object was created using a constructor that doesn't accept a signing key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurs during the certificate creation process.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `System.Security.Cryptography.X509Certificates.CertificateRequest.HashAlgorithm` property value is not supported.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate2` object with the specified values. The returned object will assert `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey`.</returns>
  public X509Certificate2 CreateSelfSigned(DateTimeOffset notBefore, DateTimeOffset notAfter);

  /// <summary>Creates an ASN.1 DER-encoded PKCS#10 CertificationRequest value representing the state of the current object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current object was created using a constructor that doesn't accept a signing key.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `System.Security.Cryptography.X509Certificates.CertificateRequest.HashAlgorithm` property value is not supported.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A cryptographic error occurs while creating the signing request.</exception>
  /// <returns>A DER-encoded certificate signing request.</returns>
  public byte[] CreateSigningRequest();

  /// <summary>Creates an ASN.1 DER-encoded PKCS#10 CertificationRequest representing the current state of the current object using the provided signature generator.</summary>
  /// <param name="signatureGenerator">The signature generator with which to sign the request.</param>
  /// <exception cref="T:System.ArgumentNullException">`signatureGenerator` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A cryptographic error occurs while creating the signing request.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Security.Cryptography.X509Certificates.CertificateRequest.OtherRequestAttributes` contains a `null` value. -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.OtherRequestAttributes` contains an entry with a `null``System.Security.Cryptography.AsnEncodedData.Oid` value. -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.OtherRequestAttributes` contains an entry representing the PKCS#9 Extension Request Attribute (1.2.840.113549.1.9.14). -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.CertificateExtensions` contains a `null` value. -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.CertificateExtensions` contains an entry with a `null``System.Security.Cryptography.AsnEncodedData.Oid` value. -or- This object was created with a constructor that did not accept a signing key.</exception>
  /// <returns>A DER-encoded certificate signing request.</returns>
  public byte[] CreateSigningRequest(X509SignatureGenerator signatureGenerator);

  /// <summary>Creates a PEM-encoded PKCS#10 CertificationRequest representing the current state of this object using the provided signature generator.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Security.Cryptography.X509Certificates.CertificateRequest.OtherRequestAttributes` contains a `null` value. -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.OtherRequestAttributes` contains an entry with a `null``System.Security.Cryptography.AsnEncodedData.Oid` value. -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.OtherRequestAttributes` contains an entry representing the PKCS#9 Extension Request Attribute (1.2.840.113549.1.9.14). -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.CertificateExtensions` contains a `null` value. -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.CertificateExtensions` contains an entry with a `null``System.Security.Cryptography.AsnEncodedData.Oid` value. -or- This object was created with a constructor that did not accept a signing key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A cryptographic error occurs while creating the signing request.</exception>
  public string CreateSigningRequestPem();

  /// <summary>Creates a PEM-encoded PKCS#10 CertificationRequest representing the current state of this object using the provided signature generator.</summary>
  /// <param name="signatureGenerator">A `System.Security.Cryptography.X509Certificates.X509SignatureGenerator` with which to sign the request.</param>
  /// <exception cref="T:System.ArgumentNullException">`signatureGenerator` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Security.Cryptography.X509Certificates.CertificateRequest.OtherRequestAttributes` contains a `null` value. -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.OtherRequestAttributes` contains an entry with a `null``System.Security.Cryptography.AsnEncodedData.Oid` value. -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.OtherRequestAttributes` contains an entry representing the PKCS#9 Extension Request Attribute (1.2.840.113549.1.9.14). -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.CertificateExtensions` contains a `null` value. -or- `System.Security.Cryptography.X509Certificates.CertificateRequest.CertificateExtensions` contains an entry with a `null``System.Security.Cryptography.AsnEncodedData.Oid` value. -or- This object was created with a constructor which did not accept a signing key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">A cryptographic error occurs while creating the signing request.</exception>
  public string CreateSigningRequestPem(X509SignatureGenerator signatureGenerator);

  /// <summary>Loads a binary PKCS#10 signing request as a new CertificateRequest instance.</summary>
  /// <param name="pkcs10">The binary PKCS#10 signing request to load.</param>
  /// <param name="signerHashAlgorithm">The hash algorithm to use when creating a certificate or new signing request.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies how to load the request.</param>
  /// <param name="signerSignaturePadding">The RSA Signature Padding to use when creating a certificate from this request. For RSA signing certificates using the default signature generator, this parameter is required; otherwise, this parameter is ignored.</param>
  /// <exception cref="T:System.ArgumentException">`signerHashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pkcs10` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` specifies a value that is not supported.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pkcs10` is not a valid PKCS#10 signing request. -or- `pkcs10` contains a signature that could not be verified using its embedded public key.</exception>
  /// <returns>A CertificateRequest instance that contains the information from the signing request.</returns>
  public static CertificateRequest LoadSigningRequest(byte[] pkcs10, HashAlgorithmName signerHashAlgorithm, CertificateRequestLoadOptions options = 0, RSASignaturePadding signerSignaturePadding = default);

  /// <summary>Loads a binary PKCS#10 signing request as a new CertificateRequest instance.</summary>
  /// <param name="pkcs10">The binary PKCS#10 signing request to load.</param>
  /// <param name="signerHashAlgorithm">The hash algorithm to use when creating a certificate or new signing request.</param>
  /// <param name="bytesConsumed">When this method returns, contains a value that indicates the number of bytes read from `pkcs10`. This parameter is treated as uninitialized.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies how to load the request.</param>
  /// <param name="signerSignaturePadding">The RSA Signature Padding to use when creating a certificate from this request. For RSA signing certificates using the default signature generator, this parameter is required; otherwise, this parameter is ignored.</param>
  /// <exception cref="T:System.ArgumentException">`signerHashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pkcs10` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` specifies a value that is not supported.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pkcs10` is not a valid PKCS#10 signing request. -or- `pkcs10` contains a signature that could not be verified using its embedded public key.</exception>
  /// <returns>A CertificateRequest instance that contains the information from the signing request.</returns>
  public static CertificateRequest LoadSigningRequest(ReadOnlySpan<byte> pkcs10, HashAlgorithmName signerHashAlgorithm, out int bytesConsumed, CertificateRequestLoadOptions options = 0, RSASignaturePadding signerSignaturePadding = default);

  /// <summary>Loads the first PEM-encoded PKCS#10 signing request from `pkcs10Pem` as a new CertificateRequest instance.</summary>
  /// <param name="pkcs10Pem">The PEM-encoded PKCS#10 signing request to load.</param>
  /// <param name="signerHashAlgorithm">The hash algorithm to use when creating a certificate or new signing request.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies how to load the request.</param>
  /// <param name="signerSignaturePadding">The RSA Signature Padding to use when creating a certificate from this request. For RSA signing certificates using the default signature generator, this parameter is required; otherwise, this parameter is ignored.</param>
  /// <exception cref="T:System.ArgumentException">`signerHashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pkcs10Pem` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` specifies a value that is not supported.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pkcs10Pem` does not contain a PKCS#10 signing request. -or- `pkcs10Pem` is not a valid PKCS#10 signing request. -or- `pkcs10Pem` contains a signature that could not be verified using its embedded public key.</exception>
  /// <returns>A CertificateRequest instance that contains the information from the signing request.</returns>
  public static CertificateRequest LoadSigningRequestPem(ReadOnlySpan<char> pkcs10Pem, HashAlgorithmName signerHashAlgorithm, CertificateRequestLoadOptions options = 0, RSASignaturePadding signerSignaturePadding = default);

  /// <summary>Loads the first PEM-encoded PKCS#10 signing request from `pkcs10Pem` as a new CertificateRequest instance.</summary>
  /// <param name="pkcs10Pem">The PEM-encoded PKCS#10 signing request to load.</param>
  /// <param name="signerHashAlgorithm">The hash algorithm to use when creating a certificate or new signing request.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies how to load the request.</param>
  /// <param name="signerSignaturePadding">The RSA Signature Padding to use when creating a certificate from this request. For RSA signing certificates using the default signature generator, this parameter is required; otherwise, this parameter is ignored.</param>
  /// <exception cref="T:System.ArgumentException">`signerHashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pkcs10Pem` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` specifies a value that is not supported.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pkcs10Pem` does not contain a PKCS#10 signing request. -or- `pkcs10Pem` is not a valid PKCS#10 signing request. -or- `pkcs10Pem` contains a signature that could not be verified using its embedded public key.</exception>
  /// <returns>A CertificateRequest instance that contains the information from the signing request.</returns>
  public static CertificateRequest LoadSigningRequestPem(string pkcs10Pem, HashAlgorithmName signerHashAlgorithm, CertificateRequestLoadOptions options = 0, RSASignaturePadding signerSignaturePadding = default);
}
