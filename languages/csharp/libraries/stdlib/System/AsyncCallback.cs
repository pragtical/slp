using System;

/// <summary>References a method to be called when a corresponding asynchronous operation completes.</summary>
/// <param name="ar">The result of the asynchronous operation.</param>
public class AsyncCallback : MulticastDelegate {

  /// <summary>Call `new AsyncCallback(object, method)`.</summary>
  public AsyncCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(ar)`.</summary>
  public void Invoke(IAsyncResult ar);

  /// <summary>Call `BeginInvoke(ar, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(IAsyncResult ar, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
