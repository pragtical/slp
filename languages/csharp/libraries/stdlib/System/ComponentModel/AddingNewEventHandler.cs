using System.ComponentModel;

/// <summary>Represents the method that will handle the `System.Windows.Forms.BindingSource.AddingNew` event.</summary>
/// <param name="sender">The source of the event, typically a data container or data-bound collection.</param>
/// <param name="e">A `System.ComponentModel.AddingNewEventArgs` that contains the event data.</param>
public class AddingNewEventHandler : MulticastDelegate {

  /// <summary>Call `new AddingNewEventHandler(object, method)`.</summary>
  public AddingNewEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, AddingNewEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, AddingNewEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
