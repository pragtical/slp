using System.Net.NetworkInformation;

/// <summary>References one or more methods to be called when the availability of the network changes.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An `System.EventArgs` object that contains data about the event.</param>
public class NetworkAvailabilityChangedEventHandler : MulticastDelegate {

  /// <summary>Call `new NetworkAvailabilityChangedEventHandler(object, method)`.</summary>
  public NetworkAvailabilityChangedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, NetworkAvailabilityEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, NetworkAvailabilityEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
