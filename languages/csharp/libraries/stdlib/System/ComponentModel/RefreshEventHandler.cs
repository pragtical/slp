using System.ComponentModel;

/// <summary>Represents the method that handles the `System.ComponentModel.TypeDescriptor.Refreshed` event raised when a `System.Type` or component is changed during design time.</summary>
/// <param name="e">A `System.ComponentModel.RefreshEventArgs` that contains the component or `System.Type` that changed.</param>
public class RefreshEventHandler : MulticastDelegate {

  /// <summary>Call `new RefreshEventHandler(object, method)`.</summary>
  public RefreshEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(e)`.</summary>
  public void Invoke(RefreshEventArgs e);

  /// <summary>Call `BeginInvoke(e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(RefreshEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
