using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.UploadFileCompleted` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.UploadFileCompletedEventArgs` that contains event data.</param>
public class UploadFileCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new UploadFileCompletedEventHandler(object, method)`.</summary>
  public UploadFileCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, UploadFileCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, UploadFileCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
