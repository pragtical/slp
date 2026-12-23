using System.Data;

/// <summary>Represents one table of in-memory data.</summary>
public class DataTable : MarshalByValueComponent {

  /// <summary>Indicates whether string comparisons within the table are case-sensitive.</summary>
  /// <returns>`true` if the comparison is case-sensitive; otherwise `false`. The default is set to the parent `System.Data.DataSet` object's `System.Data.DataSet.CaseSensitive` property, or `false` if the `System.Data.DataTable` was created independently of a `System.Data.DataSet`.</returns>
  public bool CaseSensitive { get; set; }

  /// <summary>Gets the collection of child relations for this `System.Data.DataTable`.</summary>
  /// <returns>A `System.Data.DataRelationCollection` that contains the child relations for the table. An empty collection is returned if no `System.Data.DataRelation` objects exist.</returns>
  public DataRelationCollection ChildRelations { get; }

  /// <summary>Gets the collection of columns that belong to this table.</summary>
  /// <returns>A `System.Data.DataColumnCollection` that contains the collection of `System.Data.DataColumn` objects for the table. An empty collection is returned if no `System.Data.DataColumn` objects exist.</returns>
  public DataColumnCollection Columns { get; }

  /// <summary>Gets the collection of constraints maintained by this table.</summary>
  /// <returns>A `System.Data.ConstraintCollection` that contains the collection of `System.Data.Constraint` objects for the table. An empty collection is returned if no `System.Data.Constraint` objects exist.</returns>
  public ConstraintCollection Constraints { get; }

  /// <summary>Gets the `System.Data.DataSet` to which this table belongs.</summary>
  /// <returns>The `System.Data.DataSet` to which this table belongs.</returns>
  public DataSet DataSet { get; }

  /// <summary>Gets a customized view of the table that may include a filtered view, or a cursor position.</summary>
  /// <returns>The `System.Data.DataView` associated with the `System.Data.DataTable`.</returns>
  public DataView DefaultView { get; }

  /// <summary>Gets or sets the expression that returns a value used to represent this table in the user interface. The `DisplayExpression` property lets you display the name of this table in a user interface.</summary>
  /// <returns>A display string.</returns>
  public string DisplayExpression { get; set; }

  /// <summary>Gets the collection of customized user information.</summary>
  /// <returns>A `System.Data.PropertyCollection` that contains custom user information.</returns>
  public PropertyCollection ExtendedProperties { get; }

  /// <summary>Gets a value indicating whether there are errors in any of the rows in any of the tables of the `System.Data.DataSet` to which the table belongs.</summary>
  /// <returns>`true` if errors exist; otherwise `false`.</returns>
  public bool HasErrors { get; }

  /// <summary>Gets a value that indicates whether the `System.Data.DataTable` is initialized.</summary>
  /// <returns>`true` to indicate the component has completed initialization; otherwise `false`.</returns>
  public bool IsInitialized { get; }

  /// <summary>Gets or sets the locale information used to compare strings within the table.</summary>
  /// <returns>A `System.Globalization.CultureInfo` that contains data about the user's machine locale. The default is the `System.Data.DataSet` object's `System.Globalization.CultureInfo` (returned by the `System.Data.DataSet.Locale` property) to which the `System.Data.DataTable` belongs; if the table doesn't belong to a `System.Data.DataSet`, the default is the current system `System.Globalization.CultureInfo`.</returns>
  public CultureInfo Locale { get; set; }

  /// <summary>Gets or sets the initial starting size for this table.</summary>
  /// <returns>The initial starting size in rows of this table. The default is 50.</returns>
  public int MinimumCapacity { get; set; }

  /// <summary>Gets or sets the namespace for the XML representation of the data stored in the `System.Data.DataTable`.</summary>
  /// <returns>The namespace of the `System.Data.DataTable`.</returns>
  public string Namespace { get; set; }

  /// <summary>Gets the collection of parent relations for this `System.Data.DataTable`.</summary>
  /// <returns>A `System.Data.DataRelationCollection` that contains the parent relations for the table. An empty collection is returned if no `System.Data.DataRelation` objects exist.</returns>
  public DataRelationCollection ParentRelations { get; }

