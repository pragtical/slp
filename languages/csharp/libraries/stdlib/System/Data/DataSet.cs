using System.Data;

/// <summary>Represents an in-memory cache of data.</summary>
public class DataSet : MarshalByValueComponent {

  /// <summary>Gets or sets a value indicating whether string comparisons within `System.Data.DataTable` objects are case-sensitive.</summary>
  /// <returns>`true` if string comparisons are case-sensitive; otherwise, `false`. The default is `false`.</returns>
  public bool CaseSensitive { get; set; }

  /// <summary>Gets or sets the name of the current `System.Data.DataSet`.</summary>
  /// <returns>The name of the `System.Data.DataSet`.</returns>
  public string DataSetName { get; set; }

  /// <summary>Gets a custom view of the data contained in the `System.Data.DataSet` to allow filtering, searching, and navigating using a custom `System.Data.DataViewManager`.</summary>
  /// <returns>A `System.Data.DataViewManager` object.</returns>
  public DataViewManager DefaultViewManager { get; }

  /// <summary>Gets or sets a value indicating whether constraint rules are followed when attempting any update operation.</summary>
  /// <exception cref="T:System.Data.ConstraintException">One or more constraints cannot be enforced.</exception>
  /// <returns>`true` if rules are enforced; otherwise, `false`. The default is `true`.</returns>
  public bool EnforceConstraints { get; set; }

  /// <summary>Gets the collection of customized user information associated with the `DataSet`.</summary>
  /// <returns>A `System.Data.PropertyCollection` with all custom user information.</returns>
  public PropertyCollection ExtendedProperties { get; }

  /// <summary>Gets a value indicating whether there are errors in any of the `System.Data.DataTable` objects within this `System.Data.DataSet`.</summary>
  /// <returns>`true` if any table contains an error; otherwise, `false`.</returns>
  public bool HasErrors { get; }

  /// <summary>Gets a value that indicates whether the `System.Data.DataSet` is initialized.</summary>
  /// <returns>`true` to indicate the component has completed initialization; otherwise, `false`.</returns>
  public bool IsInitialized { get; }

  /// <summary>Gets or sets the locale information used to compare strings within the table.</summary>
  /// <returns>A `System.Globalization.CultureInfo` that contains data about the user's machine locale. The default is `null`.</returns>
  public CultureInfo Locale { get; set; }

  /// <summary>Gets or sets the namespace of the `System.Data.DataSet`.</summary>
  /// <exception cref="T:System.ArgumentException">The namespace already has data.</exception>
  /// <returns>The namespace of the `System.Data.DataSet`.</returns>
  public string Namespace { get; set; }

  /// <summary>Gets or sets an XML prefix that aliases the namespace of the `System.Data.DataSet`.</summary>
  /// <returns>The XML prefix for the `System.Data.DataSet` namespace.</returns>
  public string Prefix { get; set; }

  /// <summary>Gets the collection of relations that link tables and allow navigation from parent tables to child tables.</summary>
  /// <returns>A `System.Data.DataRelationCollection` that contains a collection of `System.Data.DataRelation` objects. An empty collection is returned if no `System.Data.DataRelation` objects exist.</returns>
  public DataRelationCollection Relations { get; }

  /// <summary>Gets or sets the serialization format for the `System.Data.DataSet` that's used during remoting.</summary>
  /// <exception cref="T:System.ComponentModel.InvalidEnumArgumentException">.NET 7 and later versions only: The value being set is `stem.Data.SerializationFormat.Binary`.</exception>
  /// <returns>One of the enumeration values that specifies the serialization format.</returns>
  public SerializationFormat RemotingFormat { get; set; }

  /// <summary>Gets or sets a `System.Data.SchemaSerializationMode` for a `System.Data.DataSet`.</summary>
  /// <returns>A `System.Data.SchemaSerializationMode` for a `System.Data.DataSet`.</returns>
  public SchemaSerializationMode SchemaSerializationMode { get; set; }

