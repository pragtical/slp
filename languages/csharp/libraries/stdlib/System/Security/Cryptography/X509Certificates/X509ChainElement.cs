using System.Security.Cryptography.X509Certificates;

/// <summary>Represents an element of an X.509 chain.</summary>
public class X509ChainElement {

  /// <summary>Gets the X.509 certificate at a particular chain element.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate2` object.</returns>
  public X509Certificate2 Certificate { get; }

  /// <summary>Gets the error status of the current X.509 certificate in a chain.</summary>
  /// <returns>An array of `System.Security.Cryptography.X509Certificates.X509ChainStatus` objects.</returns>
  public X509ChainStatus[] ChainElementStatus { get; }

  /// <summary>Gets additional error information from an unmanaged certificate chain structure.</summary>
  /// <returns>A string representing the `pwszExtendedErrorInfo` member of the unmanaged `CERT_CHAIN_ELEMENT` structure in the Crypto API.</returns>
  public string Information { get; }
}