  /// <summary>Gets or sets the namespace for the XML representation of the data stored in the `System.Data.DataTable`.</summary>
  /// <returns>The prefix of the `System.Data.DataTable`.</returns>
  public string Prefix { get; set; }

  /// <summary>Gets or sets the serialization format.</summary>
  /// <exception cref="T:System.ComponentModel.InvalidEnumArgumentException">.NET 7 and later versions only: The value being set is `stem.Data.SerializationFormat.Binary`.</exception>
  /// <returns>One of the enumeration values that specifies the serialization format.</returns>
  public SerializationFormat RemotingFormat { get; set; }

  /// <summary>Gets the collection of rows that belong to this table.</summary>
  /// <returns>A `System.Data.DataRowCollection` that contains `System.Data.DataRow` objects.</returns>
  public DataRowCollection Rows { get; }

  /// <summary>Gets or sets an `System.ComponentModel.ISite` for the `System.Data.DataTable`.</summary>
  /// <returns>An `System.ComponentModel.ISite` for the `System.Data.DataTable`.</returns>
  public ISite Site { get; set; }

  /// <summary>Gets or sets the name of the `System.Data.DataTable`.</summary>
  /// <exception cref="T:System.ArgumentException">`null` or empty string ("") is passed in and this table belongs to a collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The table belongs to a collection that already has a table with the same name. (Comparison is case-sensitive).</exception>
  /// <returns>The name of the `System.Data.DataTable`.</returns>
  public string TableName { get; set; }

  /// <summary>Gets or sets an array of columns that function as primary keys for the data table.</summary>
  /// <exception cref="T:System.Data.DataException">The key is a foreign key.</exception>
  /// <returns>An array of `System.Data.DataColumn` objects.</returns>
  public DataColumn[] PrimaryKey { get; set; }

  /// <summary>Occurs after a value has been changed for the specified `System.Data.DataColumn` in a `System.Data.DataRow`.</summary>
  public event DataColumnChangeEventHandler ColumnChanged;

  /// <summary>Occurs when a value is being changed for the specified `System.Data.DataColumn` in a `System.Data.DataRow`.</summary>
  public event DataColumnChangeEventHandler ColumnChanging;

  /// <summary>Occurs after the `System.Data.DataTable` is initialized.</summary>
  public event EventHandler Initialized;

  /// <summary>Occurs after a `System.Data.DataRow` has been changed successfully.</summary>
  public event DataRowChangeEventHandler RowChanged;

  /// <summary>Occurs when a `System.Data.DataRow` is changing.</summary>
  public event DataRowChangeEventHandler RowChanging;

  /// <summary>Occurs after a row in the table has been deleted.</summary>
  public event DataRowChangeEventHandler RowDeleted;

  /// <summary>Occurs before a row in the table is about to be deleted.</summary>
  public event DataRowChangeEventHandler RowDeleting;

  /// <summary>Occurs after a `System.Data.DataTable` is cleared.</summary>
  public event DataTableClearEventHandler TableCleared;

  /// <summary>Occurs when a `System.Data.DataTable` is cleared.</summary>
  public event DataTableClearEventHandler TableClearing;

  /// <summary>Occurs when a new `System.Data.DataRow` is inserted.</summary>
  public event DataTableNewRowEventHandler TableNewRow;

  /// <summary>Initializes a new instance of the `System.Data.DataTable` class with no arguments.</summary>
  public DataTable();

  /// <summary>Initializes a new instance of the `System.Data.DataTable` class with the specified table name.</summary>
  /// <param name="tableName">The name to give the table. If `tableName` is `null` or an empty string, a default name is given when added to the `System.Data.DataTableCollection`.</param>
  public DataTable(string tableName);

  /// <summary>Initializes a new instance of the `System.Data.DataTable` class using the specified table name and namespace.</summary>
  /// <param name="tableName">The name to give the table. If `tableName` is `null` or an empty string, a default name is given when added to the `System.Data.DataTableCollection`.</param>
  /// <param name="tableNamespace">The namespace for the XML representation of the data stored in the `DataTable`.</param>
  public DataTable(string tableName, string tableNamespace);

