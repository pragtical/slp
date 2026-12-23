using System.ComponentModel.Design;

/// <summary>Represents the method that will handle the `System.ComponentModel.Design.IComponentChangeService.ComponentAdding`, `System.ComponentModel.Design.IComponentChangeService.ComponentAdded`, `System.ComponentModel.Design.IComponentChangeService.ComponentRemoving`, and `System.ComponentModel.Design.IComponentChangeService.ComponentRemoved` events raised for component-level events.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.Design.ComponentEventArgs` that contains the event data.</param>
public class ComponentEventHandler : MulticastDelegate {

  /// <summary>Call `new ComponentEventHandler(object, method)`.</summary>
  public ComponentEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ComponentEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ComponentEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