  /// <summary>Gets or sets an `System.ComponentModel.ISite` for the `System.Data.DataSet`.</summary>
  /// <returns>An `System.ComponentModel.ISite` for the `System.Data.DataSet`.</returns>
  public ISite Site { get; set; }

  /// <summary>Gets the collection of tables contained in the `System.Data.DataSet`.</summary>
  /// <returns>The `System.Data.DataTableCollection` contained by this `System.Data.DataSet`. An empty collection is returned if no `System.Data.DataTable` objects exist.</returns>
  public DataTableCollection Tables { get; }

  /// <summary>Occurs after the `System.Data.DataSet` is initialized.</summary>
  public event EventHandler Initialized;

  /// <summary>Occurs when a target and source `System.Data.DataRow` have the same primary key value, and `System.Data.DataSet.EnforceConstraints` is set to true.</summary>
  public event MergeFailedEventHandler MergeFailed;

  /// <summary>Initializes a new instance of the `System.Data.DataSet` class.</summary>
  public DataSet();

  /// <summary>Initializes a new instance of the `System.Data.DataSet` class with the given name.</summary>
  /// <param name="dataSetName">The name of the `System.Data.DataSet`.</param>
  public DataSet(string dataSetName);

  /// <summary>Commits all the changes made to this `System.Data.DataSet` since it was loaded or since the last time `System.Data.DataSet.AcceptChanges` was called.</summary>
  public void AcceptChanges();

  /// <summary>Begins the initialization of a `System.Data.DataSet` that is used on a form or used by another component. The initialization occurs at run time.</summary>
  public void BeginInit();

  /// <summary>Clears the `System.Data.DataSet` of any data by removing all rows in all tables.</summary>
  public void Clear();

  /// <summary>Copies the structure of the `System.Data.DataSet`, including all `System.Data.DataTable` schemas, relations, and constraints. Does not copy any data.</summary>
  /// <returns>A new `System.Data.DataSet` with the same schema as the current `System.Data.DataSet`, but none of the data.</returns>
  public DataSet Clone();

  /// <summary>Copies both the structure and data for this `System.Data.DataSet`.</summary>
  /// <returns>A new `System.Data.DataSet` with the same structure (table schemas, relations, and constraints) and data as this `System.Data.DataSet`.</returns>
  public DataSet Copy();

  /// <summary>Returns a `System.Data.DataTableReader` with one result set per `System.Data.DataTable`, in the same sequence as the tables appear in the `System.Data.DataSet.Tables` collection.</summary>
  /// <returns>A `System.Data.DataTableReader` containing one or more result sets, corresponding to the `System.Data.DataTable` instances contained within the source `System.Data.DataSet`.</returns>
  public DataTableReader CreateDataReader();

  /// <summary>Returns a `System.Data.DataTableReader` with one result set per `System.Data.DataTable`.</summary>
  /// <param name="dataTables">An array of DataTables providing the order of the result sets to be returned in the `System.Data.DataTableReader`.</param>
  /// <returns>A `System.Data.DataTableReader` containing one or more result sets, corresponding to the `System.Data.DataTable` instances contained within the source `System.Data.DataSet`. The returned result sets are in the order specified by the `dataTables` parameter.</returns>
  public DataTableReader CreateDataReader(params DataTable[] dataTables);

  /// <summary>Ends the initialization of a `System.Data.DataSet` that is used on a form or used by another component. The initialization occurs at run time.</summary>
  public void EndInit();

  /// <summary>Gets a copy of the `System.Data.DataSet` that contains all changes made to it since it was loaded or since `System.Data.DataSet.AcceptChanges` was last called.</summary>
  /// <returns>A copy of the changes from this `System.Data.DataSet` that can have actions performed on it and later be merged back in using `System.Data.DataSet.Merge(System.Data.DataSet)`. If no changed rows are found, the method returns `null`.</returns>
  public DataSet GetChanges();

