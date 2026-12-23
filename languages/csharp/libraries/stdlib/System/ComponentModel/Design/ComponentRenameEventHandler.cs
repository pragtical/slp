using System.ComponentModel.Design;

/// <summary>Represents the method that will handle a `System.ComponentModel.Design.IComponentChangeService.ComponentRename` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.Design.ComponentRenameEventArgs` that contains the event data.</param>
public class ComponentRenameEventHandler : MulticastDelegate {

  /// <summary>Call `new ComponentRenameEventHandler(object, method)`.</summary>
  public ComponentRenameEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ComponentRenameEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ComponentRenameEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
