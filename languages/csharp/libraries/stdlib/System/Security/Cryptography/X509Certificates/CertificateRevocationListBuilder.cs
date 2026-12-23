using System.Security.Cryptography.X509Certificates;

/// <summary>Facilitates building a Certificate Revocation List (CRL).</summary>
public class CertificateRevocationListBuilder {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.CertificateRevocationListBuilder` class.</summary>
  public CertificateRevocationListBuilder();

  /// <summary>Adds the specified serial number to the revocation list with an optional revocation time and an optional revocation reason.</summary>
  /// <param name="serialNumber">The serial number of the certificate to revoke.</param>
  /// <param name="revocationTime">The time the certificate was revoked, or `null` to use the current system time. The default is `null`.</param>
  /// <param name="reason">The reason why the certificate was revoked, or `null` to not include a reason. The default is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`serialNumber` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`reason` is not a supported revocation reason.</exception>
  /// <exception cref="T:System.ArgumentException">`serialNumber` is empty.</exception>
  public void AddEntry(byte[] serialNumber, Nullable<DateTimeOffset> revocationTime = default, Nullable<X509RevocationReason> reason = default);

  /// <summary>Adds the specified serial number to the revocation list with an optional revocation time and an optional revocation reason.</summary>
  /// <param name="serialNumber">The serial number of the certificate to revoke.</param>
  /// <param name="revocationTime">The time the certificate was revoked, or `null` to use the current system time. The default is `null`.</param>
  /// <param name="reason">The reason why the certificate was revoked, or `null` to not include a reason. The default is `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`reason` is not a supported revocation reason.</exception>
  /// <exception cref="T:System.ArgumentException">`serialNumber` is empty.</exception>
  public void AddEntry(ReadOnlySpan<byte> serialNumber, Nullable<DateTimeOffset> revocationTime = default, Nullable<X509RevocationReason> reason = default);

  /// <summary>Adds the specified certificate to the revocation list with an optional revocation time and an optional revocation reason.</summary>
  /// <param name="certificate">The certificate to revoke.</param>
  /// <param name="revocationTime">The time the certificate was revoked, or `null` to use the current system time. The default is `null`.</param>
  /// <param name="reason">The reason why the certificate was revoked, or `null` to not include a reason. The default is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`reason` is not a supported revocation reason.</exception>
  public void AddEntry(X509Certificate2 certificate, Nullable<DateTimeOffset> revocationTime = default, Nullable<X509RevocationReason> reason = default);

  /// <summary>Builds a Certificate Revocation List (CRL).</summary>
  /// <param name="issuerName">The subject name of the certificate for the Certificate Authority (CA) that is issuing this CRL.</param>
  /// <param name="generator">A signature generator to produce the CA signature for this CRL.</param>
  /// <param name="crlNumber">The sequence number for this CRL. Per IETF RFC 5280, this value must always increase from one CRL to the next for a given CA.</param>
  /// <param name="nextUpdate">The latest possible time before the CA will publish a newer CRL, generally treated as an expiration date for this CRL.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use when signing the CRL.</param>
  /// <param name="authorityKeyIdentifier">The Authority Key Identifier to use in this CRL, identifying the CA certificate.</param>
  /// <param name="thisUpdate">An optional value that specifies when this CRL was created, or `null` to use the current system time. The default is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`issuerName`, `generator`, or `authorityKeyIdentifier` is `null`. -or- `hashAlgorithm` has `null` as the value of `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.ArgumentException">`nextUpdate` is older than `thisUpdate`. -or- `hashAlgorithm` has the empty string as the value of `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`crlNumber` is negative.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">an error occurred during signing.</exception>
  /// <returns>An array that contains the bytes of the signed CRL.</returns>
  public byte[] Build(X500DistinguishedName issuerName, X509SignatureGenerator generator, BigInteger crlNumber, DateTimeOffset nextUpdate, HashAlgorithmName hashAlgorithm, X509AuthorityKeyIdentifierExtension authorityKeyIdentifier, Nullable<DateTimeOffset> thisUpdate = default);

  /// <summary>Builds a Certificate Revocation List (CRL) signed by the specified certificate.</summary>
  /// <param name="issuerCertificate">The certificate representing the Certificate Authority (CA) that is creating this Certificate Revocation List.</param>
  /// <param name="crlNumber">The sequence number for this CRL. Per IETF RFC 5280, this value must always increase from one CRL to the next for a given CA.</param>
  /// <param name="nextUpdate">The latest possible time before the CA will publish a newer CRL, generally treated as an expiration date for this CRL.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use when signing the CRL.</param>
  /// <param name="rsaSignaturePadding">For Certificate Authorities with RSA keys, this parameter is required and specifies the RSA signature padding mode to use when signing the CRL. For all other algorithms, this parameter is ignored. The default is `null`.</param>
  /// <param name="thisUpdate">An optional value that specifies when this CRL was created, or `null` to use the current system time. The default is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`issuerCertificate` is `null`. -or- `hashAlgorithm` has `null` as the value of `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.ArgumentException">`issuerCertificate` does not have an associated private key. -or- `issuerCertificate` uses a public key algorithm that is unknown, or not supported by this implementation. -or- `issuerCertificate` does not have a Basic Constraints extension. -or- `issuerCertificate` has a Basic Constraints extension that indicates it is not a valid Certificate Authority certificate. -or- `issuerCertificate` has a Key Usage extension that lacks the `System.Security.Cryptography.X509Certificates.X509KeyUsageFlags.CrlSign` usage. -or- `issuerCertificate` has an RSA private key but `rsaSignaturePadding` is `null`. -or- `issuerCertificate` has an unknown key algorithm. -or- `nextUpdate` is older than `thisUpdate`. -or- `hashAlgorithm` has the empty string as the value of `System.Security.Cryptography.HashAlgorithmName.Name`. -or- `rsaSignaturePadding` was not recognized.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`crlNumber` is negative.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">an error occurred during signing.</exception>
  /// <returns>An array that contains the bytes of the signed CRL.</returns>
  public byte[] Build(X509Certificate2 issuerCertificate, BigInteger crlNumber, DateTimeOffset nextUpdate, HashAlgorithmName hashAlgorithm, RSASignaturePadding rsaSignaturePadding = default, Nullable<DateTimeOffset> thisUpdate = default);

