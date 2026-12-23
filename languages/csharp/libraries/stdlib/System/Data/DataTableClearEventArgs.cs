using System.Data;

/// <summary>Provides data for the `System.Data.DataTable.Clear` method.</summary>
public class DataTableClearEventArgs : EventArgs {

  /// <summary>Gets the table whose rows are being cleared.</summary>
  /// <returns>The `System.Data.DataTable` whose rows are being cleared.</returns>
  public DataTable Table { get; }

  /// <summary>Gets the table name whose rows are being cleared.</summary>
  /// <returns>A `System.String` indicating the table name.</returns>
  public string TableName { get; }

  /// <summary>Gets the namespace of the table whose rows are being cleared.</summary>
  /// <returns>A `System.String` indicating the namespace name.</returns>
  public string TableNamespace { get; }

  /// <summary>Initializes a new instance of the `System.Data.DataTableClearEventArgs` class.</summary>
  /// <param name="dataTable">The `System.Data.DataTable` whose rows are being cleared.</param>
  public DataTableClearEventArgs(DataTable dataTable);
}
