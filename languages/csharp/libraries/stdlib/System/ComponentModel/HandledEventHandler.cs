using System.ComponentModel;

/// <summary>Represents a method that can handle events which may or may not require further processing after the event handler has returned.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.HandledEventArgs` that contains the event data.</param>
public class HandledEventHandler : MulticastDelegate {

  /// <summary>Call `new HandledEventHandler(object, method)`.</summary>
  public HandledEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, HandledEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, HandledEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
