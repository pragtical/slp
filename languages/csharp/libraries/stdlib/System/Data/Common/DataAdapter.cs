using System.Data.Common;

/// <summary>Represents a set of SQL commands and a database connection that are used to fill the `System.Data.DataSet` and update the data source.</summary>
public class DataAdapter : Component {

  /// <summary>Gets or sets a value indicating whether `System.Data.DataRow.AcceptChanges` is called on a `System.Data.DataRow` after it is added to the `System.Data.DataTable` during any of the Fill operations.</summary>
  /// <returns>`true` if `System.Data.DataRow.AcceptChanges` is called on the `System.Data.DataRow`; otherwise `false`. The default is `true`.</returns>
  public bool AcceptChangesDuringFill { get; set; }

  /// <summary>Gets or sets whether `System.Data.DataRow.AcceptChanges` is called during a `System.Data.Common.DataAdapter.Update(System.Data.DataSet)`.</summary>
  /// <returns>`true` if `System.Data.DataRow.AcceptChanges` is called during an `System.Data.Common.DataAdapter.Update(System.Data.DataSet)`; otherwise `false`. The default is `true`.</returns>
  public bool AcceptChangesDuringUpdate { get; set; }

  /// <summary>Gets or sets a value that specifies whether to generate an exception when an error is encountered during a row update.</summary>
  /// <returns>`true` to continue the update without generating an exception; otherwise `false`. The default is `false`.</returns>
  public bool ContinueUpdateOnError { get; set; }

  /// <summary>Gets or sets the `System.Data.LoadOption` that determines how the adapter fills the `System.Data.DataTable` from the `System.Data.Common.DbDataReader`.</summary>
  /// <returns>A `System.Data.LoadOption` value.</returns>
  public LoadOption FillLoadOption { get; set; }

  /// <summary>Determines the action to take when incoming data does not have a matching table or column.</summary>
  /// <exception cref="T:System.ArgumentException">The value set is not one of the `System.Data.MissingMappingAction` values.</exception>
  /// <returns>One of the `System.Data.MissingMappingAction` values. The default is `Passthrough`.</returns>
  public MissingMappingAction MissingMappingAction { get; set; }

  /// <summary>Determines the action to take when existing `System.Data.DataSet` schema does not match incoming data.</summary>
  /// <exception cref="T:System.ArgumentException">The value set is not one of the `System.Data.MissingSchemaAction` values.</exception>
  /// <returns>One of the `System.Data.MissingSchemaAction` values. The default is `Add`.</returns>
  public MissingSchemaAction MissingSchemaAction { get; set; }

  /// <summary>Gets or sets whether the `Fill` method should return provider-specific values or common CLS-compliant values.</summary>
  /// <returns>`true` if the `Fill` method should return provider-specific values; otherwise `false` to return common CLS-compliant values.</returns>
  public bool ReturnProviderSpecificTypes { get; set; }

  /// <summary>Gets a collection that provides the primary mapping between a source table and a `System.Data.DataTable`.</summary>
  /// <returns>A collection that provides the primary mapping between the returned records and the `System.Data.DataSet`. The default value is an empty collection.</returns>
  public DataTableMappingCollection TableMappings { get; }

  /// <summary>Returned when an error occurs during a fill operation.</summary>
  public event FillErrorEventHandler FillError;

  /// <summary>Adds or refreshes rows in the `System.Data.DataSet` to match those in the data source.</summary>
  /// <param name="dataSet">A `System.Data.DataSet` to fill with records and, if necessary, schema.</param>
  /// <returns>The number of rows successfully added to or refreshed in the `System.Data.DataSet`. This does not include rows affected by statements that do not return rows.</returns>
  public int Fill(DataSet dataSet);

  /// <summary>Adds a `System.Data.DataTable` to the specified `System.Data.DataSet` and configures the schema to match that in the data source based on the specified `System.Data.SchemaType`.</summary>
  /// <param name="dataSet">The `System.Data.DataSet` to be filled with the schema from the data source.</param>
  /// <param name="schemaType">One of the `System.Data.SchemaType` values.</param>
  /// <returns>A `System.Data.DataTable` object that contains schema information returned from the data source.</returns>
  public DataTable[] FillSchema(DataSet dataSet, SchemaType schemaType);

  /// <summary>Gets the parameters set by the user when executing an SQL SELECT statement.</summary>
  /// <returns>An array of `System.Data.IDataParameter` objects that contains the parameters set by the user.</returns>
  public IDataParameter[] GetFillParameters();

  /// <summary>Resets `System.Data.Common.DataAdapter.FillLoadOption` to its default state and causes `System.Data.Common.DataAdapter.Fill(System.Data.DataSet)` to honor `System.Data.Common.DataAdapter.AcceptChangesDuringFill`.</summary>
  public void ResetFillLoadOption();

  /// <summary>Determines whether the `System.Data.Common.DataAdapter.AcceptChangesDuringFill` property should be persisted.</summary>
  /// <returns>`true` if the `System.Data.Common.DataAdapter.AcceptChangesDuringFill` property is persisted; otherwise `false`.</returns>
  public bool ShouldSerializeAcceptChangesDuringFill();

  /// <summary>Determines whether the `System.Data.Common.DataAdapter.FillLoadOption` property should be persisted.</summary>
  /// <returns>`true` if the `System.Data.Common.DataAdapter.FillLoadOption` property is persisted; otherwise `false`.</returns>
  public bool ShouldSerializeFillLoadOption();

  /// <summary>Calls the respective INSERT, UPDATE, or DELETE statements for each inserted, updated, or deleted row in the specified `System.Data.DataSet` from a `System.Data.DataTable` named "Table."</summary>
  /// <param name="dataSet">The `System.Data.DataSet` used to update the data source.</param>
  /// <exception cref="T:System.InvalidOperationException">The source table is invalid.</exception>
  /// <exception cref="T:System.Data.DBConcurrencyException">An attempt to execute an INSERT, UPDATE, or DELETE statement resulted in zero records affected.</exception>
  /// <returns>The number of rows successfully updated from the `System.Data.DataSet`.</returns>
  public int Update(DataSet dataSet);
}
