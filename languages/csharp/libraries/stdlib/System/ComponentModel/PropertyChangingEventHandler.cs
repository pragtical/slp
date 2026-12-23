using System.ComponentModel;

/// <summary>Represents the method that will handle the `System.ComponentModel.INotifyPropertyChanging.PropertyChanging` event of an `System.ComponentModel.INotifyPropertyChanging` interface.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.PropertyChangingEventArgs` that contains the event data.</param>
public class PropertyChangingEventHandler : MulticastDelegate {

  /// <summary>Call `new PropertyChangingEventHandler(object, method)`.</summary>
  public PropertyChangingEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, PropertyChangingEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, PropertyChangingEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