  /// <summary>Gets a copy of the `System.Data.DataSet` containing all changes made to it since it was last loaded, or since `System.Data.DataSet.AcceptChanges` was called, filtered by `System.Data.DataRowState`.</summary>
  /// <param name="rowStates">One of the `System.Data.DataRowState` values.</param>
  /// <returns>A filtered copy of the `System.Data.DataSet` that can have actions performed on it, and subsequently be merged back in using `System.Data.DataSet.Merge(System.Data.DataSet)`. If no rows of the desired `System.Data.DataRowState` are found, the method returns `null`.</returns>
  public DataSet GetChanges(DataRowState rowStates);

  /// <summary>Gets a copy of `System.Xml.Schema.XmlSchemaSet` for the DataSet.</summary>
  /// <param name="schemaSet">The specified schema set.</param>
  /// <returns>A copy of `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlSchemaComplexType GetDataSetSchema(XmlSchemaSet schemaSet);

  /// <summary>Populates a serialization information object with the data needed to serialize the `System.Data.DataSet`.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` that holds the serialized data associated with the `System.Data.DataSet`.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` that contains the source and destination of the serialized stream associated with the `System.Data.DataSet`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` parameter is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Returns the XML representation of the data stored in the `System.Data.DataSet`.</summary>
  /// <returns>A string that is a representation of the data stored in the `System.Data.DataSet`.</returns>
  public string GetXml();

  /// <summary>Returns the XML Schema for the XML representation of the data stored in the `System.Data.DataSet`.</summary>
  /// <returns>String that is the XML Schema for the XML representation of the data stored in the `System.Data.DataSet`.</returns>
  public string GetXmlSchema();

  /// <summary>Gets a value indicating whether the `System.Data.DataSet` has changes, including new, deleted, or modified rows.</summary>
  /// <returns>`true` if the `System.Data.DataSet` has changes; otherwise, `false`.</returns>
  public bool HasChanges();

  /// <summary>Gets a value indicating whether the `System.Data.DataSet` has changes, including new, deleted, or modified rows, filtered by `System.Data.DataRowState`.</summary>
  /// <param name="rowStates">One of the `System.Data.DataRowState` values.</param>
  /// <returns>`true` if the `System.Data.DataSet` has changes; otherwise, `false`.</returns>
  public bool HasChanges(DataRowState rowStates);

  /// <summary>Applies the XML schema from the specified `System.IO.Stream` to the `System.Data.DataSet`.</summary>
  /// <param name="stream">The `Stream` from which to read the schema.</param>
  /// <param name="nsArray">An array of namespace Uniform Resource Identifier (URI) strings to be excluded from schema inference.</param>
  public void InferXmlSchema(Stream stream, string[] nsArray);

  /// <summary>Applies the XML schema from the specified `System.IO.TextReader` to the `System.Data.DataSet`.</summary>
  /// <param name="reader">The `TextReader` from which to read the schema.</param>
  /// <param name="nsArray">An array of namespace Uniform Resource Identifier (URI) strings to be excluded from schema inference.</param>
  public void InferXmlSchema(TextReader reader, string[] nsArray);

  /// <summary>Applies the XML schema from the specified file to the `System.Data.DataSet`.</summary>
  /// <param name="fileName">The name of the file (including the path) from which to read the schema.</param>
  /// <param name="nsArray">An array of namespace Uniform Resource Identifier (URI) strings to be excluded from schema inference.</param>
  /// <exception cref="T:System.Security.SecurityException">`System.Security.Permissions.FileIOPermission` is not set to `System.Security.Permissions.FileIOPermissionAccess.Read`.</exception>
  public void InferXmlSchema(string fileName, string[] nsArray);

