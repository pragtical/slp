using System.Data.Common;

/// <summary>Contains a description of a mapped relationship between a source table and a `System.Data.DataTable`. This class is used by a `System.Data.Common.DataAdapter` when populating a `System.Data.DataSet`.</summary>
public class DataTableMapping : MarshalByRefObject {

  /// <summary>Gets the `System.Data.Common.DataColumnMappingCollection` for the `System.Data.DataTable`.</summary>
  /// <returns>A data column mapping collection.</returns>
  public DataColumnMappingCollection ColumnMappings { get; }

  /// <summary>Gets or sets the table name from a `System.Data.DataSet`.</summary>
  /// <returns>The table name from a `System.Data.DataSet`.</returns>
  public string DataSetTable { get; set; }

  /// <summary>Gets or sets the case-sensitive source table name from a data source.</summary>
  /// <returns>The case-sensitive source table name from a data source.</returns>
  public string SourceTable { get; set; }

  /// <summary>Initializes a new instance of the `System.Data.Common.DataTableMapping` class.</summary>
  public DataTableMapping();

  /// <summary>Initializes a new instance of the `System.Data.Common.DataTableMapping` class with a source when given a source table name and a `System.Data.DataTable` name.</summary>
  /// <param name="sourceTable">The case-sensitive source table name from a data source.</param>
  /// <param name="dataSetTable">The table name from a `System.Data.DataSet` to map to.</param>
  public DataTableMapping(string sourceTable, string dataSetTable);

  /// <summary>Initializes a new instance of the `System.Data.Common.DataTableMapping` class when given a source table name, a `System.Data.DataTable` name, and an array of `System.Data.Common.DataColumnMapping` objects.</summary>
  /// <param name="sourceTable">The case-sensitive source table name from a data source.</param>
  /// <param name="dataSetTable">The table name from a `System.Data.DataSet` to map to.</param>
  /// <param name="columnMappings">An array of `System.Data.Common.DataColumnMapping` objects.</param>
  public DataTableMapping(string sourceTable, string dataSetTable, DataColumnMapping[] columnMappings);

  /// <summary>Gets a `System.Data.DataColumn` from the specified `System.Data.DataTable` using the specified `System.Data.MissingMappingAction` value and the name of the `System.Data.DataColumn`.</summary>
  /// <param name="sourceColumn">The name of the `System.Data.DataColumn`.</param>
  /// <param name="mappingAction">One of the `System.Data.MissingMappingAction` values.</param>
  /// <exception cref="T:System.InvalidOperationException">The `mappingAction` parameter was set to `Error`, and no mapping was specified.</exception>
  /// <returns>A data column.</returns>
  public DataColumnMapping GetColumnMappingBySchemaAction(string sourceColumn, MissingMappingAction mappingAction);

  /// <summary>Returns a `System.Data.DataColumn` object for a given column name.</summary>
  /// <param name="sourceColumn">The name of the `System.Data.DataColumn`.</param>
  /// <param name="dataType">The data type for `sourceColumn`.</param>
  /// <param name="dataTable">The table name from a `System.Data.DataSet` to map to.</param>
  /// <param name="mappingAction">One of the `System.Data.MissingMappingAction` values.</param>
  /// <param name="schemaAction">One of the `System.Data.MissingSchemaAction` values.</param>
  /// <returns>A `System.Data.DataColumn` object.</returns>
  public DataColumn GetDataColumn(string sourceColumn, Type dataType, DataTable dataTable, MissingMappingAction mappingAction, MissingSchemaAction schemaAction);

  /// <summary>Gets the current `System.Data.DataTable` for the specified `System.Data.DataSet` using the specified `System.Data.MissingSchemaAction` value.</summary>
  /// <param name="dataSet">The `System.Data.DataSet` from which to get the `System.Data.DataTable`.</param>
  /// <param name="schemaAction">One of the `System.Data.MissingSchemaAction` values.</param>
  /// <returns>A data table.</returns>
  public DataTable GetDataTableBySchemaAction(DataSet dataSet, MissingSchemaAction schemaAction);

  /// <summary>Converts the current `System.Data.Common.DataTableMapping.SourceTable` name to a string.</summary>
  /// <returns>The current `System.Data.Common.DataTableMapping.SourceTable` name, as a string.</returns>
  public string ToString();
}
