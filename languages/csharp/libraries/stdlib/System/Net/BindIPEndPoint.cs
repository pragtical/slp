using System.Net;

/// <summary>Represents the method that specifies a local Internet Protocol address and port number for a `System.Net.ServicePoint`.</summary>
/// <param name="servicePoint">The `System.Net.ServicePoint` associated with the connection to be created.</param>
/// <param name="remoteEndPoint">The remote `System.Net.IPEndPoint` that specifies the remote host.</param>
/// <param name="retryCount">The number of times this delegate was called for a specified connection.</param>
/// <exception cref="T:System.OverflowException">`retryCount` is equal to `System.Int32.MaxValue`</exception>
/// <returns>The local `System.Net.IPEndPoint` to which the `System.Net.ServicePoint` is bound.</returns>
public class BindIPEndPoint : MulticastDelegate {

  /// <summary>Call `new BindIPEndPoint(object, method)`.</summary>
  public BindIPEndPoint(object object, IntPtr method);

  /// <summary>Call `Invoke(servicePoint, remoteEndPoint, retryCount)` to obtain a `IPEndPoint` value.</summary>
  public IPEndPoint Invoke(ServicePoint servicePoint, IPEndPoint remoteEndPoint, int retryCount);

  /// <summary>Call `BeginInvoke(servicePoint, remoteEndPoint, retryCount, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(ServicePoint servicePoint, IPEndPoint remoteEndPoint, int retryCount, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `IPEndPoint` value.</summary>
  public IPEndPoint EndInvoke(IAsyncResult result);
}
