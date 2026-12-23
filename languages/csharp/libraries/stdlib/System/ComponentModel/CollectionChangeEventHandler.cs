using System.ComponentModel;

/// <summary>Represents the method that handles the `System.Data.DataColumnCollection.CollectionChanged` event raised when adding elements to or removing elements from a collection.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.CollectionChangeEventArgs` that contains the event data.</param>
public class CollectionChangeEventHandler : MulticastDelegate {

  /// <summary>Call `new CollectionChangeEventHandler(object, method)`.</summary>
  public CollectionChangeEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, CollectionChangeEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, CollectionChangeEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
