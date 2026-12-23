using System;

/// <summary>Represents the method that will handle an event when the event provides data.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An object that contains the event data.</param>
public class EventHandler<TSender,TEventArgs> : MulticastDelegate {

  /// <summary>Call `new EventHandler(object, method)`.</summary>
  public EventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(TSender sender, TEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(TSender sender, TEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
