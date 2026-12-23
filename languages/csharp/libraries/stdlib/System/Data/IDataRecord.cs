using System.Data;

/// <summary>Provides access to the column values within each row for a `DataReader`, and is implemented by .NET data providers that access relational databases.</summary>
public interface IDataRecord {

  /// <summary>Gets the number of columns in the current row.</summary>
  /// <returns>When not positioned in a valid recordset, 0; otherwise, the number of columns in the current record. The default is -1.</returns>
  public int FieldCount { get; }

  /// <summary>Gets the column located at the specified index.</summary>
  /// <param name="i">The zero-based index of the column to get.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The column located at the specified index as an `System.Object`.</returns>
  public object Item { get; }

  /// <summary>Gets the column with the specified name.</summary>
  /// <param name="name">The name of the column to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">No column with the specified name was found.</exception>
  /// <returns>The column with the specified name as an `System.Object`.</returns>
  public object Item { get; }

  /// <summary>Gets the value of the specified column as a Boolean.</summary>
  /// <param name="i">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The value of the column.</returns>
  public bool GetBoolean(int i);

  /// <summary>Gets the 8-bit unsigned integer value of the specified column.</summary>
  /// <param name="i">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The 8-bit unsigned integer value of the specified column.</returns>
  public byte GetByte(int i);

  /// <summary>Reads a stream of bytes from the specified column offset into the buffer as an array, starting at the given buffer offset.</summary>
  /// <param name="i">The zero-based column ordinal.</param>
  /// <param name="fieldOffset">The index within the field from which to start the read operation.</param>
  /// <param name="buffer">The buffer into which to read the stream of bytes.</param>
  /// <param name="bufferoffset">The index for `buffer` to start the read operation.</param>
  /// <param name="length">The number of bytes to read.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The actual number of bytes read.</returns>
  public long GetBytes(int i, long fieldOffset, byte[] buffer, int bufferoffset, int length);

  /// <summary>Gets the character value of the specified column.</summary>
  /// <param name="i">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The character value of the specified column.</returns>
  public char GetChar(int i);

  /// <summary>Reads a stream of characters from the specified column offset into the buffer as an array, starting at the given buffer offset.</summary>
  /// <param name="i">The zero-based column ordinal.</param>
  /// <param name="fieldoffset">The index within the row from which to start the read operation.</param>
  /// <param name="buffer">The buffer into which to read the stream of bytes.</param>
  /// <param name="bufferoffset">The index for `buffer` to start the read operation.</param>
  /// <param name="length">The number of bytes to read.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The actual number of characters read.</returns>
  public long GetChars(int i, long fieldoffset, char[] buffer, int bufferoffset, int length);

  /// <summary>Returns an `System.Data.IDataReader` for the specified column ordinal.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The `System.Data.IDataReader` for the specified column ordinal.</returns>
  public IDataReader GetData(int i);

  /// <summary>Gets the data type information for the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The data type information for the specified field.</returns>
  public string GetDataTypeName(int i);

  /// <summary>Gets the date and time data value of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The date and time data value of the specified field.</returns>
  public DateTime GetDateTime(int i);

  /// <summary>Gets the fixed-position numeric value of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The fixed-position numeric value of the specified field.</returns>
  public decimal GetDecimal(int i);

  /// <summary>Gets the double-precision floating point number of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The double-precision floating point number of the specified field.</returns>
  public double GetDouble(int i);

  /// <summary>Gets the `System.Type` information corresponding to the type of `System.Object` that would be returned from `System.Data.IDataRecord.GetValue(System.Int32)`.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The `System.Type` information corresponding to the type of `System.Object` that would be returned from `System.Data.IDataRecord.GetValue(System.Int32)`.</returns>
  public Type GetFieldType(int i);

  /// <summary>Gets the single-precision floating point number of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The single-precision floating point number of the specified field.</returns>
  public float GetFloat(int i);

  /// <summary>Returns the GUID value of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The GUID value of the specified field.</returns>
  public Guid GetGuid(int i);

  /// <summary>Gets the 16-bit signed integer value of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The 16-bit signed integer value of the specified field.</returns>
  public short GetInt16(int i);

  /// <summary>Gets the 32-bit signed integer value of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The 32-bit signed integer value of the specified field.</returns>
  public int GetInt32(int i);

  /// <summary>Gets the 64-bit signed integer value of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The 64-bit signed integer value of the specified field.</returns>
  public long GetInt64(int i);

  /// <summary>Gets the name for the field to find.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The name of the field or the empty string (""), if there is no value to return.</returns>
  public string GetName(int i);

  /// <summary>Return the index of the named field.</summary>
  /// <param name="name">The name of the field to find.</param>
  /// <returns>The index of the named field.</returns>
  public int GetOrdinal(string name);

  /// <summary>Gets the string value of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The string value of the specified field.</returns>
  public string GetString(int i);

  /// <summary>Returns the value of the specified field.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>The field value.</returns>
  public object GetValue(int i);

  /// <summary>Populates an array of objects with the column values of the current record.</summary>
  /// <param name="values">An array of `System.Object` to copy the attribute fields into.</param>
  /// <returns>The number of instances of `System.Object` in the array.</returns>
  public int GetValues(object[] values);

  /// <summary>Return whether the specified field is set to null.</summary>
  /// <param name="i">The index of the field to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index passed was outside the range of 0 through `System.Data.IDataRecord.FieldCount`.</exception>
  /// <returns>`true` if the specified field is set to null; otherwise, `false`.</returns>
  public bool IsDBNull(int i);
}
