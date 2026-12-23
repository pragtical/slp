using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.DownloadDataCompleted` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.DownloadDataCompletedEventArgs` containing event data.</param>
public class DownloadDataCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new DownloadDataCompletedEventHandler(object, method)`.</summary>
  public DownloadDataCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DownloadDataCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DownloadDataCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