  /// <summary>Builds a CRL Distribution Point Extension with the specified retrieval URIs.</summary>
  /// <param name="uris">The URIs to include as distribution points for the relevant Certificate Revocation List (CRL).</param>
  /// <param name="critical">`true` to mark the extension as critical; otherwise, `false`. The default is `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`uris` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`uris` contains a `null` value. -or- `uris` is empty.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">One of the values in `uris` contains characters outside of the International Alphabet 5 (IA5) character space (which is equivalent to 7-bit US-ASCII).</exception>
  /// <returns>An object suitable for use as a CRL Distribution Point Extension.</returns>
  public static X509Extension BuildCrlDistributionPointExtension(IEnumerable<string> uris, bool critical = false);

  /// <summary>Decodes the specified Certificate Revocation List (CRL) and produces a `System.Security.Cryptography.X509Certificates.CertificateRevocationListBuilder` with all of the revocation entries from the decoded CRL.</summary>
  /// <param name="currentCrl">The DER-encoded CRL to decode.</param>
  /// <param name="currentCrlNumber">When this method returns, contains the CRL sequence number from the decoded CRL. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`currentCrl` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`currentCrl` could not be decoded. -or- `currentCrl` decoded successfully, but decoding did not need all of the bytes provided in the array.</exception>
  /// <returns>A new builder that has the same revocation entries as the decoded CRL.</returns>
  public static CertificateRevocationListBuilder Load(byte[] currentCrl, out BigInteger currentCrlNumber);

  /// <summary>Decodes the specified Certificate Revocation List (CRL) and produces a `System.Security.Cryptography.X509Certificates.CertificateRevocationListBuilder` with all of the revocation entries from the decoded CRL.</summary>
  /// <param name="currentCrl">The DER-encoded CRL to decode.</param>
  /// <param name="currentCrlNumber">When this method returns, contains the CRL sequence number from the decoded CRL. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of bytes that were read from `currentCrl` while decoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`currentCrl` could not be decoded.</exception>
  /// <returns>A new builder that has the same revocation entries as the decoded CRL.</returns>
  public static CertificateRevocationListBuilder Load(ReadOnlySpan<byte> currentCrl, out BigInteger currentCrlNumber, out int bytesConsumed);

  /// <summary>Decodes the specified Certificate Revocation List (CRL) and produces a `System.Security.Cryptography.X509Certificates.CertificateRevocationListBuilder` with all of the revocation entries from the decoded CRL.</summary>
  /// <param name="currentCrl">The PEM-encoded CRL to decode.</param>
  /// <param name="currentCrlNumber">When this method returns, contains the CRL sequence number from the decoded CRL. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`currentCrl` did not contain a well-formed PEM payload with an `X509 CRL` label. -or- `currentCrl` could not be decoded.</exception>
  /// <returns>A new builder that has the same revocation entries as the decoded CRL.</returns>
  public static CertificateRevocationListBuilder LoadPem(ReadOnlySpan<char> currentCrl, out BigInteger currentCrlNumber);

  /// <summary>Decodes the specified Certificate Revocation List (CRL) and produces a `System.Security.Cryptography.X509Certificates.CertificateRevocationListBuilder` with all of the revocation entries from the decoded CRL.</summary>
  /// <param name="currentCrl">The PEM-encoded CRL to decode.</param>
  /// <param name="currentCrlNumber">When this method returns, contains the CRL sequence number from the decoded CRL. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`currentCrl` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`currentCrl` did not contain a well-formed PEM payload with an `X509 CRL` label. -or- `currentCrl` could not be decoded.</exception>
  /// <returns>A new builder that has the same revocation entries as the decoded CRL.</returns>
  public static CertificateRevocationListBuilder LoadPem(string currentCrl, out BigInteger currentCrlNumber);

  /// <summary>Removes the specified serial number from the revocation list.</summary>
  /// <param name="serialNumber">The serial number to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`serialNumber` is `null`.</exception>
  /// <returns>`true` if the serial number was found in the list and was removed; otherwise, `false`.</returns>
  public bool RemoveEntry(byte[] serialNumber);

  /// <summary>Removes the specified serial number from the revocation list.</summary>
  /// <param name="serialNumber">The serial number to remove.</param>
  /// <returns>`true` if the serial number was found in the list and was removed; otherwise, `false`.</returns>
  public bool RemoveEntry(ReadOnlySpan<byte> serialNumber);
}