  /// <summary>Applies the XML schema from the specified `System.Xml.XmlReader` to the `System.Data.DataSet`.</summary>
  /// <param name="reader">The `XMLReader` from which to read the schema.</param>
  /// <param name="nsArray">An array of namespace Uniform Resource Identifier (URI) strings to be excluded from schema inference.</param>
  public void InferXmlSchema(XmlReader reader, string[] nsArray);

  /// <summary>Fills a `System.Data.DataSet` with values from a data source using the supplied `System.Data.IDataReader`, using an array of `System.Data.DataTable` instances to supply the schema and namespace information.</summary>
  /// <param name="reader">An `System.Data.IDataReader` that provides one or more result sets.</param>
  /// <param name="loadOption">A value from the `System.Data.LoadOption` enumeration that indicates how rows already in the `System.Data.DataTable` instances within the `System.Data.DataSet` will be combined with incoming rows that share the same primary key.</param>
  /// <param name="tables">An array of `System.Data.DataTable` instances, from which the `System.Data.DataSet.Load(System.Data.IDataReader,System.Data.LoadOption,System.Data.DataTable[])` method retrieves name and namespace information. Each of these tables must be a member of the `System.Data.DataTableCollection` contained by this `System.Data.DataSet`.</param>
  public void Load(IDataReader reader, LoadOption loadOption, params DataTable[] tables);

  /// <summary>Fills a `System.Data.DataSet` with values from a data source using the supplied `System.Data.IDataReader`, using an array of `System.Data.DataTable` instances to supply the schema and namespace information.</summary>
  /// <param name="reader">An `System.Data.IDataReader` that provides one or more result sets.</param>
  /// <param name="loadOption">A value from the `System.Data.LoadOption` enumeration that indicates how rows already in the `System.Data.DataTable` instances within the `System.Data.DataSet` will be combined with incoming rows that share the same primary key.</param>
  /// <param name="errorHandler">A `System.Data.FillErrorEventHandler` delegate to call when an error occurs while loading data.</param>
  /// <param name="tables">An array of `System.Data.DataTable` instances, from which the `System.Data.DataSet.Load(System.Data.IDataReader,System.Data.LoadOption,System.Data.FillErrorEventHandler,System.Data.DataTable[])` method retrieves name and namespace information.</param>
  public void Load(IDataReader reader, LoadOption loadOption, FillErrorEventHandler errorHandler, params DataTable[] tables);

  /// <summary>Fills a `System.Data.DataSet` with values from a data source using the supplied `System.Data.IDataReader`, using an array of strings to supply the names for the tables within the `DataSet`.</summary>
  /// <param name="reader">An `System.Data.IDataReader` that provides one or more result sets.</param>
  /// <param name="loadOption">A value from the `System.Data.LoadOption` enumeration that indicates how rows already in the `System.Data.DataTable` instances within the `DataSet` will be combined with incoming rows that share the same primary key.</param>
  /// <param name="tables">An array of strings, from which the `Load` method retrieves table name information.</param>
  public void Load(IDataReader reader, LoadOption loadOption, params string[] tables);

  /// <summary>Merges an array of `System.Data.DataRow` objects into the current `System.Data.DataSet`.</summary>
  /// <param name="rows">The array of `DataRow` objects to be merged into the `DataSet`.</param>
  public void Merge(DataRow[] rows);

  /// <summary>Merges an array of `System.Data.DataRow` objects into the current `System.Data.DataSet`, preserving or discarding changes in the `DataSet` and handling an incompatible schema according to the given arguments.</summary>
  /// <param name="rows">The array of `System.Data.DataRow` objects to be merged into the `DataSet`.</param>
  /// <param name="preserveChanges">`true` to preserve changes in the `DataSet`; otherwise, `false`.</param>
  /// <param name="missingSchemaAction">One of the `System.Data.MissingSchemaAction` values.</param>
  public void Merge(DataRow[] rows, bool preserveChanges, MissingSchemaAction missingSchemaAction);