  /// <summary>Commits all the changes made to this table since the last time `System.Data.DataTable.AcceptChanges` was called.</summary>
  public void AcceptChanges();

  /// <summary>Begins the initialization of a `System.Data.DataTable` that is used on a form or used by another component. The initialization occurs at run time.</summary>
  public void BeginInit();

  /// <summary>Turns off notifications, index maintenance, and constraints while loading data.</summary>
  public void BeginLoadData();

  /// <summary>Clears the `System.Data.DataTable` of all data.</summary>
  public void Clear();

  /// <summary>Clones the structure of the `System.Data.DataTable`, including all `System.Data.DataTable` schemas and constraints.</summary>
  /// <returns>A new `System.Data.DataTable` with the same schema as the current `System.Data.DataTable`.</returns>
  public DataTable Clone();

  /// <summary>Computes the given expression on the current rows that pass the filter criteria.</summary>
  /// <param name="expression">The expression to compute.</param>
  /// <param name="filter">The filter to limit the rows that evaluate in the expression.</param>
  /// <returns>An `System.Object`, set to the result of the computation. If the expression evaluates to null, the return value will be `System.DBNull.Value`.</returns>
  public object Compute(string expression, string filter);

  /// <summary>Copies both the structure and data for this `System.Data.DataTable`.</summary>
  /// <returns>A new `System.Data.DataTable` with the same structure (table schemas and constraints) and data as this `System.Data.DataTable`. If these classes have been derived, the copy will also be of the same derived classes. `System.Data.DataTable.Copy` creates a new `System.Data.DataTable` with the same structure and data as the original `System.Data.DataTable`. To copy the structure to a new `System.Data.DataTable`, but not the data, use `System.Data.DataTable.Clone`.</returns>
  public DataTable Copy();

  /// <summary>Returns a `System.Data.DataTableReader` corresponding to the data within this `System.Data.DataTable`.</summary>
  /// <returns>A `System.Data.DataTableReader` containing one result set, corresponding to the source `System.Data.DataTable` instance.</returns>
  public DataTableReader CreateDataReader();

  /// <summary>Ends the initialization of a `System.Data.DataTable` that is used on a form or used by another component. The initialization occurs at run time.</summary>
  public void EndInit();

  /// <summary>Turns on notifications, index maintenance, and constraints after loading data.</summary>
  public void EndLoadData();

  /// <summary>Gets a copy of the `System.Data.DataTable` that contains all changes made to it since it was loaded or `System.Data.DataTable.AcceptChanges` was last called.</summary>
  /// <returns>A copy of the changes from this `System.Data.DataTable`, or `null` if no changes are found.</returns>
  public DataTable GetChanges();

  /// <summary>Gets a copy of the `System.Data.DataTable` containing all changes made to it since it was last loaded, or since `System.Data.DataTable.AcceptChanges` was called, filtered by `System.Data.DataRowState`.</summary>
  /// <param name="rowStates">One of the `System.Data.DataRowState` values.</param>
  /// <returns>A filtered copy of the `System.Data.DataTable` that can have actions performed on it, and later be merged back in the `System.Data.DataTable` using `System.Data.DataSet.Merge(System.Data.DataSet)`. If no rows of the desired `System.Data.DataRowState` are found, the method returns `null`.</returns>
  public DataTable GetChanges(DataRowState rowStates);

  /// <summary>This method returns an `System.Xml.Schema.XmlSchemaSet` instance containing the Web Services Description Language (WSDL) that describes the `System.Data.DataTable` for Web Services.</summary>
  /// <param name="schemaSet">An `System.Xml.Schema.XmlSchemaSet` instance.</param>
  /// <returns>The `System.Xml.Schema.XmlSchemaSet` instance.</returns>
  public static XmlSchemaComplexType GetDataTableSchema(XmlSchemaSet schemaSet);

