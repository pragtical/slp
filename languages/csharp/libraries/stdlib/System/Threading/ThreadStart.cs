using System.Threading;

/// <summary>Represents the method that executes on a `System.Threading.Thread`.</summary>
public class ThreadStart : MulticastDelegate {

  /// <summary>Call `new ThreadStart(object, method)`.</summary>
  public ThreadStart(object object, IntPtr method);

  /// <summary>Call `Invoke()`.</summary>
  public void Invoke();

  /// <summary>Call `BeginInvoke(callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
