using System.Security.Cryptography.X509Certificates;

/// <summary>Represents the chain policy to be applied when building an X509 certificate chain. This class cannot be inherited.</summary>
public class X509ChainPolicy {

  /// <summary>Gets a collection of object identifiers (OIDs) specifying which application policies or enhanced key usages (EKUs) the certificate must support.</summary>
  /// <returns>An `System.Security.Cryptography.OidCollection` object.</returns>
  public OidCollection ApplicationPolicy { get; }

  /// <summary>Gets a collection of object identifiers (OIDs) specifying which certificate policies the certificate must support.</summary>
  /// <returns>An `System.Security.Cryptography.OidCollection` object.</returns>
  public OidCollection CertificatePolicy { get; }

  /// <summary>Represents a collection of certificates replacing the default certificate trust.</summary>
  /// <returns>A collection of certificates replacing the default certificate trust.</returns>
  public X509Certificate2Collection CustomTrustStore { get; }

  /// <summary>Gets or sets a value that indicates whether the chain engine can use the Authority Information Access (AIA) extension to locate unknown issuer certificates.</summary>
  /// <returns>`true` if using the AIA extension is disabled; otherwise, `false`. The default is `false`.</returns>
  public bool DisableCertificateDownloads { get; set; }

  /// <summary>Gets an object that represents an additional collection of certificates that can be searched by the chaining engine when validating a certificate chain.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</returns>
  public X509Certificate2Collection ExtraStore { get; }

  /// <summary>Gets or sets values for X509 revocation flags.</summary>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.X509Certificates.X509RevocationFlag` value supplied is not a valid flag.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509RevocationFlag` object.</returns>
  public X509RevocationFlag RevocationFlag { get; set; }

  /// <summary>Gets or sets values for X509 certificate revocation mode.</summary>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.X509Certificates.X509RevocationMode` value supplied is not a valid flag.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509RevocationMode` object.</returns>
  public X509RevocationMode RevocationMode { get; set; }

  /// <summary>The mode determining the root trust for building the certificate chain.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509ChainTrustMode` value determining the root trust.</returns>
  public X509ChainTrustMode TrustMode { get; set; }

  /// <summary>Gets or sets the maximum amount of time to be spent during online revocation verification or downloading the certificate revocation list (CRL). A value of `System.TimeSpan.Zero` means there are no limits.</summary>
  /// <returns>A `System.TimeSpan` object.</returns>
  public TimeSpan UrlRetrievalTimeout { get; set; }

  /// <summary>Gets verification flags for the certificate.</summary>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.X509Certificates.X509VerificationFlags` value supplied is not a valid flag. `System.Security.Cryptography.X509Certificates.X509VerificationFlags.NoFlag` is the default value.</exception>
  /// <returns>A value from the `System.Security.Cryptography.X509Certificates.X509VerificationFlags` enumeration.</returns>
  public X509VerificationFlags VerificationFlags { get; set; }

  /// <summary>Gets or sets the time for which the chain is to be validated.</summary>
  /// <returns>A `System.DateTime` object.</returns>
  public DateTime VerificationTime { get; set; }

  /// <summary>Gets or sets a value that indicates whether the chain validation should use `System.Security.Cryptography.X509Certificates.X509ChainPolicy.VerificationTime` or the current system time when building an X.509 certificate chain.</summary>
  /// <returns>`true` if `System.Security.Cryptography.X509Certificates.X509ChainPolicy.VerificationTime` is ignored and the current system time is used; otherwise `false`. The default is `true`.</returns>
  public bool VerificationTimeIgnored { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509ChainPolicy` class.</summary>
  public X509ChainPolicy();

  /// <summary>Creates a new chain policy instance that has the same settings as this instance.</summary>
  /// <returns>A new chain policy instance that has the same settings as this instance.</returns>
  public X509ChainPolicy Clone();

  /// <summary>Resets the `System.Security.Cryptography.X509Certificates.X509ChainPolicy` members to their default values.</summary>
  public void Reset();
}
