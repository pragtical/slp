using System.Data;

/// <summary>Represents the method that will handle the `System.Data.DataTable.RowChanging`, `System.Data.DataTable.RowChanged`, `System.Data.DataTable.RowDeleting`, and `System.Data.DataTable.RowDeleted` events of a `System.Data.DataTable`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Data.DataRowChangeEventArgs` that contains the event data.</param>
public class DataRowChangeEventHandler : MulticastDelegate {

  /// <summary>Call `new DataRowChangeEventHandler(object, method)`.</summary>
  public DataRowChangeEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DataRowChangeEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DataRowChangeEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
