using System.Data;

/// <summary>Provides data for the `System.Data.DataTable.ColumnChanging` event.</summary>
public class DataColumnChangeEventArgs : EventArgs {

  /// <summary>Gets the `System.Data.DataColumn` with a changing value.</summary>
  /// <returns>The `System.Data.DataColumn` with a changing value.</returns>
  public DataColumn Column { get; }

  /// <summary>Gets or sets the proposed new value for the column.</summary>
  /// <returns>The proposed value, of type `System.Object`.</returns>
  public object ProposedValue { get; set; }

  /// <summary>Gets the `System.Data.DataRow` of the column with a changing value.</summary>
  /// <returns>The `System.Data.DataRow` of the column with a changing value.</returns>
  public DataRow Row { get; }

  /// <summary>Initializes a new instance of the `System.Data.DataColumnChangeEventArgs` class.</summary>
  /// <param name="row">The `System.Data.DataRow` of the column with the changing value.</param>
  /// <param name="column">The `System.Data.DataColumn` with the changing value.</param>
  /// <param name="value">The new value.</param>
  public DataColumnChangeEventArgs(DataRow row, DataColumn column, object value);
}
