using System.IO;

/// <summary>Represents the method that will handle the `System.IO.FileSystemWatcher.Changed`, `System.IO.FileSystemWatcher.Created`, or `System.IO.FileSystemWatcher.Deleted` event of a `System.IO.FileSystemWatcher` class.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The `System.IO.FileSystemEventArgs` that contains the event data.</param>
public class FileSystemEventHandler : MulticastDelegate {

  /// <summary>Call `new FileSystemEventHandler(object, method)`.</summary>
  public FileSystemEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, FileSystemEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, FileSystemEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
