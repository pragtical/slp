using System.Data;

/// <summary>Allows an object to implement a DataAdapter, and represents a set of methods and mapping action-related properties that are used to fill and update a `System.Data.DataSet` and update a data source. `System.Data.IDbDataAdapter` instances are for data sources that are (or resemble) relational databases with textual commands (like Transact-SQL), while `System.Data.IDataAdapter` instances could can use any type of data source.</summary>
public interface IDataAdapter {

  /// <summary>Indicates or specifies whether unmapped source tables or columns are passed with their source names in order to be filtered or to raise an error.</summary>
  /// <exception cref="T:System.ArgumentException">The value set is not one of the `System.Data.MissingMappingAction` values.</exception>
  /// <returns>One of the `System.Data.MissingMappingAction` values. The default is `Passthrough`.</returns>
  public MissingMappingAction MissingMappingAction { get; set; }

  /// <summary>Indicates or specifies whether missing source tables, columns, and their relationships are added to the dataset schema, ignored, or cause an error to be raised.</summary>
  /// <exception cref="T:System.ArgumentException">The value set is not one of the `System.Data.MissingSchemaAction` values.</exception>
  /// <returns>One of the `System.Data.MissingSchemaAction` values. The default is `Add`.</returns>
  public MissingSchemaAction MissingSchemaAction { get; set; }

  /// <summary>Gets a collection that indicates how a source table is mapped to a dataset table.</summary>
  /// <returns>A collection that provides the primary mapping between the returned records and the `System.Data.DataSet`. The default value is an empty collection.</returns>
  public ITableMappingCollection TableMappings { get; }

  /// <summary>Adds or updates rows in the `System.Data.DataSet` to match those in the data source using the `System.Data.DataSet` name, and creates a `System.Data.DataTable` named "Table".</summary>
  /// <param name="dataSet">A `System.Data.DataSet` to fill with records and, if necessary, schema.</param>
  /// <returns>The number of rows successfully added to or refreshed in the `System.Data.DataSet`. This does not include rows affected by statements that do not return rows.</returns>
  public int Fill(DataSet dataSet);

  /// <summary>Adds a `System.Data.DataTable` named "Table" to the specified `System.Data.DataSet` and configures the schema to match that in the data source based on the specified `System.Data.SchemaType`.</summary>
  /// <param name="dataSet">The `System.Data.DataSet` to be filled with the schema from the data source.</param>
  /// <param name="schemaType">One of the `System.Data.SchemaType` values.</param>
  /// <returns>An array of `System.Data.DataTable` objects that contain schema information returned from the data source.</returns>
  public DataTable[] FillSchema(DataSet dataSet, SchemaType schemaType);

  /// <summary>Gets the parameters set by the user when executing an SQL SELECT statement.</summary>
  /// <returns>An array of `System.Data.IDataParameter` objects that contains the parameters set by the user.</returns>
  public IDataParameter[] GetFillParameters();

  /// <summary>Calls the respective INSERT, UPDATE, or DELETE statements for each inserted, updated, or deleted row in the specified `System.Data.DataSet` from a `System.Data.DataTable` named "Table".</summary>
  /// <param name="dataSet">The `System.Data.DataSet` used to update the data source.</param>
  /// <exception cref="T:System.Data.DBConcurrencyException">An attempt to execute an INSERT, UPDATE, or DELETE statement resulted in zero records affected.</exception>
  /// <returns>The number of rows successfully updated from the `System.Data.DataSet`.</returns>
  public int Update(DataSet dataSet);
}
