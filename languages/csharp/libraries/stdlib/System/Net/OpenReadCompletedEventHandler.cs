using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.OpenReadCompleted` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.OpenReadCompletedEventArgs` containing event data.</param>
public class OpenReadCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new OpenReadCompletedEventHandler(object, method)`.</summary>
  public OpenReadCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, OpenReadCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, OpenReadCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
