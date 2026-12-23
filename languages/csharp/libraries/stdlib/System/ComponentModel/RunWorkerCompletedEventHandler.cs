using System.ComponentModel;

/// <summary>Represents the method that will handle the `System.ComponentModel.BackgroundWorker.RunWorkerCompleted` event of a `System.ComponentModel.BackgroundWorker` class.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.RunWorkerCompletedEventArgs` that contains the event data.</param>
public class RunWorkerCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new RunWorkerCompletedEventHandler(object, method)`.</summary>
  public RunWorkerCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, RunWorkerCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, RunWorkerCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
