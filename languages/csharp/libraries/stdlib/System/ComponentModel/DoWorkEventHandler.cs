using System.ComponentModel;

/// <summary>Represents the method that will handle the `System.ComponentModel.BackgroundWorker.DoWork` event. This class cannot be inherited.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.DoWorkEventArgs` that contains the event data.</param>
public class DoWorkEventHandler : MulticastDelegate {

  /// <summary>Call `new DoWorkEventHandler(object, method)`.</summary>
  public DoWorkEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DoWorkEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DoWorkEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
