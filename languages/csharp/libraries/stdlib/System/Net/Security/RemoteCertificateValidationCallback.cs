using System.Net.Security;

/// <summary>Verifies the remote Secure Sockets Layer (SSL) certificate used for authentication.</summary>
/// <param name="sender">An object that contains state information for this validation.</param>
/// <param name="certificate">The certificate used to authenticate the remote party.</param>
/// <param name="chain">The chain of certificate authorities associated with the remote certificate.</param>
/// <param name="sslPolicyErrors">One or more errors associated with the remote certificate.</param>
/// <returns>A `System.Boolean` value that determines whether the specified certificate is accepted for authentication.</returns>
public class RemoteCertificateValidationCallback : MulticastDelegate {

  /// <summary>Call `new RemoteCertificateValidationCallback(object, method)`.</summary>
  public RemoteCertificateValidationCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, certificate, chain, sslPolicyErrors)` to obtain a `bool` value.</summary>
  public bool Invoke(object sender, X509Certificate certificate, X509Chain chain, SslPolicyErrors sslPolicyErrors);

  /// <summary>Call `BeginInvoke(sender, certificate, chain, sslPolicyErrors, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, X509Certificate certificate, X509Chain chain, SslPolicyErrors sslPolicyErrors, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `bool` value.</summary>
  public bool EndInvoke(IAsyncResult result);
}
