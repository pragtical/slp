using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.UploadProgressChanged` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.UploadProgressChangedEventArgs` containing event data.</param>
public class UploadProgressChangedEventHandler : MulticastDelegate {

  /// <summary>Call `new UploadProgressChangedEventHandler(object, method)`.</summary>
  public UploadProgressChangedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, UploadProgressChangedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, UploadProgressChangedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