  /// <summary>Merges a specified `System.Data.DataSet` and its schema into the current `DataSet`.</summary>
  /// <param name="dataSet">The `DataSet` whose data and schema will be merged.</param>
  /// <exception cref="T:System.Data.ConstraintException">One or more constraints cannot be enabled.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `dataSet` is `null`.</exception>
  public void Merge(DataSet dataSet);

  /// <summary>Merges a specified `System.Data.DataSet` and its schema into the current `DataSet`, preserving or discarding any changes in this `DataSet` according to the given argument.</summary>
  /// <param name="dataSet">The `DataSet` whose data and schema will be merged.</param>
  /// <param name="preserveChanges">`true` to preserve changes in the current `DataSet`; otherwise, `false`.</param>
  public void Merge(DataSet dataSet, bool preserveChanges);

  /// <summary>Merges a specified `System.Data.DataSet` and its schema with the current `DataSet`, preserving or discarding changes in the current `DataSet` and handling an incompatible schema according to the given arguments.</summary>
  /// <param name="dataSet">The `DataSet` whose data and schema will be merged.</param>
  /// <param name="preserveChanges">`true` to preserve changes in the current `DataSet`; otherwise, `false`.</param>
  /// <param name="missingSchemaAction">One of the `System.Data.MissingSchemaAction` values.</param>
  /// <exception cref="T:System.ArgumentNullException">The `dataSet` is `null`.</exception>
  public void Merge(DataSet dataSet, bool preserveChanges, MissingSchemaAction missingSchemaAction);

  /// <summary>Merges a specified `System.Data.DataTable` and its schema into the current `System.Data.DataSet`.</summary>
  /// <param name="table">The `System.Data.DataTable` whose data and schema will be merged.</param>
  /// <exception cref="T:System.ArgumentNullException">The `table` is `null`.</exception>
  public void Merge(DataTable table);

  /// <summary>Merges a specified `System.Data.DataTable` and its schema into the current `DataSet`, preserving or discarding changes in the `DataSet` and handling an incompatible schema according to the given arguments.</summary>
  /// <param name="table">The `DataTable` whose data and schema will be merged.</param>
  /// <param name="preserveChanges">One of the `System.Data.MissingSchemaAction` values.</param>
  /// <param name="missingSchemaAction">`true` to preserve changes in the `DataSet`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `table` is `null`.</exception>
  public void Merge(DataTable table, bool preserveChanges, MissingSchemaAction missingSchemaAction);

  /// <summary>Reads XML schema and data into the `System.Data.DataSet` using the specified `System.IO.Stream`.</summary>
  /// <param name="stream">An object that derives from `System.IO.Stream`.</param>
  /// <returns>The `System.Data.XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(Stream stream);

  /// <summary>Reads XML schema and data into the `System.Data.DataSet` using the specified `System.IO.Stream` and `System.Data.XmlReadMode`.</summary>
  /// <param name="stream">The `System.IO.Stream` from which to read.</param>
  /// <param name="mode">One of the `System.Data.XmlReadMode` values.</param>
  /// <returns>The `XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(Stream stream, XmlReadMode mode);

  /// <summary>Reads XML schema and data into the `System.Data.DataSet` using the specified `System.IO.TextReader`.</summary>
  /// <param name="reader">The `TextReader` from which to read the schema and data.</param>
  /// <returns>The `System.Data.XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(TextReader reader);

  /// <summary>Reads XML schema and data into the `System.Data.DataSet` using the specified `System.IO.TextReader` and `System.Data.XmlReadMode`.</summary>
  /// <param name="reader">The `System.IO.TextReader` from which to read.</param>
  /// <param name="mode">One of the `System.Data.XmlReadMode` values.</param>
  /// <returns>The `XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(TextReader reader, XmlReadMode mode);

  /// <summary>Reads XML schema and data into the `System.Data.DataSet` using the specified file.</summary>
  /// <param name="fileName">The filename (including the path) from which to read.</param>
  /// <exception cref="T:System.Security.SecurityException">`System.Security.Permissions.FileIOPermission` is not set to `System.Security.Permissions.FileIOPermissionAccess.Read`.</exception>
  /// <returns>The `XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(string fileName);

