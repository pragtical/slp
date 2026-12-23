using System.Threading;

/// <summary>Represents the method that will handle the `System.Windows.Forms.Application.ThreadException` event of an `System.Windows.Forms.Application`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Threading.ThreadExceptionEventArgs` that contains the event data.</param>
public class ThreadExceptionEventHandler : MulticastDelegate {

  /// <summary>Call `new ThreadExceptionEventHandler(object, method)`.</summary>
  public ThreadExceptionEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ThreadExceptionEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ThreadExceptionEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