  /// <summary>Gets an array of `System.Data.DataRow` objects that contain errors.</summary>
  /// <returns>An array of `System.Data.DataRow` objects that have errors.</returns>
  public DataRow[] GetErrors();

  /// <summary>Populates a serialization information object with the data needed to serialize the `System.Data.DataTable`.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object that holds the serialized data associated with the `System.Data.DataTable`.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` object that contains the source and destination of the serialized stream associated with the `System.Data.DataTable`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` parameter is a null reference (`Nothing` in Visual Basic).</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Copies a `System.Data.DataRow` into a `System.Data.DataTable`, preserving any property settings, as well as original and current values.</summary>
  /// <param name="row">The `System.Data.DataRow` to be imported.</param>
  public void ImportRow(DataRow row);

  /// <summary>Fills a `System.Data.DataTable` with values from a data source using the supplied `System.Data.IDataReader`. If the `System.Data.DataTable` already contains rows, the incoming data from the data source is merged with the existing rows.</summary>
  /// <param name="reader">An `System.Data.IDataReader` that provides a result set.</param>
  public void Load(IDataReader reader);

  /// <summary>Fills a `System.Data.DataTable` with values from a data source using the supplied `System.Data.IDataReader`. If the `DataTable` already contains rows, the incoming data from the data source is merged with the existing rows according to the value of the `loadOption` parameter.</summary>
  /// <param name="reader">An `System.Data.IDataReader` that provides one or more result sets.</param>
  /// <param name="loadOption">A value from the `System.Data.LoadOption` enumeration that indicates how rows already in the `System.Data.DataTable` are combined with incoming rows that share the same primary key.</param>
  public void Load(IDataReader reader, LoadOption loadOption);

  /// <summary>Fills a `System.Data.DataTable` with values from a data source using the supplied `System.Data.IDataReader` using an error-handling delegate.</summary>
  /// <param name="reader">A `System.Data.IDataReader` that provides a result set.</param>
  /// <param name="loadOption">A value from the `System.Data.LoadOption` enumeration that indicates how rows already in the `System.Data.DataTable` are combined with incoming rows that share the same primary key.</param>
  /// <param name="errorHandler">A `System.Data.FillErrorEventHandler` delegate to call when an error occurs while loading data.</param>
  public void Load(IDataReader reader, LoadOption loadOption, FillErrorEventHandler errorHandler);

  /// <summary>Finds and updates a specific row. If no matching row is found, a new row is created using the given values.</summary>
  /// <param name="values">An array of values used to create the new row.</param>
  /// <param name="fAcceptChanges">`true` to accept changes; otherwise `false`.</param>
  /// <exception cref="T:System.ArgumentException">The array is larger than the number of columns in the table.</exception>
  /// <exception cref="T:System.InvalidCastException">A value doesn't match its respective column type.</exception>
  /// <exception cref="T:System.Data.ConstraintException">Adding the row invalidates a constraint.</exception>
  /// <exception cref="T:System.Data.NoNullAllowedException">Attempting to put a null in a column where `System.Data.DataColumn.AllowDBNull` is false.</exception>
  /// <returns>The new `System.Data.DataRow`.</returns>
  public DataRow LoadDataRow(object[] values, bool fAcceptChanges);

  /// <summary>Finds and updates a specific row. If no matching row is found, a new row is created using the given values.</summary>
  /// <param name="values">An array of values used to create the new row.</param>
  /// <param name="loadOption">Used to determine how the array values are applied to the corresponding values in an existing row.</param>
  /// <returns>The new `System.Data.DataRow`.</returns>
  public DataRow LoadDataRow(object[] values, LoadOption loadOption);

  /// <summary>Merge the specified `System.Data.DataTable` with the current `System.Data.DataTable`.</summary>
  /// <param name="table">The `System.Data.DataTable` to be merged with the current `System.Data.DataTable`.</param>
  public void Merge(DataTable table);

