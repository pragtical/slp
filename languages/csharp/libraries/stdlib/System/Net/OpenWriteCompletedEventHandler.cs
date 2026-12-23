using System.Net;

/// <summary>Represents the method that will handle the `System.Net.WebClient.OpenWriteCompleted` event of a `System.Net.WebClient`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Net.OpenWriteCompletedEventArgs` containing event data.</param>
public class OpenWriteCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new OpenWriteCompletedEventHandler(object, method)`.</summary>
  public OpenWriteCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, OpenWriteCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, OpenWriteCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
