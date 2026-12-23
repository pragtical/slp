using System.ComponentModel;

/// <summary>Represents the method that will handle the `System.ComponentModel.IBindingList.ListChanged` event of the `System.ComponentModel.IBindingList` class.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.ListChangedEventArgs` that contains the event data.</param>
public class ListChangedEventHandler : MulticastDelegate {

  /// <summary>Call `new ListChangedEventHandler(object, method)`.</summary>
  public ListChangedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ListChangedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ListChangedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
