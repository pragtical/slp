using System.Data.Common;

/// <summary>Aids implementation of the `System.Data.IDbDataAdapter` interface. Inheritors of `System.Data.Common.DbDataAdapter` implement a set of functions to provide strong typing, but inherit most of the functionality needed to fully implement a DataAdapter.</summary>
public class DbDataAdapter : DataAdapter {

  /// <summary>The default name used by the `System.Data.Common.DataAdapter` object for table mappings.</summary>
  public const string DefaultSourceTableName;

  /// <summary>Gets or sets a command for deleting records from the data set.</summary>
  /// <returns>An `System.Data.IDbCommand` used during `System.Data.IDataAdapter.Update(System.Data.DataSet)` to delete records in the data source for deleted rows in the data set.</returns>
  public DbCommand DeleteCommand { get; set; }

  /// <summary>Gets or sets a command used to insert new records into the data source.</summary>
  /// <returns>A `System.Data.IDbCommand` used during `System.Data.IDataAdapter.Update(System.Data.DataSet)` to insert records in the data source for new rows in the data set.</returns>
  public DbCommand InsertCommand { get; set; }

  /// <summary>Gets or sets a command used to select records in the data source.</summary>
  /// <returns>A `System.Data.IDbCommand` that is used during `System.Data.IDataAdapter.Update(System.Data.DataSet)` to select records from data source for placement in the data set.</returns>
  public DbCommand SelectCommand { get; set; }

  /// <summary>Gets or sets a value that enables or disables batch processing support, and specifies the number of commands that can be executed in a batch.</summary>
  /// <returns>The number of rows to process per batch. ``` Value is`` Effect```` 0`` There is no limit on the batch size.```` 1`` Disables batch updating.```` &gt; 1`` Changes are sent using batches of `System.Data.Common.DbDataAdapter.UpdateBatchSize` operations at a time.``` When setting this to a value other than 1, all the commands associated with the `System.Data.Common.DbDataAdapter` must have their `System.Data.IDbCommand.UpdatedRowSource` property set to None or OutputParameters. An exception will be thrown otherwise.</returns>
  public int UpdateBatchSize { get; set; }

  /// <summary>Gets or sets a command used to update records in the data source.</summary>
  /// <returns>A `System.Data.IDbCommand` used during `System.Data.IDataAdapter.Update(System.Data.DataSet)` to update records in the data source for modified rows in the data set.</returns>
  public DbCommand UpdateCommand { get; set; }

  /// <summary>Adds or refreshes rows in the `System.Data.DataSet`.</summary>
  /// <param name="dataSet">A `System.Data.DataSet` to fill with records and, if necessary, schema.</param>
  /// <returns>The number of rows successfully added to or refreshed in the `System.Data.DataSet`. This does not include rows affected by statements that do not return rows.</returns>
  public int Fill(DataSet dataSet);

  /// <summary>Adds or refreshes rows in a specified range in the `System.Data.DataSet` to match those in the data source using the `System.Data.DataSet` and `System.Data.DataTable` names.</summary>
  /// <param name="dataSet">A `System.Data.DataSet` to fill with records and, if necessary, schema.</param>
  /// <param name="startRecord">The zero-based record number to start with.</param>
  /// <param name="maxRecords">The maximum number of records to retrieve. Specify 0 to retrieve all records after the start record.</param>
  /// <param name="srcTable">The name of the source table to use for table mapping.</param>
  /// <exception cref="T:System.SystemException">The `System.Data.DataSet` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source table is invalid. -or- The connection is invalid.</exception>
  /// <exception cref="T:System.InvalidCastException">The connection could not be found.</exception>
  /// <exception cref="T:System.ArgumentException">The `startRecord` parameter is less than 0. -or- The `maxRecords` parameter is less than 0.</exception>
  /// <returns>The number of rows successfully added to or refreshed in the `System.Data.DataSet`. This does not include rows affected by statements that do not return rows.</returns>
  public int Fill(DataSet dataSet, int startRecord, int maxRecords, string srcTable);

  /// <summary>Adds or refreshes rows in the `System.Data.DataSet` to match those in the data source using the `System.Data.DataSet` and `System.Data.DataTable` names.</summary>
  /// <param name="dataSet">A `System.Data.DataSet` to fill with records and, if necessary, schema.</param>
  /// <param name="srcTable">The name of the source table to use for table mapping.</param>
  /// <exception cref="T:System.SystemException">The source table is invalid.</exception>
  /// <returns>The number of rows successfully added to or refreshed in the `System.Data.DataSet`. This does not include rows affected by statements that do not return rows.</returns>
  public int Fill(DataSet dataSet, string srcTable);

  /// <summary>Adds or refreshes rows in a specified range in the `System.Data.DataSet` to match those in the data source using the `System.Data.DataTable` name.</summary>
  /// <param name="dataTable">The name of the `System.Data.DataTable` to use for table mapping.</param>
  /// <exception cref="T:System.InvalidOperationException">The source table is invalid.</exception>
  /// <returns>The number of rows successfully added to or refreshed in the `System.Data.DataSet`. This does not include rows affected by statements that do not return rows.</returns>
  public int Fill(DataTable dataTable);

  /// <summary>Adds or refreshes rows in one or more `System.Data.DataTable` objects to match those in the data source starting at the specified record and retrieving up to the specified maximum number of records.</summary>
  /// <param name="startRecord">The zero-based record number to start with.</param>
  /// <param name="maxRecords">The maximum number of records to retrieve. Specify 0 to retrieve all records after the start record.</param>
  /// <param name="dataTables">The `System.Data.DataTable` objects to fill from the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">`dataTables` is `null` or an empty array.</exception>
  /// <exception cref="T:System.ArgumentException">`startRecord` is less than 0. -or- `maxRecords` is less than 0.</exception>
  /// <returns>The number of rows successfully added to or refreshed in the `System.Data.DataTable` objects. This value does not include rows affected by statements that do not return rows.</returns>
  public int Fill(int startRecord, int maxRecords, params DataTable[] dataTables);

