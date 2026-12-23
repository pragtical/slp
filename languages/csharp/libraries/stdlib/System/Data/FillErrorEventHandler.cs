using System.Data;

/// <summary>Represents the method that will handle the `System.Data.Common.DataAdapter.FillError` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The `System.Data.FillErrorEventArgs` that contains the event data.</param>
public class FillErrorEventHandler : MulticastDelegate {

  /// <summary>Call `new FillErrorEventHandler(object, method)`.</summary>
  public FillErrorEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, FillErrorEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, FillErrorEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
