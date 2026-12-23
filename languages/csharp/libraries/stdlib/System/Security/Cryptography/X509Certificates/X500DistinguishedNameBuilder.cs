using System.Security.Cryptography.X509Certificates;

/// <summary>Facilitates building a distinguished name for an X.509 certificate.</summary>
public class X500DistinguishedNameBuilder {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X500DistinguishedNameBuilder` class.</summary>
  public X500DistinguishedNameBuilder();

  /// <summary>Adds a `Relative Distinguished Name` attribute identified by an OID.</summary>
  /// <param name="oid">The OID of the attribute.</param>
  /// <param name="value">The value of the attribute.</param>
  /// <param name="stringEncodingType">The encoding type to use when encoding the `value` in to the attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`oid` or `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`oid` does not contain a valid OID. -or- `stringEncodingType` is not a type for character strings. -or- `value` is not encodable as defined by `stringEncodingType`.</exception>
  public void Add(Oid oid, string value, Nullable<UniversalTagNumber> stringEncodingType = default);

  /// <summary>Adds a `Relative Distinguished Name` attribute identified by an OID.</summary>
  /// <param name="oidValue">The OID of the attribute.</param>
  /// <param name="value">The value of the attribute.</param>
  /// <param name="stringEncodingType">The encoding type to use when encoding the `value` in to the attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`oidValue` or `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`oidValue` is an empty string or not a valid OID. -or- `stringEncodingType` is not a type for character strings. -or- `value` is not encodable as defined by `stringEncodingType`.</exception>
  public void Add(string oidValue, string value, Nullable<UniversalTagNumber> stringEncodingType = default);

  /// <summary>Adds a common name attribute.</summary>
  /// <param name="commonName">The common name to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`commonName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`commonName` is empty.</exception>
  public void AddCommonName(string commonName);

  /// <summary>Adds a country or region attribute.</summary>
  /// <param name="twoLetterCode">The two letter code of the country or region.</param>
  /// <exception cref="T:System.ArgumentNullException">`twoLetterCode` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`twoLetterCode` is not exactly two characters, or contains characters that are not A through Z.</exception>
  public void AddCountryOrRegion(string twoLetterCode);

  /// <summary>Adds a domain component attribute.</summary>
  /// <param name="domainComponent">The domain component to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`domainComponent` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`domainComponent` is empty.</exception>
  public void AddDomainComponent(string domainComponent);

  /// <summary>Adds an email address attribute.</summary>
  /// <param name="emailAddress">The email address to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`emailAddress` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`emailAddress` is empty or exceeds 255 characters.</exception>
  public void AddEmailAddress(string emailAddress);

  /// <summary>Adds a locality name attribute.</summary>
  /// <param name="localityName">The locality name to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`localityName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`localityName` is empty.</exception>
  public void AddLocalityName(string localityName);

  /// <summary>Adds an organizational unit name attribute.</summary>
  /// <param name="organizationalUnitName">The organizational unit name to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`organizationalUnitName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`organizationalUnitName` is empty.</exception>
  public void AddOrganizationalUnitName(string organizationalUnitName);

  /// <summary>Adds an organization name attribute.</summary>
  /// <param name="organizationName">The organization name to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`organizationName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`organizationName` is empty.</exception>
  public void AddOrganizationName(string organizationName);

  /// <summary>Adds a state or province name attribute.</summary>
  /// <param name="stateOrProvinceName">The state or province name to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`stateOrProvinceName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`stateOrProvinceName` is empty.</exception>
  public void AddStateOrProvinceName(string stateOrProvinceName);

  /// <summary>Builds an `System.Security.Cryptography.X509Certificates.X500DistinguishedName` that represents the encoded attributes.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X500DistinguishedName` that represents the encoded attributes.</returns>
  public X500DistinguishedName Build();
}
