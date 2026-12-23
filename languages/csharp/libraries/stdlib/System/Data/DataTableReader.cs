using System.Data;

/// <summary>The `System.Data.DataTableReader` obtains the contents of one or more `System.Data.DataTable` objects in the form of one or more read-only, forward-only result sets.</summary>
public class DataTableReader : DbDataReader {

  /// <summary>The depth of nesting for the current row of the `System.Data.DataTableReader`.</summary>
  /// <returns>The depth of nesting for the current row; always zero.</returns>
  public int Depth { get; }

  /// <summary>Returns the number of columns in the current row.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to retrieve the field count in a closed `System.Data.DataTableReader`.</exception>
  /// <returns>When not positioned in a valid result set, 0; otherwise the number of columns in the current row.</returns>
  public int FieldCount { get; }

  /// <summary>Gets a value that indicates whether the `System.Data.DataTableReader` contains one or more rows.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to retrieve information about a closed `System.Data.DataTableReader`.</exception>
  /// <returns>`true` if the `System.Data.DataTableReader` contains one or more rows; otherwise `false`.</returns>
  public bool HasRows { get; }

  /// <summary>Gets a value that indicates whether the `System.Data.DataTableReader` is closed.</summary>
  /// <returns>`true` if the `System.Data.DataTableReader` is closed; otherwise, `false`.</returns>
  public bool IsClosed { get; }

  /// <summary>Gets the value of the specified column in its native format given the column ordinal.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <returns>The value of the specified column in its native format.</returns>
  public object Item { get; }

  /// <summary>Gets the value of the specified column in its native format given the column name.</summary>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.ArgumentException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <returns>The value of the specified column in its native format.</returns>
  public object Item { get; }

  /// <summary>Gets the number of rows inserted, changed, or deleted by execution of the SQL statement.</summary>
  /// <returns>The `System.Data.DataTableReader` does not support this property and always returns 0.</returns>
  public int RecordsAffected { get; }

  /// <summary>Initializes a new instance of the `System.Data.DataTableReader` class by using data from the supplied `System.Data.DataTable`.</summary>
  /// <param name="dataTable">The `System.Data.DataTable` from which the new `System.Data.DataTableReader` obtains its result set.</param>
  public DataTableReader(DataTable dataTable);

  /// <summary>Initializes a new instance of the `System.Data.DataTableReader` class using the supplied array of `System.Data.DataTable` objects.</summary>
  /// <param name="dataTables">The array of `System.Data.DataTable` objects that supplies the results for the new `System.Data.DataTableReader` object.</param>
  public DataTableReader(DataTable[] dataTables);

  /// <summary>Closes the current `System.Data.DataTableReader`.</summary>
  public void Close();

  /// <summary>Gets the value of the specified column as a `System.Boolean`.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a `Boolean`.</exception>
  /// <returns>The value of the specified column.</returns>
  public bool GetBoolean(int ordinal);

  /// <summary>Gets the value of the specified column as a byte.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a byte.</exception>
  /// <returns>The value of the specified column.</returns>
  public byte GetByte(int ordinal);

  /// <summary>Reads a stream of bytes starting at the specified column offset into the buffer as an array starting at the specified buffer offset.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <param name="dataIndex">The index within the field from which to start the read operation.</param>
  /// <param name="buffer">The buffer into which to read the stream of bytes.</param>
  /// <param name="bufferIndex">The index within the buffer at which to start placing the data.</param>
  /// <param name="length">The maximum length to copy into the buffer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a byte array.</exception>
  /// <returns>The actual number of bytes read.</returns>
  public long GetBytes(int ordinal, long dataIndex, byte[] buffer, int bufferIndex, int length);

  /// <summary>Gets the value of the specified column as a character.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified field does not contain a character.</exception>
  /// <returns>The value of the column.</returns>
  public char GetChar(int ordinal);

  /// <summary>Returns the value of the specified column as a character array.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <param name="dataIndex">The index within the field from which to start the read operation.</param>
  /// <param name="buffer">The buffer into which to read the stream of chars.</param>
  /// <param name="bufferIndex">The index within the buffer at which to start placing the data.</param>
  /// <param name="length">The maximum length to copy into the buffer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a character array.</exception>
  /// <returns>The actual number of characters read.</returns>
  public long GetChars(int ordinal, long dataIndex, char[] buffer, int bufferIndex, int length);

  /// <summary>Gets a string representing the data type of the specified column.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <returns>A string representing the column's data type.</returns>
  public string GetDataTypeName(int ordinal);

  /// <summary>Gets the value of the specified column as a `System.DateTime` object.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a DateTime value.</exception>
  /// <returns>The value of the specified column.</returns>
  public DateTime GetDateTime(int ordinal);

  /// <summary>Gets the value of the specified column as a `System.Decimal`.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a `Decimal` value.</exception>
  /// <returns>The value of the specified column.</returns>
  public decimal GetDecimal(int ordinal);