  /// <summary>Adds a `System.Data.DataTable` named "Table" to the specified `System.Data.DataSet` and configures the schema to match that in the data source based on the specified `System.Data.SchemaType`.</summary>
  /// <param name="dataSet">A `System.Data.DataSet` to insert the schema in.</param>
  /// <param name="schemaType">One of the `System.Data.SchemaType` values that specify how to insert the schema.</param>
  /// <returns>A reference to a collection of `System.Data.DataTable` objects that were added to the `System.Data.DataSet`.</returns>
  public DataTable[] FillSchema(DataSet dataSet, SchemaType schemaType);

  /// <summary>Adds a `System.Data.DataTable` to the specified `System.Data.DataSet` and configures the schema to match that in the data source based upon the specified `System.Data.SchemaType` and `System.Data.DataTable`.</summary>
  /// <param name="dataSet">A `System.Data.DataSet` to insert the schema in.</param>
  /// <param name="schemaType">One of the `System.Data.SchemaType` values that specify how to insert the schema.</param>
  /// <param name="srcTable">The name of the source table to use for table mapping.</param>
  /// <exception cref="T:System.ArgumentException">A source table from which to get the schema could not be found.</exception>
  /// <returns>A reference to a collection of `System.Data.DataTable` objects that were added to the `System.Data.DataSet`.</returns>
  public DataTable[] FillSchema(DataSet dataSet, SchemaType schemaType, string srcTable);

  /// <summary>Configures the schema of the specified `System.Data.DataTable` based on the specified `System.Data.SchemaType`.</summary>
  /// <param name="dataTable">The `System.Data.DataTable` to be filled with the schema from the data source.</param>
  /// <param name="schemaType">One of the `System.Data.SchemaType` values.</param>
  /// <returns>A `System.Data.DataTable` that contains schema information returned from the data source.</returns>
  public DataTable FillSchema(DataTable dataTable, SchemaType schemaType);

  /// <summary>Gets the parameters set by the user when executing an SQL SELECT statement.</summary>
  /// <returns>An array of `System.Data.IDataParameter` objects that contains the parameters set by the user.</returns>
  public IDataParameter[] GetFillParameters();

  /// <summary>Updates the values in the database by executing the respective INSERT, UPDATE, or DELETE statements for each inserted, updated, or deleted row in the specified array in the `System.Data.DataSet`.</summary>
  /// <param name="dataRows">An array of `System.Data.DataRow` objects used to update the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Data.DataSet` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source table is invalid.</exception>
  /// <exception cref="T:System.SystemException">No `System.Data.DataRow` exists to update. -or- No `System.Data.DataTable` exists to update. -or- No `System.Data.DataSet` exists to use as a source.</exception>
  /// <exception cref="T:System.Data.DBConcurrencyException">An attempt to execute an INSERT, UPDATE, or DELETE statement resulted in zero records affected.</exception>
  /// <returns>The number of rows successfully updated from the `System.Data.DataSet`.</returns>
  public int Update(DataRow[] dataRows);

  /// <summary>Updates the values in the database by executing the respective INSERT, UPDATE, or DELETE statements for each inserted, updated, or deleted row in the specified `System.Data.DataSet`.</summary>
  /// <param name="dataSet">The `System.Data.DataSet` used to update the data source.</param>
  /// <exception cref="T:System.InvalidOperationException">The source table is invalid.</exception>
  /// <exception cref="T:System.Data.DBConcurrencyException">An attempt to execute an INSERT, UPDATE, or DELETE statement resulted in zero records affected.</exception>
  /// <returns>The number of rows successfully updated from the `System.Data.DataSet`.</returns>
  public int Update(DataSet dataSet);

  /// <summary>Updates the values in the database by executing the respective INSERT, UPDATE, or DELETE statements for each inserted, updated, or deleted row in the `System.Data.DataSet` with the specified `System.Data.DataTable` name.</summary>
  /// <param name="dataSet">The `System.Data.DataSet` to use to update the data source.</param>
  /// <param name="srcTable">The name of the source table to use for table mapping.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Data.DataSet` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source table is invalid.</exception>
  /// <exception cref="T:System.Data.DBConcurrencyException">An attempt to execute an INSERT, UPDATE, or DELETE statement resulted in zero records affected.</exception>
  /// <returns>The number of rows successfully updated from the `System.Data.DataSet`.</returns>
  public int Update(DataSet dataSet, string srcTable);

  /// <summary>Updates the values in the database by executing the respective INSERT, UPDATE, or DELETE statements for each inserted, updated, or deleted row in the specified `System.Data.DataTable`.</summary>
  /// <param name="dataTable">The `System.Data.DataTable` used to update the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Data.DataSet` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source table is invalid.</exception>
  /// <exception cref="T:System.SystemException">No `System.Data.DataRow` exists to update. -or- No `System.Data.DataTable` exists to update. -or- No `System.Data.DataSet` exists to use as a source.</exception>
  /// <exception cref="T:System.Data.DBConcurrencyException">An attempt to execute an INSERT, UPDATE, or DELETE statement resulted in zero records affected.</exception>
  /// <returns>The number of rows successfully updated from the `System.Data.DataTable`.</returns>
  public int Update(DataTable dataTable);
}
