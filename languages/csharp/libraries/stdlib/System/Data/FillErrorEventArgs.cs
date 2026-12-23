using System.Data;

/// <summary>Provides data for the `System.Data.Common.DataAdapter.FillError` event of a `System.Data.Common.DbDataAdapter`.</summary>
public class FillErrorEventArgs : EventArgs {

  /// <summary>Gets or sets a value indicating whether to continue the fill operation despite the error.</summary>
  /// <returns>`true` if the fill operation should continue; otherwise, `false`.</returns>
  public bool Continue { get; set; }

  /// <summary>Gets the `System.Data.DataTable` being updated when the error occurred.</summary>
  /// <returns>The `System.Data.DataTable` being updated.</returns>
  public DataTable DataTable { get; }

  /// <summary>Gets the errors being handled.</summary>
  /// <returns>The errors being handled.</returns>
  public Exception Errors { get; set; }

  /// <summary>Gets the values for the row being updated when the error occurred.</summary>
  /// <returns>The values for the row being updated.</returns>
  public object[] Values { get; }

  /// <summary>Initializes a new instance of the `System.Data.FillErrorEventArgs` class.</summary>
  /// <param name="dataTable">The `System.Data.DataTable` being updated.</param>
  /// <param name="values">The values for the row being updated.</param>
  public FillErrorEventArgs(DataTable dataTable, object[] values);
}