  /// <summary>Reads XML schema and data into the `System.Data.DataSet` using the specified file and `System.Data.XmlReadMode`.</summary>
  /// <param name="fileName">The filename (including the path) from which to read.</param>
  /// <param name="mode">One of the `System.Data.XmlReadMode` values.</param>
  /// <exception cref="T:System.Security.SecurityException">`System.Security.Permissions.FileIOPermission` is not set to `System.Security.Permissions.FileIOPermissionAccess.Read`.</exception>
  /// <returns>The `XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(string fileName, XmlReadMode mode);

  /// <summary>Reads XML schema and data into the `System.Data.DataSet` using the specified `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` from which to read.</param>
  /// <returns>The `XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(XmlReader reader);

  /// <summary>Reads XML schema and data into the `System.Data.DataSet` using the specified `System.Xml.XmlReader` and `System.Data.XmlReadMode`.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` from which to read.</param>
  /// <param name="mode">One of the `System.Data.XmlReadMode` values.</param>
  /// <returns>The `XmlReadMode` used to read the data.</returns>
  public XmlReadMode ReadXml(XmlReader reader, XmlReadMode mode);

  /// <summary>Reads the XML schema from the specified `System.IO.Stream` into the `System.Data.DataSet`.</summary>
  /// <param name="stream">The `System.IO.Stream` from which to read.</param>
  public void ReadXmlSchema(Stream stream);

  /// <summary>Reads the XML schema from the specified `System.IO.TextReader` into the `System.Data.DataSet`.</summary>
  /// <param name="reader">The `System.IO.TextReader` from which to read.</param>
  public void ReadXmlSchema(TextReader reader);

  /// <summary>Reads the XML schema from the specified file into the `System.Data.DataSet`.</summary>
  /// <param name="fileName">The file name (including the path) from which to read.</param>
  /// <exception cref="T:System.Security.SecurityException">`System.Security.Permissions.FileIOPermission` is not set to `System.Security.Permissions.FileIOPermissionAccess.Read`.</exception>
  public void ReadXmlSchema(string fileName);

  /// <summary>Reads the XML schema from the specified `System.Xml.XmlReader` into the `System.Data.DataSet`.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` from which to read.</param>
  public void ReadXmlSchema(XmlReader reader);

  /// <summary>Rolls back all the changes made to the `System.Data.DataSet` since it was created, or since the last time `System.Data.DataSet.AcceptChanges` was called.</summary>
  public void RejectChanges();

  /// <summary>Clears all tables and removes all relations, foreign constraints, and tables from the `System.Data.DataSet`. Subclasses should override `System.Data.DataSet.Reset` to restore a `System.Data.DataSet` to its original state.</summary>
  public void Reset();

  /// <summary>Writes the current data for the `System.Data.DataSet` using the specified `System.IO.Stream`.</summary>
  /// <param name="stream">A `System.IO.Stream` object used to write to a file.</param>
  public void WriteXml(Stream stream);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataSet` using the specified `System.IO.Stream` and `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`.</summary>
  /// <param name="stream">A `System.IO.Stream` object used to write to a file.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  public void WriteXml(Stream stream, XmlWriteMode mode);

  /// <summary>Writes the current data for the `System.Data.DataSet` using the specified `System.IO.TextWriter`.</summary>
  /// <param name="writer">The `System.IO.TextWriter` object with which to write.</param>
  public void WriteXml(TextWriter writer);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataSet` using the specified `System.IO.TextWriter` and `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`.</summary>
  /// <param name="writer">A `System.IO.TextWriter` object used to write the document.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  public void WriteXml(TextWriter writer, XmlWriteMode mode);

