using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.DownloadStringCompleted` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.DownloadStringCompletedEventArgs` that contains event data.</param>
public class DownloadStringCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new DownloadStringCompletedEventHandler(object, method)`.</summary>
  public DownloadStringCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DownloadStringCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DownloadStringCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
