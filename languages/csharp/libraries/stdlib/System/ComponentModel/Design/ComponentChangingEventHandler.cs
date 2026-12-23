using System.ComponentModel.Design;

/// <summary>Represents the method that will handle a `System.ComponentModel.Design.IComponentChangeService.ComponentChanging` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.Design.ComponentChangingEventArgs` event that contains the event data.</param>
public class ComponentChangingEventHandler : MulticastDelegate {

  /// <summary>Call `new ComponentChangingEventHandler(object, method)`.</summary>
  public ComponentChangingEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ComponentChangingEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ComponentChangingEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
