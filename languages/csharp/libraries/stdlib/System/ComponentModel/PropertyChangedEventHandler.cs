using System.ComponentModel;

/// <summary>Represents the method that will handle the `System.ComponentModel.INotifyPropertyChanged.PropertyChanged` event raised when a property is changed on a component.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.PropertyChangedEventArgs` that contains the event data.</param>
public class PropertyChangedEventHandler : MulticastDelegate {

  /// <summary>Call `new PropertyChangedEventHandler(object, method)`.</summary>
  public PropertyChangedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, PropertyChangedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, PropertyChangedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
