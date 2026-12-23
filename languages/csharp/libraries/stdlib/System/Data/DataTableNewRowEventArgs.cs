using System.Data;

/// <summary>Provides data for the `System.Data.DataTable.NewRow` method.</summary>
public class DataTableNewRowEventArgs : EventArgs {

  /// <summary>Gets the row that is being added.</summary>
  /// <returns>The `System.Data.DataRow` that is being added.</returns>
  public DataRow Row { get; }

  /// <summary>Initializes a new instance of `System.Data.DataTableNewRowEventArgs`.</summary>
  /// <param name="dataRow">The `System.Data.DataRow` being added.</param>
  public DataTableNewRowEventArgs(DataRow dataRow);
}
