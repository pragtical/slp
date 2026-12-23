using System.Threading;

/// <summary>Represents a callback method to be executed by a thread pool thread.</summary>
/// <param name="state">An object containing information to be used by the callback method.</param>
public class WaitCallback : MulticastDelegate {

  /// <summary>Call `new WaitCallback(object, method)`.</summary>
  public WaitCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(state)`.</summary>
  public void Invoke(object state);

  /// <summary>Call `BeginInvoke(state, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object state, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
