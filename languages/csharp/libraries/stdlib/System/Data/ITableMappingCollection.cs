using System.Data;

/// <summary>Contains a collection of TableMapping objects, and is implemented by the `System.Data.Common.DataTableMappingCollection`, which is used in common by .NET data providers.</summary>
public interface ITableMappingCollection {

  /// <summary>Gets or sets the instance of `System.Data.ITableMapping` with the specified `System.Data.ITableMapping.SourceTable` name.</summary>
  /// <param name="index">The `SourceTable` name of the `System.Data.ITableMapping`.</param>
  /// <returns>The instance of `System.Data.ITableMapping` with the specified `SourceTable` name.</returns>
  public object Item { get; set; }

  /// <summary>Adds a table mapping to the collection.</summary>
  /// <param name="sourceTableName">The case-sensitive name of the source table.</param>
  /// <param name="dataSetTableName">The name of the `System.Data.DataSet` table.</param>
  /// <returns>A reference to the newly-mapped `System.Data.ITableMapping` object.</returns>
  public ITableMapping Add(string sourceTableName, string dataSetTableName);

  /// <summary>Gets a value indicating whether the collection contains a table mapping with the specified source table name.</summary>
  /// <param name="sourceTableName">The case-sensitive name of the source table.</param>
  /// <returns>`true` if a table mapping with the specified source table name exists, otherwise `false`.</returns>
  public bool Contains(string sourceTableName);

  /// <summary>Gets the TableMapping object with the specified `System.Data.DataSet` table name.</summary>
  /// <param name="dataSetTableName">The name of the `DataSet` table within the collection.</param>
  /// <returns>The TableMapping object with the specified `DataSet` table name.</returns>
  public ITableMapping GetByDataSetTable(string dataSetTableName);

  /// <summary>Gets the location of the `System.Data.ITableMapping` object within the collection.</summary>
  /// <param name="sourceTableName">The case-sensitive name of the source table.</param>
  /// <returns>The zero-based location of the `System.Data.ITableMapping` object within the collection.</returns>
  public int IndexOf(string sourceTableName);

  /// <summary>Removes the `System.Data.ITableMapping` object with the specified `System.Data.ITableMapping.SourceTable` name from the collection.</summary>
  /// <param name="sourceTableName">The case-sensitive name of the `SourceTable`.</param>
  public void RemoveAt(string sourceTableName);
}
