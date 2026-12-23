using System.Net;

/// <summary>Selects the authentication scheme for an `System.Net.HttpListener` instance.</summary>
/// <param name="httpRequest">The `System.Net.HttpListenerRequest` instance for which to select an authentication scheme.</param>
/// <returns>One of the `System.Net.AuthenticationSchemes` values that indicates the method of authentication to use for the specified client request.</returns>
public class AuthenticationSchemeSelector : MulticastDelegate {

  /// <summary>Call `new AuthenticationSchemeSelector(object, method)`.</summary>
  public AuthenticationSchemeSelector(object object, IntPtr method);

  /// <summary>Call `Invoke(httpRequest)` to obtain a `AuthenticationSchemes` value.</summary>
  public AuthenticationSchemes Invoke(HttpListenerRequest httpRequest);

  /// <summary>Call `BeginInvoke(httpRequest, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(HttpListenerRequest httpRequest, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `AuthenticationSchemes` value.</summary>
  public AuthenticationSchemes EndInvoke(IAsyncResult result);
}