  /// <summary>Writes the current data for the `System.Data.DataSet` to the specified file.</summary>
  /// <param name="fileName">The file name (including the path) to which to write.</param>
  /// <exception cref="T:System.Security.SecurityException">`System.Security.Permissions.FileIOPermission` is not set to `System.Security.Permissions.FileIOPermissionAccess.Write`.</exception>
  public void WriteXml(string fileName);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataSet` to the specified file using the specified `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`.</summary>
  /// <param name="fileName">The file name (including the path) to which to write.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  /// <exception cref="T:System.Security.SecurityException">`System.Security.Permissions.FileIOPermission` is not set to `System.Security.Permissions.FileIOPermissionAccess.Write`.</exception>
  public void WriteXml(string fileName, XmlWriteMode mode);

  /// <summary>Writes the current data for the `System.Data.DataSet` to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` with which to write.</param>
  public void WriteXml(XmlWriter writer);

  /// <summary>Writes the current data, and optionally the schema, for the `System.Data.DataSet` using the specified `System.Xml.XmlWriter` and `System.Data.XmlWriteMode`. To write the schema, set the value for the `mode` parameter to `WriteSchema`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` with which to write.</param>
  /// <param name="mode">One of the `System.Data.XmlWriteMode` values.</param>
  public void WriteXml(XmlWriter writer, XmlWriteMode mode);

  /// <summary>Writes the `System.Data.DataSet` structure as an XML schema to the specified `System.IO.Stream` object.</summary>
  /// <param name="stream">A `System.IO.Stream` object used to write to a file.</param>
  public void WriteXmlSchema(Stream stream);

  /// <summary>Writes the `System.Data.DataSet` structure as an XML schema to the specified `System.IO.Stream` object.</summary>
  /// <param name="stream">A `System.IO.Stream` object to write to.</param>
  /// <param name="multipleTargetConverter">A delegate used to convert `System.Type` to string.</param>
  public void WriteXmlSchema(Stream stream, Converter<Type,string> multipleTargetConverter);

  /// <summary>Writes the `System.Data.DataSet` structure as an XML schema to the specified `System.IO.TextWriter` object.</summary>
  /// <param name="writer">The `System.IO.TextWriter` object with which to write.</param>
  public void WriteXmlSchema(TextWriter writer);

  /// <summary>Writes the `System.Data.DataSet` structure as an XML schema to the specified `System.IO.TextWriter`.</summary>
  /// <param name="writer">A `System.IO.TextWriter` object to write to.</param>
  /// <param name="multipleTargetConverter">A delegate used to convert `System.Type` to string.</param>
  public void WriteXmlSchema(TextWriter writer, Converter<Type,string> multipleTargetConverter);

  /// <summary>Writes the `System.Data.DataSet` structure as an XML schema to a file.</summary>
  /// <param name="fileName">The file name (including the path) to which to write.</param>
  /// <exception cref="T:System.Security.SecurityException">`System.Security.Permissions.FileIOPermission` is not set to `System.Security.Permissions.FileIOPermissionAccess.Write`.</exception>
  public void WriteXmlSchema(string fileName);

  /// <summary>Writes the `System.Data.DataSet` structure as an XML schema to a file.</summary>
  /// <param name="fileName">The name of the file to write to.</param>
  /// <param name="multipleTargetConverter">A delegate used to convert `System.Type` to string.</param>
  public void WriteXmlSchema(string fileName, Converter<Type,string> multipleTargetConverter);

  /// <summary>Writes the `System.Data.DataSet` structure as an XML schema to an `System.Xml.XmlWriter` object.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` to write to.</param>
  public void WriteXmlSchema(XmlWriter writer);

  /// <summary>Writes the `System.Data.DataSet` structure as an XML schema to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">A `System.Xml.XmlWriter` object to write to.</param>
  /// <param name="multipleTargetConverter">A delegate used to convert `System.Type` to string.</param>
  public void WriteXmlSchema(XmlWriter writer, Converter<Type,string> multipleTargetConverter);
}
