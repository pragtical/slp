using System.Security.Cryptography.X509Certificates;

/// <summary>This class facilitates building a subject alternative name extension for an X.509 certificate.</summary>
public class SubjectAlternativeNameBuilder {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.SubjectAlternativeNameBuilder` class.</summary>
  public SubjectAlternativeNameBuilder();

  /// <summary>Adds a DNS Name to the subject alternative name extension.</summary>
  /// <param name="dnsName">The DNS name to be added.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`dnsName` is either `null` or `System.String.Empty`.</exception>
  public void AddDnsName(string dnsName);

  /// <summary>Adds an email address to the subject alternative name extension.</summary>
  /// <param name="emailAddress">The email address to be added.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`emailAddress` is either `null` or `System.String.Empty`.</exception>
  public void AddEmailAddress(string emailAddress);

  /// <summary>Adds an IP address to the subject alternative name extension.</summary>
  /// <param name="ipAddress">The IP address to be added.</param>
  /// <exception cref="T:System.ArgumentNullException">`ipAddress` is `null`.</exception>
  public void AddIpAddress(IPAddress ipAddress);

  /// <summary>Call `AddRegisteredId(registeredId)`.</summary>
  public void AddRegisteredId(string registeredId);

  /// <summary>Adds a Uniform Resource Identifier (URI) to the subject alternative name extension.</summary>
  /// <param name="uri">The URI to be added.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null`.</exception>
  public void AddUri(Uri uri);

  /// <summary>Adds a User Principal Name (UPN) to the subject alternative name extension.</summary>
  /// <param name="upn">The UPN to be added.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`upn` is either `null` or `System.String.Empty`.</exception>
  public void AddUserPrincipalName(string upn);

  /// <summary>Returns an `System.Security.Cryptography.X509Certificates.X509Extension` object that represents the encoded subject alternative name extension.</summary>
  /// <param name="critical">`true` to mark the extension as `System.Security.Cryptography.X509Certificates.X509Extension.Critical`; otherwise, `false`. The default value is `false`.</param>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Extension` object that represents the encoded subject alternative name extension.</returns>
  public X509Extension Build(bool critical = false);
}
