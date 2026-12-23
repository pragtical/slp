using System.Threading;

/// <summary>Represents the method that handles calls from a `System.Threading.Timer`.</summary>
/// <param name="state">An object containing application-specific information relevant to the method invoked by this delegate, or `null`.</param>
public class TimerCallback : MulticastDelegate {

  /// <summary>Call `new TimerCallback(object, method)`.</summary>
  public TimerCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(state)`.</summary>
  public void Invoke(object state);

  /// <summary>Call `BeginInvoke(state, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object state, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