  /// <summary>Merge the specified `System.Data.DataTable` with the current `DataTable`, indicating whether to preserve changes in the current `DataTable`.</summary>
  /// <param name="table">The `DataTable` to be merged with the current `DataTable`.</param>
  /// <param name="preserveChanges">`true`, to preserve changes in the current `DataTable`; otherwise `false`.</param>
  public void Merge(DataTable table, bool preserveChanges);

  /// <summary>Merge the specified `System.Data.DataTable` with the current `DataTable`, indicating whether to preserve changes and how to handle missing schema in the current `DataTable`.</summary>
  /// <param name="table">The `System.Data.DataTable` to be merged with the current `System.Data.DataTable`.</param>
  /// <param name="preserveChanges">`true`, to preserve changes in the current `System.Data.DataTable`; otherwise `false`.</param>
  /// <param name="missingSchemaAction">One of the `System.Data.MissingSchemaAction` values.</param>
  public void Merge(DataTable table, bool preserveChanges, MissingSchemaAction missingSchemaAction);

  /// <summary>Creates a new `System.Data.DataRow` with the same schema as the table.</summary>
  /// <returns>A `System.Data.DataRow` with the same schema as the `System.Data.DataTable`.</returns>
  public DataRow NewRow();

  /// <summary>Reads XML schema and data into the `System.Data.DataTable` using the specified `System.IO.Stream`.</summary>
  /// <param name="stream">An object that derives from `System.IO.Stream`.</param>
  /// <returns>The `System.Data.XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(Stream stream);

  /// <summary>Reads XML schema and data into the `System.Data.DataTable` using the specified `System.IO.TextReader`.</summary>
  /// <param name="reader">The `System.IO.TextReader` that will be used to read the data.</param>
  /// <returns>The `System.Data.XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(TextReader reader);

  /// <summary>Reads XML schema and data into the `System.Data.DataTable` from the specified file.</summary>
  /// <param name="fileName">The name of the file from which to read the data.</param>
  /// <returns>The `System.Data.XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(string fileName);

  /// <summary>Reads XML Schema and Data into the `System.Data.DataTable` using the specified `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` that will be used to read the data.</param>
  /// <returns>The `System.Data.XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(XmlReader reader);

  /// <summary>Reads an XML schema into the `System.Data.DataTable` using the specified stream.</summary>
  /// <param name="stream">The stream used to read the schema.</param>
  public void ReadXmlSchema(Stream stream);

  /// <summary>Reads an XML schema into the `System.Data.DataTable` using the specified `System.IO.TextReader`.</summary>
  /// <param name="reader">The `System.IO.TextReader` used to read the schema information.</param>
  public void ReadXmlSchema(TextReader reader);

  /// <summary>Reads an XML schema into the `System.Data.DataTable` from the specified file.</summary>
  /// <param name="fileName">The name of the file from which to read the schema information.</param>
  public void ReadXmlSchema(string fileName);

  /// <summary>Reads an XML schema into the `System.Data.DataTable` using the specified `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` used to read the schema information.</param>
  public void ReadXmlSchema(XmlReader reader);

  /// <summary>Rolls back all changes that have been made to the table since it was loaded, or the last time `System.Data.DataTable.AcceptChanges` was called.</summary>
  public void RejectChanges();

  /// <summary>Resets the `System.Data.DataTable` to its original state. Reset removes all data, indexes, relations, and columns of the table. If a DataSet includes a DataTable, the table will still be part of the DataSet after the table is reset.</summary>
  public void Reset();

  /// <summary>Gets an array of all `System.Data.DataRow` objects.</summary>
  /// <returns>An array of `System.Data.DataRow` objects.</returns>
  public DataRow[] Select();

  /// <summary>Gets an array of all `System.Data.DataRow` objects that match the filter criteria.</summary>
  /// <param name="filterExpression">The criteria to use to filter the rows.</param>
  /// <returns>An array of `System.Data.DataRow` objects.</returns>
  public DataRow[] Select(string filterExpression);

  /// <summary>Gets an array of all `System.Data.DataRow` objects that match the filter criteria, in the specified sort order.</summary>
  /// <param name="filterExpression">The criteria to use to filter the rows.</param>
  /// <param name="sort">A string specifying the column and sort direction.</param>
  /// <returns>An array of `System.Data.DataRow` objects matching the filter expression.</returns>
  public DataRow[] Select(string filterExpression, string sort);

