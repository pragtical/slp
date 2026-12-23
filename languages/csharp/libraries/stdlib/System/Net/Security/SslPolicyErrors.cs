using System.Net.Security;

/// <summary>Enumerates Secure Socket Layer (SSL) policy errors.</summary>
public enum SslPolicyErrors {

  /// <summary>No SSL policy errors.</summary>
  None,

  /// <summary>Certificate not available.</summary>
  RemoteCertificateNotAvailable,

  /// <summary>Certificate name mismatch.</summary>
  RemoteCertificateNameMismatch,

  /// <summary>`System.Security.Cryptography.X509Certificates.X509Chain.ChainStatus` has returned a non empty array.</summary>
  RemoteCertificateChainErrors,
}
