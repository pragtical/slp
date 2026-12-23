using System.Security.Cryptography.X509Certificates;

/// <summary>Represents the Authority Key Identifier X.509 Extension (2.5.29.35).</summary>
public class X509AuthorityKeyIdentifierExtension : X509Extension {

  /// <summary>Gets the subject key identifier value from this certificate's issuing Certificate Authority (CA), when specified.</summary>
  /// <returns>The subject key identifier from this certificate's issuing Certificate Authority (CA).</returns>
  public Nullable<ReadOnlyMemory<byte>> KeyIdentifier { get; }

  /// <summary>Gets the `System.Security.Cryptography.X509Certificates.X509Certificate2.IssuerName` value from this certificate's issuing Certificate Authority (CA), when available.</summary>
  /// <returns>The `System.Security.Cryptography.X509Certificates.X509Certificate2.IssuerName` value from this certificate's issuing Certificate Authority (CA).</returns>
  public X500DistinguishedName NamedIssuer { get; }

  /// <summary>Gets the encoded representation of the `authorityCertIssuer` field from the extension, or `null` when the extension does not contain an authority certificate issuer field.</summary>
  /// <returns>The encoded `authorityCertIssuer` value.</returns>
  public Nullable<ReadOnlyMemory<byte>> RawIssuer { get; }

  /// <summary>Gets the serial number of this certificate's issuing Certificate Authority (CA).</summary>
  /// <returns>The serial number from this certificate's issuing Certificate Authority (CA).</returns>
  public Nullable<ReadOnlyMemory<byte>> SerialNumber { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` class.</summary>
  public X509AuthorityKeyIdentifierExtension();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` class from an encoded representation of the extension and an optional critical marker.</summary>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`rawData` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`rawData` did not decode as an Authority Key Identifier extension.</exception>
  public X509AuthorityKeyIdentifierExtension(byte[] rawData, bool critical = false);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` class from an encoded representation of the extension and an optional critical marker.</summary>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`rawData` did not decode as an Authority Key Identifier extension.</exception>
  public X509AuthorityKeyIdentifierExtension(ReadOnlySpan<byte> rawData, bool critical = false);

  /// <summary>Copies the extension properties of the specified `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <param name="asnEncodedData">The `System.Security.Cryptography.AsnEncodedData` to be copied.</param>
  public void CopyFrom(AsnEncodedData asnEncodedData);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` that specifies the provided key identifier, issuer name and serial number.</summary>
  /// <param name="keyIdentifier">The subject key identifier value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <param name="issuerName">The issuer name value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <param name="serialNumber">The serial number value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyIdentifier`, `issuerName` or `serialNumber` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`serialNumber` is invalid because the leading 9 bits are either all zero or all one.</exception>
  /// <returns>The configured extension.</returns>
  public static X509AuthorityKeyIdentifierExtension Create(byte[] keyIdentifier, X500DistinguishedName issuerName, byte[] serialNumber);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` that specifies the provided key identifier, issuer name and serial number.</summary>
  /// <param name="keyIdentifier">The subject key identifier value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <param name="issuerName">The issuer name value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <param name="serialNumber">The serial number value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <exception cref="T:System.ArgumentNullException">`issuerName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`serialNumber` is invalid because the leading 9 bits are either all zero or all one.</exception>
  /// <returns>The configured extension.</returns>
  public static X509AuthorityKeyIdentifierExtension Create(ReadOnlySpan<byte> keyIdentifier, X500DistinguishedName issuerName, ReadOnlySpan<byte> serialNumber);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` based on values from the provided certificate.</summary>
  /// <param name="certificate">The Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <param name="includeKeyIdentifier">`true` to include the Subject Key Identifier value from the certificate as the key identifier value in this extension; otherwise, `false`.</param>
  /// <param name="includeIssuerAndSerial">`true` to include the certificate's issuer name and serial number in this extension; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`includeKeyIdentifier` is `true`, but `certificate` does not contain a Subject Key Identifier extension.</exception>
  /// <returns>The configured extension.</returns>
  public static X509AuthorityKeyIdentifierExtension CreateFromCertificate(X509Certificate2 certificate, bool includeKeyIdentifier, bool includeIssuerAndSerial);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` that specifies the provided issuer name and serial number.</summary>
  /// <param name="issuerName">The issuer name value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <param name="serialNumber">The serial number value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <exception cref="T:System.ArgumentNullException">`issuerName` or `serialNumber` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`serialNumber` is invalid because the leading 9 bits are either all zero or all one.</exception>
  /// <returns>The configured extension.</returns>
  public static X509AuthorityKeyIdentifierExtension CreateFromIssuerNameAndSerialNumber(X500DistinguishedName issuerName, byte[] serialNumber);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` that specifies the provided issuer name and serial number.</summary>
  /// <param name="issuerName">The issuer name value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <param name="serialNumber">The serial number value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <exception cref="T:System.ArgumentNullException">`issuerName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`serialNumber` is invalid because the leading 9 bits are either all zero or all one.</exception>
  /// <returns>The configured extension.</returns>
  public static X509AuthorityKeyIdentifierExtension CreateFromIssuerNameAndSerialNumber(X500DistinguishedName issuerName, ReadOnlySpan<byte> serialNumber);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` that specifies the provided key identifier value.</summary>
  /// <param name="subjectKeyIdentifier">The subject key identifier value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectKeyIdentifier` is `null`.</exception>
  /// <returns>The configured extension.</returns>
  public static X509AuthorityKeyIdentifierExtension CreateFromSubjectKeyIdentifier(byte[] subjectKeyIdentifier);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` that specifies the provided key identifier value.</summary>
  /// <param name="subjectKeyIdentifier">The subject key identifier value from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <returns>The configured extension.</returns>
  public static X509AuthorityKeyIdentifierExtension CreateFromSubjectKeyIdentifier(ReadOnlySpan<byte> subjectKeyIdentifier);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509AuthorityKeyIdentifierExtension` that specifies the key identifier value from a subject key identifier extension.</summary>
  /// <param name="subjectKeyIdentifier">The subject key identifier extension from the Certificate Authority (CA) certificate that will sign this extension.</param>
  /// <exception cref="T:System.ArgumentNullException">`subjectKeyIdentifier` is `null`.</exception>
  /// <returns>The configured extension.</returns>
  public static X509AuthorityKeyIdentifierExtension CreateFromSubjectKeyIdentifier(X509SubjectKeyIdentifierExtension subjectKeyIdentifier);
}
