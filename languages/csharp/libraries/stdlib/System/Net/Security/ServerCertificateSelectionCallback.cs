using System.Net.Security;

/// <summary>Selects the server Secure Sockets Layer (SSL) certificate.</summary>
/// <param name="sender">A `System.Net.Security.SslStream` object.</param>
/// <param name="hostName">The host name requested by the client. If the client doesn't use the host_name TLS extension, the `hostName` is an empty string.</param>
/// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate` used for establishing an SSL connection.</returns>
public class ServerCertificateSelectionCallback : MulticastDelegate {

  /// <summary>Call `new ServerCertificateSelectionCallback(object, method)`.</summary>
  public ServerCertificateSelectionCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, hostName)` to obtain a `X509Certificate` value.</summary>
  public X509Certificate Invoke(object sender, string hostName);

  /// <summary>Call `BeginInvoke(sender, hostName, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, string hostName, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `X509Certificate` value.</summary>
  public X509Certificate EndInvoke(IAsyncResult result);
}
