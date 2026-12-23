using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.WriteStreamClosed` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The event data.</param>
public class WriteStreamClosedEventHandler : MulticastDelegate {

  /// <summary>Call `new WriteStreamClosedEventHandler(object, method)`.</summary>
  public WriteStreamClosedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, WriteStreamClosedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, WriteStreamClosedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
