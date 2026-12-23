using System.ComponentModel;

/// <summary>Represents the method that will handle the `System.ComponentModel.BackgroundWorker.ProgressChanged` event of the `System.ComponentModel.BackgroundWorker` class. This class cannot be inherited.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.ProgressChangedEventArgs` that contains the event data.</param>
public class ProgressChangedEventHandler : MulticastDelegate {

  /// <summary>Call `new ProgressChangedEventHandler(object, method)`.</summary>
  public ProgressChangedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ProgressChangedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ProgressChangedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
