using System.Data;

/// <summary>Represents the method that will handle the `System.Data.DataTable.ColumnChanging` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Data.DataColumnChangeEventArgs` that contains the event data.</param>
public class DataColumnChangeEventHandler : MulticastDelegate {

  /// <summary>Call `new DataColumnChangeEventHandler(object, method)`.</summary>
  public DataColumnChangeEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DataColumnChangeEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DataColumnChangeEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
