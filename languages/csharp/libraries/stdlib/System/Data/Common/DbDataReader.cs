using System.Data.Common;

/// <summary>Reads a forward-only stream of rows from a data source.</summary>
public class DbDataReader : MarshalByRefObject {

  /// <summary>Gets a value indicating the depth of nesting for the current row.</summary>
  /// <returns>The depth of nesting for the current row.</returns>
  public int Depth { get; }

  /// <summary>When overridden in a derived class, gets the number of columns in the current row.</summary>
  /// <exception cref="T:System.NotSupportedException">There is no current connection to an instance of SQL Server.</exception>
  /// <returns>The number of columns in the current row.</returns>
  public int FieldCount { get; }

  /// <summary>When overridden in a derived class, gets a value that indicates whether this `System.Data.Common.DbDataReader` contains one or more rows.</summary>
  /// <returns>`true` if the `System.Data.Common.DbDataReader` contains one or more rows; otherwise, `false`.</returns>
  public bool HasRows { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the `System.Data.Common.DbDataReader` is closed.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Data.Common.DbDataReader` is closed.</exception>
  /// <returns>`true` if the `System.Data.Common.DbDataReader` is closed; otherwise, `false`.</returns>
  public bool IsClosed { get; }

  /// <summary>When overridden in a derived class, gets the value of the specified column as an instance of `System.Object`.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <returns>The value of the specified column.</returns>
  public object Item { get; }

  /// <summary>When overridden in a derived class, gets the value of the specified column as an instance of `System.Object`.</summary>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">No column with the specified name was found.</exception>
  /// <returns>The value of the specified column.</returns>
  public object Item { get; }

  /// <summary>When overridden in a derived class, gets the number of rows changed, inserted, or deleted by execution of the SQL statement.</summary>
  /// <returns>The number of rows changed, inserted, or deleted. -1 for SELECT statements; 0 if no rows were affected or the statement failed.</returns>
  public int RecordsAffected { get; }

  /// <summary>Gets the number of fields in the `System.Data.Common.DbDataReader` that are not hidden.</summary>
  /// <returns>The number of fields that are not hidden.</returns>
  public int VisibleFieldCount { get; }

  /// <summary>Closes the `System.Data.Common.DbDataReader` object.</summary>
  public void Close();

  /// <summary>Asynchronously closes the `System.Data.Common.DbDataReader` object.</summary>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task CloseAsync();

  /// <summary>Releases all resources used by the current instance of the `System.Data.Common.DbDataReader` class.</summary>
  public void Dispose();

  /// <summary>Asynchronously releases all resources used by the current instance of the `System.Data.Common.DbDataReader` class.</summary>
  /// <returns>A `System.Threading.Tasks.ValueTask` representing the asynchronous operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>When overridden in a derived class, gets the value of the specified column as a Boolean.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public bool GetBoolean(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a byte.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public byte GetByte(int ordinal);

  /// <summary>When overridden in a derived class, reads a specified number of bytes from the specified column starting at a specified index and writes them to a buffer starting at a specified position in the buffer.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <param name="dataOffset">The index within the row from which to begin the read operation.</param>
  /// <param name="buffer">The buffer into which to copy the data.</param>
  /// <param name="bufferOffset">The index with the buffer to which the data will be copied.</param>
  /// <param name="length">The maximum number of bytes to read.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The actual number of bytes read.</returns>
  public long GetBytes(int ordinal, long dataOffset, byte[] buffer, int bufferOffset, int length);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a single character.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public char GetChar(int ordinal);

  /// <summary>When overridden in a derived class, reads a specified number of characters from a specified column starting at a specified index, and writes them to a buffer starting at a specified position.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <param name="dataOffset">The index within the row from which to begin the read operation.</param>
  /// <param name="buffer">The buffer into which to copy the data.</param>
  /// <param name="bufferOffset">The index with the buffer to which the data will be copied.</param>
  /// <param name="length">The maximum number of characters to read.</param>
  /// <returns>The actual number of characters read.</returns>
  public long GetChars(int ordinal, long dataOffset, char[] buffer, int bufferOffset, int length);

  /// <summary>Returns a nested data reader for the requested column.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <returns>A data reader.</returns>
  public DbDataReader GetData(int ordinal);

  /// <summary>When overridden in a derived class, gets name of the data type of the specified column.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <returns>The name of the data type.</returns>
  public string GetDataTypeName(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a `System.DateTime` object.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public DateTime GetDateTime(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a `System.Decimal`.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public decimal GetDecimal(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a double-precision floating point number.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public double GetDouble(int ordinal);

  /// <summary>When overridden in a derived class, returns an enumerator that can be used to iterate through the rows in the data reader.</summary>
  /// <returns>An enumerator that can be used to iterate through the rows in the data reader.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>When overridden in a derived class, gets the data type of the specified column.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The data type of the specified column.</returns>
  public Type GetFieldType(int ordinal);

  /// <summary>Asynchronously gets the value of the specified column as the requested type.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during data retrieval. -or- The data reader was closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or it returned `false`). -or- Tried to read a previously-read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get_*_ methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The value returned by the database doesn't match or cannot be cast to `T`.</exception>
  /// <returns>A task whose `System.Threading.Tasks.Task.Result` contains the value of the specified column.</returns>
  public Task<T> GetFieldValueAsync<T>(int ordinal);

  /// <summary>Asynchronously gets the value of the specified column as the requested type.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during data retrieval. -or- The data reader was closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or it returned `false`). -or- Tried to read a previously-read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get_*_ methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The value returned by the database doesn't match or cannot be cast to `T`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task whose `System.Threading.Tasks.Task.Result` contains the value of the specified column.</returns>
  public Task<T> GetFieldValueAsync<T>(int ordinal, CancellationToken cancellationToken);

  /// <summary>Gets the value of the specified column as the requested type.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during data retrieval. -or- The data reader was closed during data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or it returned `false`). -or- The reader tried to read a previously-read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get* methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The value returned by the database doesn't match or cannot be cast to `T`.</exception>
  /// <returns>The value of the specified column.</returns>
  public T GetFieldValue<T>(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a single-precision floating point number.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public float GetFloat(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a globally unique identifier (GUID).</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public Guid GetGuid(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a 16-bit signed integer.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public short GetInt16(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a 32-bit signed integer.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public int GetInt32(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as a 64-bit signed integer.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public long GetInt64(int ordinal);

  /// <summary>When overridden in a derived class, gets the name of the column, given the zero-based column ordinal.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <returns>The name of the specified column.</returns>
  public string GetName(int ordinal);

  /// <summary>When overridden in a derived class, gets the column ordinal given the name of the column.</summary>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <returns>The zero-based column ordinal.</returns>
  public int GetOrdinal(string name);

  /// <summary>Gets the provider-specific type of the specified column.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <returns>A provider-specific .NET type.</returns>
  public Type GetProviderSpecificFieldType(int ordinal);

  /// <summary>Gets the value of the specified column as an instance of a provider-specific type.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <returns>The value of the specified column.</returns>
  public object GetProviderSpecificValue(int ordinal);

  /// <summary>Gets all provider-specific attribute columns in the collection for the current row.</summary>
  /// <param name="values">An array of `System.Object` into which to copy the attribute columns.</param>
  /// <returns>The number of instances of elements in the array.</returns>
  public int GetProviderSpecificValues(object[] values);

  /// <summary>Returns a `System.Data.DataTable` that describes the column metadata of the `System.Data.Common.DbDataReader`. Returns `null` if the executed command returned no resultset, or after `System.Data.Common.DbDataReader.NextResult` returns `false`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Data.Common.DbDataReader` is closed.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>A `System.Data.DataTable` that describes the column metadata.</returns>
  public DataTable GetSchemaTable();

  /// <summary>This is the asynchronous version of `System.Data.Common.DbDataReader.GetSchemaTable`. Providers should override with an appropriate implementation. The `cancellationToken` can optionally be honored. The default implementation invokes the synchronous `System.Data.Common.DbDataReader.GetSchemaTable` call and returns a completed task. The default implementation will return a cancelled task if passed an already cancelled `cancellationToken`. Exceptions thrown by `System.Data.Common.DbDataReader.GetSchemaTable` will be communicated via the returned Task Exception property.</summary>
  /// <param name="cancellationToken">The cancellation instruction.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DataTable> GetSchemaTableAsync(CancellationToken cancellationToken = default);

  /// <summary>This is the asynchronous version of `System.Data.Common.DbDataReaderExtensions.GetColumnSchema(System.Data.Common.DbDataReader)`. Providers should override with an appropriate implementation. The `cancellationToken` can optionally be honored. The default implementation invokes the synchronous `System.Data.Common.DbDataReaderExtensions.GetColumnSchema(System.Data.Common.DbDataReader)` call and returns a completed task. The default implementation will return a cancelled task if passed an already cancelled `cancellationToken`. Exceptions thrown by `System.Data.Common.DbDataReaderExtensions.GetColumnSchema(System.Data.Common.DbDataReader)` will be communicated via the returned Task Exception property.</summary>
  /// <param name="cancellationToken">The cancellation instruction.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<ReadOnlyCollection<DbColumn>> GetColumnSchemaAsync(CancellationToken cancellationToken = default);

  /// <summary>Gets a stream to retrieve data from the specified column.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during the data retrieval. -or- The data reader is closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or returned false). -or- The data reader tried to read a previously-read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get* methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column isn't a binary type that supports reading with a `System.IO.Stream`.</exception>
  /// <returns>A stream.</returns>
  public Stream GetStream(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as an instance of `System.String`.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public string GetString(int ordinal);

  /// <summary>Gets a text reader to retrieve data from the column.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during the data retrieval. -or- The data reader is closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or returned false). -or- The data reader tried to read a previously-read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get* methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column isn't a text type that supports reading with a `System.IO.TextReader`.</exception>
  /// <returns>A text reader.</returns>
  public TextReader GetTextReader(int ordinal);

  /// <summary>When overridden in a derived class, gets the value of the specified column as an instance of `System.Object`.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <returns>The value of the specified column.</returns>
  public object GetValue(int ordinal);

  /// <summary>When overridden in a derived class, populates an array of objects with the column values of the current row.</summary>
  /// <param name="values">An array of `System.Object` into which to copy the attribute columns.</param>
  /// <returns>The number of instances of `System.Object` in the array.</returns>
  public int GetValues(object[] values);

  /// <summary>When overridden in a derived class, gets a value that indicates whether the column contains nonexistent or missing values.</summary>
  /// <param name="ordinal">The zero-based column ordinal.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <returns>`true` if the specified column is equivalent to `System.DBNull`; otherwise, `false`.</returns>
  public bool IsDBNull(int ordinal);

  /// <summary>Asynchronously gets a value that indicates whether the column contains non-existent or missing values.</summary>
  /// <param name="ordinal">The zero-based column to be retrieved.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during the data retrieval. -or- The data reader is closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or returned false). -or- Trying to read a previously read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get* methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <returns>A `System.Threading.Tasks.Task` whose `System.Threading.Tasks.Task.Result` property is `true` if the specified column value is equivalent to `DBNull` or `false` if it is not.</returns>
  public Task<bool> IsDBNullAsync(int ordinal);

  /// <summary>Asynchronously gets a value that indicates whether the column contains non-existent or missing values.</summary>
  /// <param name="ordinal">The zero-based column to be retrieved.</param>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during the data retrieval. -or- The data reader is closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or returned false). -or- Trying to read a previously read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get* methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column index is out of range.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` whose `System.Threading.Tasks.Task.Result` property is `true` if the specified column value is equivalent to `DBNull` or `false` if it is not.</returns>
  public Task<bool> IsDBNullAsync(int ordinal, CancellationToken cancellationToken);

  /// <summary>When overridden in a derived class, advances the reader to the next result when reading the results of a batch of statements.</summary>
  /// <returns>`true` if there are more result sets; otherwise, `false`.</returns>
  public bool NextResult();

  /// <summary>Asynchronously advances the reader to the next result when reading the results of a batch of statements.</summary>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command text.</exception>
  /// <returns>A task whose `System.Threading.Tasks.Task.Result` property is `true` if there are more result sets or `false` if there aren't.</returns>
  public Task<bool> NextResultAsync();

  /// <summary>Asynchronously advances the reader to the next result when reading the results of a batch of statements.</summary>
  /// <param name="cancellationToken">The cancellation instruction.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command text.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` whose `System.Threading.Tasks.Task.Result` property is `true` if there are more result sets or `false` if there aren't.</returns>
  public Task<bool> NextResultAsync(CancellationToken cancellationToken);

  /// <summary>When overridden in a derived class, advances the reader to the next record in a result set.</summary>
  /// <returns>`true` if there are more rows; otherwise, `false`.</returns>
  public bool Read();

  /// <summary>Asynchronously advances the reader to the next record in a result set.</summary>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command text.</exception>
  /// <returns>A `System.Threading.Tasks.Task` whose `System.Threading.Tasks.Task.Result` property is `true` if there are more rows or `false` if there aren't.</returns>
  public Task<bool> ReadAsync();

  /// <summary>Asynchronously advances the reader to the next record in a result set.</summary>
  /// <param name="cancellationToken">The cancellation instruction.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command text.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` whose `System.Threading.Tasks.Task.Result` property is `true` if there are more rows or `false` if there aren't.</returns>
  public Task<bool> ReadAsync(CancellationToken cancellationToken);
}
