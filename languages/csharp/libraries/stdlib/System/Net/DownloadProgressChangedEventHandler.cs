using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.DownloadProgressChanged` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.DownloadProgressChangedEventArgs` containing event data.</param>
public class DownloadProgressChangedEventHandler : MulticastDelegate {

  /// <summary>Call `new DownloadProgressChangedEventHandler(object, method)`.</summary>
  public DownloadProgressChangedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DownloadProgressChangedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DownloadProgressChangedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