  /// <summary>Gets the value of the column as a double-precision floating point number.</summary>
  /// <param name="ordinal">The zero-based ordinal of the column.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a double-precision floating point number.</exception>
  /// <returns>The value of the specified column.</returns>
  public double GetDouble(int ordinal);

  /// <summary>Returns an enumerator that can be used to iterate through the item collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <returns>An `System.Collections.IEnumerator` object that represents the item collection.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Gets the `System.Type` that is the data type of the object.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader` .</exception>
  /// <returns>The `System.Type` that is the data type of the object.</returns>
  public Type GetFieldType(int ordinal);

  /// <summary>Gets the value of the specified column as a single-precision floating point number.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a single-precision floating point number.</exception>
  /// <returns>The value of the column.</returns>
  public float GetFloat(int ordinal);

  /// <summary>Gets the value of the specified column as a globally-unique identifier (GUID).</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a GUID.</exception>
  /// <returns>The value of the specified column.</returns>
  public Guid GetGuid(int ordinal);

  /// <summary>Gets the value of the specified column as a 16-bit signed integer.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a 16-bit signed integer.</exception>
  /// <returns>The value of the specified column.</returns>
  public short GetInt16(int ordinal);

  /// <summary>Gets the value of the specified column as a 32-bit signed integer.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader` .</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a 32-bit signed integer value.</exception>
  /// <returns>The value of the specified column.</returns>
  public int GetInt32(int ordinal);

  /// <summary>Gets the value of the specified column as a 64-bit signed integer.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader` .</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a 64-bit signed integer value.</exception>
  /// <returns>The value of the specified column.</returns>
  public long GetInt64(int ordinal);

  /// <summary>Gets the value of the specified column as a `System.String`.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <returns>The name of the specified column.</returns>
  public string GetName(int ordinal);

  /// <summary>Gets the column ordinal, given the name of the column.</summary>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <exception cref="T:System.ArgumentException">The name specified is not a valid column name.</exception>
  /// <returns>The zero-based column ordinal.</returns>
  public int GetOrdinal(string name);

  /// <summary>Gets the type of the specified column in provider-specific format.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <returns>The `System.Type` that is the data type of the object.</returns>
  public Type GetProviderSpecificFieldType(int ordinal);

  /// <summary>Gets the value of the specified column in provider-specific format.</summary>
  /// <param name="ordinal">The zero-based number of the column whose value is retrieved.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`</exception>
  /// <returns>The value of the specified column in provider-specific format.</returns>
  public object GetProviderSpecificValue(int ordinal);

  /// <summary>Fills the supplied array with provider-specific type information for all the columns in the `System.Data.DataTableReader`.</summary>
  /// <param name="values">An array of objects to be filled in with type information for the columns in the `System.Data.DataTableReader`.</param>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <returns>The number of column values copied into the array.</returns>
  public int GetProviderSpecificValues(object[] values);

  /// <summary>Returns a `System.Data.DataTable` that describes the column metadata of the `System.Data.DataTableReader`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Data.DataTableReader` is closed.</exception>
  /// <returns>A `System.Data.DataTable` that describes the column metadata.</returns>
  public DataTable GetSchemaTable();

  /// <summary>Gets the value of the specified column as a string.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader`.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column does not contain a string.</exception>
  /// <returns>The value of the specified column.</returns>
  public string GetString(int ordinal);

  /// <summary>Gets the value of the specified column in its native format.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access columns in a closed `System.Data.DataTableReader` .</exception>
  /// <returns>The value of the specified column. This method returns `DBNull` for null columns.</returns>
  public object GetValue(int ordinal);

  /// <summary>Populates an array of objects with the column values of the current row.</summary>
  /// <param name="values">An array of `System.Object` into which to copy the column values from the `System.Data.DataTableReader`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader` .</exception>
  /// <returns>The number of column values copied into the array.</returns>
  public int GetValues(object[] values);

  /// <summary>Gets a value that indicates whether the column contains non-existent or missing values.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index passed was outside the range of 0 to `System.Data.DataTableReader.FieldCount` - 1.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to retrieve data from a deleted row.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader` .</exception>
  /// <returns>`true` if the specified column value is equivalent to `System.DBNull`; otherwise, `false`.</returns>
  public bool IsDBNull(int ordinal);

  /// <summary>Advances the `System.Data.DataTableReader` to the next result set, if any.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to navigate within a closed `System.Data.DataTableReader`.</exception>
  /// <returns>`true` if there was another result set; otherwise `false`.</returns>
  public bool NextResult();

  /// <summary>Advances the `System.Data.DataTableReader` to the next record.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read or access a column in a closed `System.Data.DataTableReader` .</exception>
  /// <returns>`true` if there was another row to read; otherwise `false`.</returns>
  public bool Read();
}
