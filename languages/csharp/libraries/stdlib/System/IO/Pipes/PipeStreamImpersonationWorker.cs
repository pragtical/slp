using System.IO.Pipes;

/// <summary>Represents the method to call as the client.</summary>
public class PipeStreamImpersonationWorker : MulticastDelegate {

  /// <summary>Call `new PipeStreamImpersonationWorker(object, method)`.</summary>
  public PipeStreamImpersonationWorker(object object, IntPtr method);

  /// <summary>Call `Invoke()`.</summary>
  public void Invoke();

  /// <summary>Call `BeginInvoke(callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
