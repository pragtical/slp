using System.Net.Security;

/// <summary>Represents a set of certificates used for building a certificate chain.</summary>
public class SslStreamCertificateContext {

  /// <summary>Gets the intermediate certificates for the built chain.</summary>
  public ReadOnlyCollection<X509Certificate2> IntermediateCertificates { get; }

  /// <summary>Gets the target (leaf) certificate of the built chain.</summary>
  public X509Certificate2 TargetCertificate { get; }

  /// <summary>Attempts to build the certificate chain from the provided certificates.</summary>
  /// <param name="target">The server certificate.</param>
  /// <param name="additionalCertificates">Supplementary certificates used to build the certificate chain.</param>
  /// <param name="offline">`false` to indicate that the missing certificates can be downloaded from the network; `true` to indicate that only available X509Certificate stores should be searched for missing certificates.</param>
  /// <exception cref="T:System.NotSupportedException">`target` doesn't have an associated private key.</exception>
  /// <returns>The certificate context with the newly created certificate chain.</returns>
  public static SslStreamCertificateContext Create(X509Certificate2 target, X509Certificate2Collection additionalCertificates, bool offline);

  /// <summary>Attempts to build the certificate chain from the provided certificates.</summary>
  /// <param name="target">The server certificate.</param>
  /// <param name="additionalCertificates">Supplementary certificates used to build the certificate chain.</param>
  /// <param name="offline">`false` to indicate that the missing certificates can be downloaded from the network; `true` to indicate that only available X509Certificate stores should be searched for missing certificates.</param>
  /// <param name="trust">An optional trust policy, to replace the default system trust.</param>
  /// <exception cref="T:System.NotSupportedException">`target` doesn't have an associated private key.</exception>
  /// <returns>The certificate context with the newly created certificate chain.</returns>
  public static SslStreamCertificateContext Create(X509Certificate2 target, X509Certificate2Collection additionalCertificates, bool offline = false, SslCertificateTrust trust = default);
}
