using System.Collections.Specialized;

/// <summary>Represents the method that handles the `System.Collections.Specialized.INotifyCollectionChanged.CollectionChanged` event.</summary>
/// <param name="sender">The object that raised the event.</param>
/// <param name="e">Information about the event.</param>
public class NotifyCollectionChangedEventHandler : MulticastDelegate {

  /// <summary>Call `new NotifyCollectionChangedEventHandler(object, method)`.</summary>
  public NotifyCollectionChangedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, NotifyCollectionChangedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, NotifyCollectionChangedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
