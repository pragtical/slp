using System.Threading;

/// <summary>Represents a method to be called within a new context.</summary>
/// <param name="state">An object containing information to be used by the callback method each time it executes.</param>
public class ContextCallback : MulticastDelegate {

  /// <summary>Call `new ContextCallback(object, method)`.</summary>
  public ContextCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(state)`.</summary>
  public void Invoke(object state);

  /// <summary>Call `BeginInvoke(state, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object state, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
