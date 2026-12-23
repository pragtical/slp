using System.Data;

/// <summary>Gets the state of a `System.Data.DataRow` object.</summary>
public enum DataRowState {

  /// <summary>The row has been created but is not part of any `System.Data.DataRowCollection`. A `System.Data.DataRow` is in this state immediately after it has been created and before it is added to a collection, or if it has been removed from a collection.</summary>
  Detached,

  /// <summary>The row has not changed since `System.Data.DataRow.AcceptChanges` was last called.</summary>
  Unchanged,

  /// <summary>The row has been added to a `System.Data.DataRowCollection`, and `System.Data.DataRow.AcceptChanges` has not been called.</summary>
  Added,

  /// <summary>The row was deleted using the `System.Data.DataRow.Delete` method of the `System.Data.DataRow`.</summary>
  Deleted,

  /// <summary>The row has been modified and `System.Data.DataRow.AcceptChanges` has not been called.</summary>
  Modified,
}
