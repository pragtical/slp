using System.IO;

/// <summary>Represents the method that will handle the `System.IO.FileSystemWatcher.Renamed` event of a `System.IO.FileSystemWatcher` class.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The `System.IO.RenamedEventArgs` that contains the event data.</param>
public class RenamedEventHandler : MulticastDelegate {

  /// <summary>Call `new RenamedEventHandler(object, method)`.</summary>
  public RenamedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, RenamedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, RenamedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
