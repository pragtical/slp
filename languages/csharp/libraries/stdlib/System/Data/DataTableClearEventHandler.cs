using System.Data;

/// <summary>Represents the method that handles the `System.Data.DataTable.Clear` method.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Data.DataTableClearEventArgs` that contains the event data.</param>
public class DataTableClearEventHandler : MulticastDelegate {

  /// <summary>Call `new DataTableClearEventHandler(object, method)`.</summary>
  public DataTableClearEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DataTableClearEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DataTableClearEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
