using System.Net;

/// <summary>Represents the method that notifies callers when a continue response is received by the client.</summary>
/// <param name="StatusCode">The numeric value of the HTTP status from the server.</param>
/// <param name="httpHeaders">The headers returned with the 100-continue response from the server.</param>
public class HttpContinueDelegate : MulticastDelegate {

  /// <summary>Call `new HttpContinueDelegate(object, method)`.</summary>
  public HttpContinueDelegate(object object, IntPtr method);

  /// <summary>Call `Invoke(StatusCode, httpHeaders)`.</summary>
  public void Invoke(int StatusCode, WebHeaderCollection httpHeaders);

  /// <summary>Call `BeginInvoke(StatusCode, httpHeaders, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(int StatusCode, WebHeaderCollection httpHeaders, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
