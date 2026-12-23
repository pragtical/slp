using System.Threading;

/// <summary>Receives the error code, number of bytes, and overlapped value type when an I/O operation completes on the thread pool.</summary>
/// <param name="errorCode">The error code.</param>
/// <param name="numBytes">The number of bytes that are transferred.</param>
/// <param name="pOVERLAP">A `System.Threading.NativeOverlapped` representing an unmanaged pointer to the native overlapped value type.</param>
public class IOCompletionCallback : MulticastDelegate {

  /// <summary>Call `new IOCompletionCallback(object, method)`.</summary>
  public IOCompletionCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(errorCode, numBytes, pOVERLAP)`.</summary>
  public void Invoke(uint errorCode, uint numBytes, NativeOverlapped* pOVERLAP);

  /// <summary>Call `BeginInvoke(errorCode, numBytes, pOVERLAP, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(uint errorCode, uint numBytes, NativeOverlapped* pOVERLAP, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
