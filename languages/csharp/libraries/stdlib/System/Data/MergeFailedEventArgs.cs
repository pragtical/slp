using System.Data;

/// <summary>Occurs when a target and source `DataRow` have the same primary key value, and the `System.Data.DataSet.EnforceConstraints` property is set to true.</summary>
public class MergeFailedEventArgs : EventArgs {

  /// <summary>Returns a description of the merge conflict.</summary>
  /// <returns>A description of the merge conflict.</returns>
  public string Conflict { get; }

  /// <summary>Returns the `System.Data.DataTable` object.</summary>
  /// <returns>The `System.Data.DataTable` object.</returns>
  public DataTable Table { get; }

  /// <summary>Initializes a new instance of the `System.Data.MergeFailedEventArgs` class with the `System.Data.DataTable` and a description of the merge conflict.</summary>
  /// <param name="table">The `System.Data.DataTable` object.</param>
  /// <param name="conflict">A description of the merge conflict.</param>
  public MergeFailedEventArgs(DataTable table, string conflict);
}
