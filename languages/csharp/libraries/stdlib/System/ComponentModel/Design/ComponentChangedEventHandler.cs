using System.ComponentModel.Design;

/// <summary>Represents the method that will handle a `System.ComponentModel.Design.IComponentChangeService.ComponentChanged` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.Design.ComponentChangedEventArgs` that contains the event data.</param>
public class ComponentChangedEventHandler : MulticastDelegate {

  /// <summary>Call `new ComponentChangedEventHandler(object, method)`.</summary>
  public ComponentChangedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ComponentChangedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ComponentChangedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
