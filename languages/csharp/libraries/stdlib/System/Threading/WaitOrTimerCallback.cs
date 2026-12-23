using System.Threading;

/// <summary>Represents a method to be called when a `System.Threading.WaitHandle` is signaled or times out.</summary>
/// <param name="state">An object containing information to be used by the callback method each time it executes.</param>
/// <param name="timedOut">`true` if the `System.Threading.WaitHandle` timed out; `false` if it was signaled.</param>
public class WaitOrTimerCallback : MulticastDelegate {

  /// <summary>Call `new WaitOrTimerCallback(object, method)`.</summary>
  public WaitOrTimerCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(state, timedOut)`.</summary>
  public void Invoke(object state, bool timedOut);

  /// <summary>Call `BeginInvoke(state, timedOut, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object state, bool timedOut, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
