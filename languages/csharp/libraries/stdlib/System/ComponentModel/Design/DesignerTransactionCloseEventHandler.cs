using System.ComponentModel.Design;

/// <summary>Represents the method that handles the `System.ComponentModel.Design.IDesignerHost.TransactionClosed` and `System.ComponentModel.Design.IDesignerHost.TransactionClosing` events of a designer.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.Design.DesignerTransactionCloseEventArgs` that contains the event data.</param>
public class DesignerTransactionCloseEventHandler : MulticastDelegate {

  /// <summary>Call `new DesignerTransactionCloseEventHandler(object, method)`.</summary>
  public DesignerTransactionCloseEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DesignerTransactionCloseEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DesignerTransactionCloseEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
