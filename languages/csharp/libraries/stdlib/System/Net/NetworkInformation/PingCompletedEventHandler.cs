using System.Net.NetworkInformation;

/// <summary>Represents the method that will handle the `System.Net.NetworkInformation.Ping.PingCompleted` event of a `System.Net.NetworkInformation.Ping` object.</summary>
/// <param name="sender">The source of the `System.Net.NetworkInformation.Ping.PingCompleted` event.</param>
/// <param name="e">A `System.Net.NetworkInformation.PingCompletedEventArgs` object that contains the event data.</param>
public class PingCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new PingCompletedEventHandler(object, method)`.</summary>
  public PingCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, PingCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, PingCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
