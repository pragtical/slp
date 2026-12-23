using System.Net.Security;

/// <summary>Represents the asynchronous callback method that will select session properties based on the name requested by the client.</summary>
/// <param name="stream">The TLS stream on which the authentication happens.</param>
/// <param name="clientHelloInfo">Information from the Client Hello message.</param>
/// <param name="state">The information that was passed when registering the callback.</param>
/// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
/// <returns>A server authentication property bag.</returns>
public class ServerOptionsSelectionCallback : MulticastDelegate {

  /// <summary>Call `new ServerOptionsSelectionCallback(object, method)`.</summary>
  public ServerOptionsSelectionCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(stream, clientHelloInfo, state, cancellationToken)` to obtain a `ValueTask&lt;SslServerAuthenticationOptions&gt;` value.</summary>
  public ValueTask<SslServerAuthenticationOptions> Invoke(SslStream stream, SslClientHelloInfo clientHelloInfo, object state, CancellationToken cancellationToken);

  /// <summary>Call `BeginInvoke(stream, clientHelloInfo, state, cancellationToken, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(SslStream stream, SslClientHelloInfo clientHelloInfo, object state, CancellationToken cancellationToken, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `ValueTask&lt;SslServerAuthenticationOptions&gt;` value.</summary>
  public ValueTask<SslServerAuthenticationOptions> EndInvoke(IAsyncResult result);
}
