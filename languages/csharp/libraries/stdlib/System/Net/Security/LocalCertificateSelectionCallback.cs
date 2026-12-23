using System.Net.Security;

/// <summary>Selects the local Secure Sockets Layer (SSL) certificate used for authentication.</summary>
/// <param name="sender">An object that contains state information for this validation.</param>
/// <param name="targetHost">The host server specified by the client.</param>
/// <param name="localCertificates">An `System.Security.Cryptography.X509Certificates.X509CertificateCollection` containing local certificates.</param>
/// <param name="remoteCertificate">The certificate used to authenticate the remote party.</param>
/// <param name="acceptableIssuers">A `System.String` array of certificate issuers acceptable to the remote party.</param>
/// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate` used for establishing an SSL connection.</returns>
public class LocalCertificateSelectionCallback : MulticastDelegate {

  /// <summary>Call `new LocalCertificateSelectionCallback(object, method)`.</summary>
  public LocalCertificateSelectionCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, targetHost, localCertificates, remoteCertificate, acceptableIssuers)` to obtain a `X509Certificate` value.</summary>
  public X509Certificate Invoke(object sender, string targetHost, X509CertificateCollection localCertificates, X509Certificate remoteCertificate, string[] acceptableIssuers);

  /// <summary>Call `BeginInvoke(sender, targetHost, localCertificates, remoteCertificate, acceptableIssuers, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, string targetHost, X509CertificateCollection localCertificates, X509Certificate remoteCertificate, string[] acceptableIssuers, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `X509Certificate` value.</summary>
  public X509Certificate EndInvoke(IAsyncResult result);
}
