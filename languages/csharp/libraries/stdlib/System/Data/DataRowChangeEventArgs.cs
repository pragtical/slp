using System.Data;

/// <summary>Provides data for the `System.Data.DataTable.RowChanged`, `System.Data.DataTable.RowChanging`, `System.Data.DataTable.OnRowDeleting(System.Data.DataRowChangeEventArgs)`, and `System.Data.DataTable.OnRowDeleted(System.Data.DataRowChangeEventArgs)` events.</summary>
public class DataRowChangeEventArgs : EventArgs {

  /// <summary>Gets the action that has occurred on a `System.Data.DataRow`.</summary>
  /// <returns>One of the `System.Data.DataRowAction` values.</returns>
  public DataRowAction Action { get; }

  /// <summary>Gets the row upon which an action has occurred.</summary>
  /// <returns>The `System.Data.DataRow` upon which an action has occurred.</returns>
  public DataRow Row { get; }

  /// <summary>Initializes a new instance of the `System.Data.DataRowChangeEventArgs` class.</summary>
  /// <param name="row">The `System.Data.DataRow` upon which an action is occurring.</param>
  /// <param name="action">One of the `System.Data.DataRowAction` values.</param>
  public DataRowChangeEventArgs(DataRow row, DataRowAction action);
}
