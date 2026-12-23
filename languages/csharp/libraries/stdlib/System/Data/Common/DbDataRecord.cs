using System.Data.Common;

/// <summary>Implements `System.Data.IDataRecord` and `System.ComponentModel.ICustomTypeDescriptor`, and provides data binding support for `System.Data.Common.DbEnumerator`.</summary>
public class DbDataRecord {

  /// <summary>Indicates the number of fields within the current record. This property is read-only.</summary>
  /// <exception cref="T:System.NotSupportedException">Not connected to a data source to read from.</exception>
  /// <returns>The number of fields within the current record.</returns>
  public int FieldCount { get; }

  /// <summary>Indicates the value at the specified column in its native format given the column ordinal. This property is read-only.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value at the specified column in its native format.</returns>
  public object Item { get; }

  /// <summary>Indicates the value at the specified column in its native format given the column name. This property is read-only.</summary>
  /// <param name="name">The column name.</param>
  /// <returns>The value at the specified column in its native format.</returns>
  public object Item { get; }

  /// <summary>Returns the value of the specified column as a Boolean.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>`true` if the Boolean is `true`; otherwise `false`.</returns>
  public bool GetBoolean(int i);

  /// <summary>Returns the value of the specified column as a byte.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public byte GetByte(int i);

  /// <summary>Returns the value of the specified column as a byte array.</summary>
  /// <param name="i">The zero-based column ordinal.</param>
  /// <param name="dataIndex">The index within the field from which to start the read operation.</param>
  /// <param name="buffer">The buffer into which to read the stream of bytes.</param>
  /// <param name="bufferIndex">The index for `buffer` to start the read operation.</param>
  /// <param name="length">The number of bytes to read.</param>
  /// <returns>The value of the specified column.</returns>
  public long GetBytes(int i, long dataIndex, byte[] buffer, int bufferIndex, int length);

  /// <summary>Returns the value of the specified column as a character.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public char GetChar(int i);

  /// <summary>Returns the value of the specified column as a character array.</summary>
  /// <param name="i">Column ordinal.</param>
  /// <param name="dataIndex">Buffer to copy data into.</param>
  /// <param name="buffer">Maximum length to copy into the buffer.</param>
  /// <param name="bufferIndex">Point to start from within the buffer.</param>
  /// <param name="length">Point to start from within the source data.</param>
  /// <returns>The value of the specified column.</returns>
  public long GetChars(int i, long dataIndex, char[] buffer, int bufferIndex, int length);

  /// <summary>Not currently supported.</summary>
  /// <param name="i">Not currently supported.</param>
  /// <returns>Not currently supported.</returns>
  public IDataReader GetData(int i);

  /// <summary>Returns the name of the back-end data type.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The name of the back-end data type.</returns>
  public string GetDataTypeName(int i);

  /// <summary>Returns the value of the specified column as a `System.DateTime` object.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public DateTime GetDateTime(int i);

  /// <summary>Returns the value of the specified column as a `System.Decimal` object.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public decimal GetDecimal(int i);

  /// <summary>Returns the value of the specified column as a double-precision floating-point number.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public double GetDouble(int i);

  /// <summary>Returns the `System.Type` that is the data type of the object.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The `System.Type` that is the data type of the object.</returns>
  public Type GetFieldType(int i);

  /// <summary>Returns the value of the specified column as a single-precision floating-point number.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public float GetFloat(int i);

  /// <summary>Returns the GUID value of the specified field.</summary>
  /// <param name="i">The index of the field to return.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The GUID value of the specified field.</returns>
  public Guid GetGuid(int i);

  /// <summary>Returns the value of the specified column as a 16-bit signed integer.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public short GetInt16(int i);

  /// <summary>Returns the value of the specified column as a 32-bit signed integer.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public int GetInt32(int i);

  /// <summary>Returns the value of the specified column as a 64-bit signed integer.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public long GetInt64(int i);

  /// <summary>Returns the name of the specified column.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The name of the specified column.</returns>
  public string GetName(int i);

  /// <summary>Returns the column ordinal, given the name of the column.</summary>
  /// <param name="name">The name of the column.</param>
  /// <returns>The column ordinal.</returns>
  public int GetOrdinal(string name);

  /// <summary>Returns the value of the specified column as a string.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public string GetString(int i);

  /// <summary>Returns the value at the specified column in its native format.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>The value to return.</returns>
  public object GetValue(int i);

  /// <summary>Populates an array of objects with the column values of the current record.</summary>
  /// <param name="values">An array of `System.Object` to copy the attribute fields into.</param>
  /// <returns>The number of instances of `System.Object` in the array.</returns>
  public int GetValues(object[] values);

  /// <summary>Used to indicate nonexistent values.</summary>
  /// <param name="i">The column ordinal.</param>
  /// <returns>`true` if the specified column is equivalent to `System.DBNull`; otherwise `false`.</returns>
  public bool IsDBNull(int i);
}
