using System.Threading;

/// <summary>Represents a method to be called when a message is to be dispatched to a synchronization context.</summary>
/// <param name="state">The object passed to the delegate.</param>
public class SendOrPostCallback : MulticastDelegate {

  /// <summary>Call `new SendOrPostCallback(object, method)`.</summary>
  public SendOrPostCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(state)`.</summary>
  public void Invoke(object state);

  /// <summary>Call `BeginInvoke(state, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object state, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
