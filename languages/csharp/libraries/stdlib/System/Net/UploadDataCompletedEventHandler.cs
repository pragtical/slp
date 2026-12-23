using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.UploadDataCompleted` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.UploadDataCompletedEventArgs` containing event data.</param>
public class UploadDataCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new UploadDataCompletedEventHandler(object, method)`.</summary>
  public UploadDataCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, UploadDataCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, UploadDataCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
