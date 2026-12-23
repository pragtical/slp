using System.Net.Security;

/// <summary>Represents a trust policy for use with SSL/TLS connections.</summary>
public class SslCertificateTrust {

  /// <summary>Creates a new `System.Net.Security.SslCertificateTrust`.</summary>
  /// <param name="trustList">The collection containing the trusted certificates.</param>
  /// <param name="sendTrustInHandshake">`true` for the server to send a list of trusted certificate authorities during the TLS handshake; `false` not to send the list.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">`sendTrustInHandshake` is `true` and the current platform does not support sending trusted issuers list in handshake.</exception>
  /// <returns>Represents a trust policy.</returns>
  public static SslCertificateTrust CreateForX509Collection(X509Certificate2Collection trustList, bool sendTrustInHandshake = false);

  /// <summary>Creates a new `System.Net.Security.SslCertificateTrust`.</summary>
  /// <param name="store">The store containing the trusted certificates.</param>
  /// <param name="sendTrustInHandshake">`true` for the server to send a list of trusted certificate authorities during the TLS handshake; `false` not to send the list.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">`sendTrustInHandshake` is `true` and the current platform does not support sending trusted issuers list in handshake, or (on Windows) the `store`'s location is not `System.Security.Cryptography.X509Certificates.StoreLocation.LocalMachine`.</exception>
  /// <returns>Represents a trust policy.</returns>
  public static SslCertificateTrust CreateForX509Store(X509Store store, bool sendTrustInHandshake = false);
}
