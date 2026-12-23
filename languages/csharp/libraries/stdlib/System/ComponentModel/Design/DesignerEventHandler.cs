using System.ComponentModel.Design;

/// <summary>Represents the method that will handle the `System.ComponentModel.Design.IDesignerEventService.DesignerCreated` and `System.ComponentModel.Design.IDesignerEventService.DesignerDisposed` events that are raised when a document is created or disposed of.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.Design.DesignerEventArgs` that contains the event data.</param>
public class DesignerEventHandler : MulticastDelegate {

  /// <summary>Call `new DesignerEventHandler(object, method)`.</summary>
  public DesignerEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DesignerEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DesignerEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
