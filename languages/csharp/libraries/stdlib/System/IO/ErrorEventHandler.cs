using System.IO;

/// <summary>Represents the method that will handle the `System.IO.FileSystemWatcher.Error` event of a `System.IO.FileSystemWatcher` object.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An `System.IO.ErrorEventArgs` object that contains the event data.</param>
public class ErrorEventHandler : MulticastDelegate {

  /// <summary>Call `new ErrorEventHandler(object, method)`.</summary>
  public ErrorEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ErrorEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ErrorEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
