using System.ComponentModel.Design;

/// <summary>Represents the method that will handle the `System.ComponentModel.Design.IDesignerEventService.ActiveDesignerChanged` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An `System.ComponentModel.Design.ActiveDesignerEventArgs` that contains the event data.</param>
public class ActiveDesignerEventHandler : MulticastDelegate {

  /// <summary>Call `new ActiveDesignerEventHandler(object, method)`.</summary>
  public ActiveDesignerEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ActiveDesignerEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ActiveDesignerEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
