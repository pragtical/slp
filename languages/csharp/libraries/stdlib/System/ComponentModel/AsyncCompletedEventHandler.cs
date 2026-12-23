using System.ComponentModel;

/// <summary>Represents the method that will handle the MethodName`Completed` event of an asynchronous operation.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An `System.ComponentModel.AsyncCompletedEventArgs` that contains the event data.</param>
public class AsyncCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new AsyncCompletedEventHandler(object, method)`.</summary>
  public AsyncCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, AsyncCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, AsyncCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
