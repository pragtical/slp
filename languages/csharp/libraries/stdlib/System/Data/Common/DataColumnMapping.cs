using System.Data.Common;

/// <summary>Contains a generic column mapping for an object that inherits from `System.Data.Common.DataAdapter`. This class cannot be inherited.</summary>
public class DataColumnMapping : MarshalByRefObject {

  /// <summary>Gets or sets the name of the column within the `System.Data.DataSet` to map to.</summary>
  /// <returns>The name of the column within the `System.Data.DataSet` to map to. The name is not case sensitive.</returns>
  public string DataSetColumn { get; set; }

  /// <summary>Gets or sets the name of the column within the data source to map from. The name is case-sensitive.</summary>
  /// <returns>The case-sensitive name of the column in the data source.</returns>
  public string SourceColumn { get; set; }

  /// <summary>Initializes a new instance of the `System.Data.Common.DataColumnMapping` class.</summary>
  public DataColumnMapping();

  /// <summary>Initializes a new instance of the `System.Data.Common.DataColumnMapping` class with the specified source column name and `System.Data.DataSet` column name to map to.</summary>
  /// <param name="sourceColumn">The case-sensitive column name from a data source.</param>
  /// <param name="dataSetColumn">The column name, which is not case sensitive, from a `System.Data.DataSet` to map to.</param>
  public DataColumnMapping(string sourceColumn, string dataSetColumn);

  /// <summary>Gets a `System.Data.DataColumn` from the given `System.Data.DataTable` using the `System.Data.MissingSchemaAction` and the `System.Data.Common.DataColumnMapping.DataSetColumn` property.</summary>
  /// <param name="dataTable">The `System.Data.DataTable` to get the column from.</param>
  /// <param name="dataType">The `System.Type` of the data column.</param>
  /// <param name="schemaAction">One of the `System.Data.MissingSchemaAction` values.</param>
  /// <returns>A data column.</returns>
  public DataColumn GetDataColumnBySchemaAction(DataTable dataTable, Type dataType, MissingSchemaAction schemaAction);

  /// <summary>A static version of `System.Data.Common.DataColumnMapping.GetDataColumnBySchemaAction(System.Data.DataTable,System.Type,System.Data.MissingSchemaAction)` that can be called without instantiating a `System.Data.Common.DataColumnMapping` object.</summary>
  /// <param name="sourceColumn">The case-sensitive column name from a data source.</param>
  /// <param name="dataSetColumn">The column name, which is not case sensitive, from a `System.Data.DataSet` to map to.</param>
  /// <param name="dataTable">An instance of `System.Data.DataTable`.</param>
  /// <param name="dataType">The data type for the column being mapped.</param>
  /// <param name="schemaAction">Determines the action to take when existing `System.Data.DataSet` schema does not match incoming data.</param>
  /// <returns>A `System.Data.DataColumn` object.</returns>
  public static DataColumn GetDataColumnBySchemaAction(string sourceColumn, string dataSetColumn, DataTable dataTable, Type dataType, MissingSchemaAction schemaAction);

  /// <summary>Converts the current `System.Data.Common.DataColumnMapping.SourceColumn` name to a string.</summary>
  /// <returns>The current `System.Data.Common.DataColumnMapping.SourceColumn` name as a string.</returns>
  public string ToString();
}
