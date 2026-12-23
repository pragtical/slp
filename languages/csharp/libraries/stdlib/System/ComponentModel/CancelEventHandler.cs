using System.ComponentModel;

/// <summary>Represents the method that handles a cancelable event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.CancelEventArgs` that contains the event data.</param>
public class CancelEventHandler : MulticastDelegate {

  /// <summary>Call `new CancelEventHandler(object, method)`.</summary>
  public CancelEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, CancelEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, CancelEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