  /// <summary>Gets an array of all `System.Data.DataRow` objects that match the filter in the order of the sort that match the specified state.</summary>
  /// <param name="filterExpression">The criteria to use to filter the rows.</param>
  /// <param name="sort">A string specifying the column and sort direction.</param>
  /// <param name="recordStates">One of the `System.Data.DataViewRowState` values.</param>
  /// <returns>An array of `System.Data.DataRow` objects.</returns>
  public DataRow[] Select(string filterExpression, string sort, DataViewRowState recordStates);

  /// <summary>Gets the `System.Data.DataTable.TableName` and `System.Data.DataTable.DisplayExpression`, if there is one as a concatenated string.</summary>
  /// <returns>A string consisting of the `System.Data.DataTable.TableName` and the `System.Data.DataTable.DisplayExpression` values.</returns>
  public string ToString();

  /// <summary>Writes the current contents of the `System.Data.DataTable` as XML using the specified `System.IO.Stream`.</summary>
  /// <param name="stream">The stream to which the data will be written.</param>
  public void WriteXml(Stream stream);

  /// <summary>Writes the current contents of the `System.Data.DataTable` as XML using the specified `System.IO.Stream`. To save the data for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="stream">The stream to which the data will be written.</param>
  /// <param name="writeHierarchy">If `true`, write the contents of the current table and all its descendants. If `false` (the default value), write the data for the current table only.</param>
  public void WriteXml(Stream stream, bool writeHierarchy);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataTable` to the specified file using the specified `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`.</summary>
  /// <param name="stream">The stream to which the data will be written.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  public void WriteXml(Stream stream, XmlWriteMode mode);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataTable` to the specified file using the specified `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`. To save the data for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="stream">The stream to which the data will be written.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  /// <param name="writeHierarchy">If `true`, write the contents of the current table and all its descendants. If `false` (the default value), write the data for the current table only.</param>
  public void WriteXml(Stream stream, XmlWriteMode mode, bool writeHierarchy);

  /// <summary>Writes the current contents of the `System.Data.DataTable` as XML using the specified `System.IO.TextWriter`.</summary>
  /// <param name="writer">The `System.IO.TextWriter` with which to write the content.</param>
  public void WriteXml(TextWriter writer);

  /// <summary>Writes the current contents of the `System.Data.DataTable` as XML using the specified `System.IO.TextWriter`. To save the data for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="writer">The `System.IO.TextWriter` with which to write the content.</param>
  /// <param name="writeHierarchy">If `true`, write the contents of the current table and all its descendants. If `false` (the default value), write the data for the current table only.</param>
  public void WriteXml(TextWriter writer, bool writeHierarchy);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataTable` using the specified `System.IO.TextWriter` and `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`.</summary>
  /// <param name="writer">The `System.IO.TextWriter` used to write the document.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  public void WriteXml(TextWriter writer, XmlWriteMode mode);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataTable` using the specified `System.IO.TextWriter` and `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`. To save the data for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="writer">The `System.IO.TextWriter` used to write the document.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  /// <param name="writeHierarchy">If `true`, write the contents of the current table and all its descendants. If `false` (the default value), write the data for the current table only.</param>
  public void WriteXml(TextWriter writer, XmlWriteMode mode, bool writeHierarchy);

  /// <summary>Writes the current contents of the `System.Data.DataTable` as XML using the specified file.</summary>
  /// <param name="fileName">The file to which to write the XML data.</param>
  public void WriteXml(string fileName);

