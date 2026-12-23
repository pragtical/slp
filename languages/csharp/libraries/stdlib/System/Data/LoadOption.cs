using System.Data;

/// <summary>Controls how the values from the data source will be applied to existing rows when using the `erload:System.Data.DataTable.Load` or `erload:System.Data.DataSet.Load` method.</summary>
public enum LoadOption {

  /// <summary>The incoming values for this row will be written to both the current value and the original value versions of the data for each column.</summary>
  OverwriteChanges,

  /// <summary>The incoming values for this row will be written to the original value version of each column. The current version of the data in each column will not be changed. This is the default.</summary>
  PreserveChanges,

  /// <summary>The incoming values for this row will be written to the current version of each column. The original version of each column's data will not be changed.</summary>
  Upsert,
}
