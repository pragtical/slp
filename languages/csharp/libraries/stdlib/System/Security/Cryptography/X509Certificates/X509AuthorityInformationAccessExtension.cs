using System.Security.Cryptography.X509Certificates;

/// <summary>Represents the Authority Information Access X.509 Extension (1.3.6.1.5.5.7.1.1).</summary>
public class X509AuthorityInformationAccessExtension : X509Extension {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509AuthorityInformationAccessExtension` class.</summary>
  public X509AuthorityInformationAccessExtension();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509AuthorityInformationAccessExtension` class from an encoded representation of the extension and an optional critical marker.</summary>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`rawData` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`rawData` did not decode as an Authority Information Access extension.</exception>
  public X509AuthorityInformationAccessExtension(byte[] rawData, bool critical = false);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509AuthorityInformationAccessExtension` class from a collection of OCSP and CAIssuer values.</summary>
  /// <param name="ocspUris">A collection of OCSP URI values to embed in the extension.</param>
  /// <param name="caIssuersUris">A collection of CAIssuers URI values to embed in the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">Both `ocspUris` and `caIssuersUris` are either `null` or empty.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">One of the values in `ocspUris` or `caIssuersUris` contains characters outside of the International Alphabet 5 (IA5) character space (which is equivalent to 7-bit US-ASCII).</exception>
  public X509AuthorityInformationAccessExtension(IEnumerable<string> ocspUris, IEnumerable<string> caIssuersUris, bool critical = false);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509AuthorityInformationAccessExtension` class from an encoded representation of the extension and an optional critical marker.</summary>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`rawData` did not decode as an Authority Information Access extension.</exception>
  public X509AuthorityInformationAccessExtension(ReadOnlySpan<byte> rawData, bool critical = false);

  /// <summary>Copies the extension properties of the specified `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <param name="asnEncodedData">The `System.Security.Cryptography.AsnEncodedData` to be copied.</param>
  public void CopyFrom(AsnEncodedData asnEncodedData);

  /// <summary>Enumerates the AccessDescription values whose AccessMethod is CAIssuers (1.3.6.1.5.5.7.48.2) and content data type is URI.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of the extension could not be decoded successfully.</exception>
  /// <returns>The URIs corresponding to the locations for the issuing Certificate Authority certificate.</returns>
  public IEnumerable<string> EnumerateCAIssuersUris();

  /// <summary>Enumerates the AccessDescription values whose AccessMethod is OCSP (1.3.6.1.5.5.7.48.1) and content data type is URI.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of the extension could not be decoded successfully.</exception>
  /// <returns>The URIs corresponding to the locations for the issuing Certificate Authority certificate.</returns>
  public IEnumerable<string> EnumerateOcspUris();

  /// <summary>Enumerates the AccessDescription values described in this extension, filtering the results to include only items using the specified access method and having a content data type of URI.</summary>
  /// <param name="accessMethodOid">The object identifier representing the access method for filtering.</param>
  /// <exception cref="T:System.ArgumentNullException">`accessMethodOid` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.Oid.Value` property of the `accessMethodOid` parameter is `null` or the empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of the extension could not be decoded successfully.</exception>
  /// <returns>The URI-typed access location values that correspond to the requested access method.</returns>
  public IEnumerable<string> EnumerateUris(Oid accessMethodOid);

  /// <summary>Enumerates the AccessDescription values described in this extension, filtering the results to include only items using the specified access method and having a content data type of URI.</summary>
  /// <param name="accessMethodOid">The dotted-decimal form of the access method for filtering.</param>
  /// <exception cref="T:System.ArgumentNullException">`accessMethodOid` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of the extension could not be decoded successfully.</exception>
  /// <returns>The URI-typed access location values that correspond to the requested access method.</returns>
  public IEnumerable<string> EnumerateUris(string accessMethodOid);
}
