using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.UploadStringCompleted` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.UploadStringCompletedEventArgs` containing event data.</param>
public class UploadStringCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new UploadStringCompletedEventHandler(object, method)`.</summary>
  public UploadStringCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, UploadStringCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, UploadStringCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