  /// <summary>Writes the current contents of the `System.Data.DataTable` as XML using the specified file. To save the data for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="fileName">The file to which to write the XML data.</param>
  /// <param name="writeHierarchy">If `true`, write the contents of the current table and all its descendants. If `false` (the default value), write the data for the current table only.</param>
  public void WriteXml(string fileName, bool writeHierarchy);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataTable` using the specified file and `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`.</summary>
  /// <param name="fileName">The name of the file to which the data will be written.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  public void WriteXml(string fileName, XmlWriteMode mode);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataTable` using the specified file and `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`. To save the data for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="fileName">The name of the file to which the data will be written.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  /// <param name="writeHierarchy">If `true`, write the contents of the current table and all its descendants. If `false` (the default value), write the data for the current table only.</param>
  public void WriteXml(string fileName, XmlWriteMode mode, bool writeHierarchy);

  /// <summary>Writes the current contents of the `System.Data.DataTable` as XML using the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` with which to write the contents.</param>
  public void WriteXml(XmlWriter writer);

  /// <summary>Writes the current contents of the `System.Data.DataTable` as XML using the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` with which to write the contents.</param>
  /// <param name="writeHierarchy">If `true`, write the contents of the current table and all its descendants. If `false` (the default value), write the data for the current table only.</param>
  public void WriteXml(XmlWriter writer, bool writeHierarchy);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataTable` using the specified `System.Xml.XmlWriter` and `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write the document.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  public void WriteXml(XmlWriter writer, XmlWriteMode mode);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataTable` using the specified `System.Xml.XmlWriter` and `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`. To save the data for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write the document.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  /// <param name="writeHierarchy">If `true`, write the contents of the current table and all its descendants. If `false` (the default value), write the data for the current table only.</param>
  public void WriteXml(XmlWriter writer, XmlWriteMode mode, bool writeHierarchy);

  /// <summary>Writes the current data structure of the `System.Data.DataTable` as an XML schema to the specified stream.</summary>
  /// <param name="stream">The stream to which the XML schema will be written.</param>
  public void WriteXmlSchema(Stream stream);

  /// <summary>Writes the current data structure of the `System.Data.DataTable` as an XML schema to the specified stream. To save the schema for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="stream">The stream to which the XML schema will be written.</param>
  /// <param name="writeHierarchy">If `true`, write the schema of the current table and all its descendants. If `false` (the default value), write the schema for the current table only.</param>
  public void WriteXmlSchema(Stream stream, bool writeHierarchy);

  /// <summary>Writes the current data structure of the `System.Data.DataTable` as an XML schema using the specified `System.IO.TextWriter`.</summary>
  /// <param name="writer">The `System.IO.TextWriter` with which to write.</param>
  public void WriteXmlSchema(TextWriter writer);

  /// <summary>Writes the current data structure of the `System.Data.DataTable` as an XML schema using the specified `System.IO.TextWriter`. To save the schema for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="writer">The `System.IO.TextWriter` with which to write.</param>
  /// <param name="writeHierarchy">If `true`, write the schema of the current table and all its descendants. If `false` (the default value), write the schema for the current table only.</param>
  public void WriteXmlSchema(TextWriter writer, bool writeHierarchy);

  /// <summary>Writes the current data structure of the `System.Data.DataTable` as an XML schema to the specified file.</summary>
  /// <param name="fileName">The name of the file to use.</param>
  public void WriteXmlSchema(string fileName);

  /// <summary>Writes the current data structure of the `System.Data.DataTable` as an XML schema to the specified file. To save the schema for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="fileName">The name of the file to use.</param>
  /// <param name="writeHierarchy">If `true`, write the schema of the current table and all its descendants. If `false` (the default value), write the schema for the current table only.</param>
  public void WriteXmlSchema(string fileName, bool writeHierarchy);

  /// <summary>Writes the current data structure of the `System.Data.DataTable` as an XML schema using the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` to use.</param>
  public void WriteXmlSchema(XmlWriter writer);

  /// <summary>Writes the current data structure of the `System.Data.DataTable` as an XML schema using the specified `System.Xml.XmlWriter`. To save the schema for the table and all its descendants, set the `writeHierarchy` parameter to `true`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write the document.</param>
  /// <param name="writeHierarchy">If `true`, write the schema of the current table and all its descendants. If `false` (the default value), write the schema for the current table only.</param>
  public void WriteXmlSchema(XmlWriter writer, bool writeHierarchy);
}
