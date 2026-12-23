using System.Data;

/// <summary>Represents the method that handles the `System.Data.DataTable.NewRow` method.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Data.DataTableNewRowEventArgs` that contains the event data.</param>
public class DataTableNewRowEventHandler : MulticastDelegate {

  /// <summary>Call `new DataTableNewRowEventHandler(object, method)`.</summary>
  public DataTableNewRowEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DataTableNewRowEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DataTableNewRowEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
