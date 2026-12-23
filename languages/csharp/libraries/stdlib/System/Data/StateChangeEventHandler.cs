using System.Data;

/// <summary>Represents the method that will handle the `System.Data.Common.DbConnection.StateChange` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The `System.Data.StateChangeEventArgs` that contains the event data.</param>
public class StateChangeEventHandler : MulticastDelegate {

  /// <summary>Call `new StateChangeEventHandler(object, method)`.</summary>
  public StateChangeEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, StateChangeEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, StateChangeEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
