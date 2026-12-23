using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.UploadValuesCompleted` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.UploadValuesCompletedEventArgs` that contains event data.</param>
public class UploadValuesCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new UploadValuesCompletedEventHandler(object, method)`.</summary>
  public UploadValuesCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, UploadValuesCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, UploadValuesCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
