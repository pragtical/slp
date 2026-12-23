using System.Data;

/// <summary>Contains a collection of DataColumnMapping objects, and is implemented by the `System.Data.Common.DataColumnMappingCollection`, which is used in common by .NET data providers.</summary>
public interface IColumnMappingCollection {

  /// <summary>Gets or sets the `System.Data.IColumnMapping` object with the specified `SourceColumn` name.</summary>
  /// <param name="index">The `SourceColumn` name of the `IColumnMapping` object to find.</param>
  /// <returns>The `IColumnMapping` object with the specified `SourceColumn` name.</returns>
  public object Item { get; set; }

  /// <summary>Adds a ColumnMapping object to the ColumnMapping collection using the source column and `System.Data.DataSet` column names.</summary>
  /// <param name="sourceColumnName">The case-sensitive name of the source column.</param>
  /// <param name="dataSetColumnName">The name of the `System.Data.DataSet` column.</param>
  /// <returns>The ColumnMapping object that was added to the collection.</returns>
  public IColumnMapping Add(string sourceColumnName, string dataSetColumnName);

  /// <summary>Gets a value indicating whether the `System.Data.Common.DataColumnMappingCollection` contains a `System.Data.Common.DataColumnMapping` object with the specified source column name.</summary>
  /// <param name="sourceColumnName">The case-sensitive name of the source column.</param>
  /// <returns>`true` if a `System.Data.Common.DataColumnMapping` object with the specified source column name exists, otherwise `false`.</returns>
  public bool Contains(string sourceColumnName);

  /// <summary>Gets the ColumnMapping object with the specified `System.Data.DataSet` column name.</summary>
  /// <param name="dataSetColumnName">The name of the `System.Data.DataSet` column within the collection.</param>
  /// <returns>The ColumnMapping object with the specified `DataSet` column name.</returns>
  public IColumnMapping GetByDataSetColumn(string dataSetColumnName);

  /// <summary>Gets the location of the `System.Data.Common.DataColumnMapping` object with the specified source column name. The name is case-sensitive.</summary>
  /// <param name="sourceColumnName">The case-sensitive name of the source column.</param>
  /// <returns>The zero-based location of the `DataColumnMapping` object with the specified source column name.</returns>
  public int IndexOf(string sourceColumnName);

  /// <summary>Removes the `System.Data.IColumnMapping` object with the specified `System.Data.IColumnMapping.SourceColumn` name from the collection.</summary>
  /// <param name="sourceColumnName">The case-sensitive `SourceColumn` name.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">A `System.Data.Common.DataColumnMapping` object does not exist with the specified `SourceColumn` name.</exception>
  public void RemoveAt(string sourceColumnName);
}
