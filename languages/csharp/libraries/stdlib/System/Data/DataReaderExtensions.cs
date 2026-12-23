using System.Data;

/// <summary>Provides extension methods for `System.Data.Common.DbDataReader`.</summary>
public class DataReaderExtensions {

  /// <summary>Gets the value of the specified column as a Boolean.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static bool GetBoolean(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as a byte.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static byte GetByte(DbDataReader reader, string name);

  /// <summary>Reads a specified number of bytes from the specified column starting at a specified index and writes them to a buffer starting at a specified position in the buffer.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <param name="dataOffset">The index within the row from which to begin the read operation.</param>
  /// <param name="buffer">The buffer into which to copy the data.</param>
  /// <param name="bufferOffset">The index with the buffer to which the data will be copied.</param>
  /// <param name="length">The maximum number of characters to read.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The actual number of bytes read.</returns>
  public static long GetBytes(DbDataReader reader, string name, long dataOffset, byte[] buffer, int bufferOffset, int length);

  /// <summary>Gets the value of the specified column as a single character.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static char GetChar(DbDataReader reader, string name);

  /// <summary>Reads a specified number of characters from a specified column starting at a specified index, and writes them to a buffer starting at a specified position.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <param name="dataOffset">The index within the row from which to begin the read operation.</param>
  /// <param name="buffer">The buffer into which to copy the data.</param>
  /// <param name="bufferOffset">The index with the buffer to which the data will be copied.</param>
  /// <param name="length">The maximum number of characters to read.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <returns>The actual number of characters read.</returns>
  public static long GetChars(DbDataReader reader, string name, long dataOffset, char[] buffer, int bufferOffset, int length);

  /// <summary>Returns a nested data reader for the requested column.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <returns>A data reader.</returns>
  public static DbDataReader GetData(DbDataReader reader, string name);

  /// <summary>Gets name of the data type of the specified column.</summary>
  /// <param name="reader">The data reader to get the column type name from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <returns>The name of the data type.</returns>
  public static string GetDataTypeName(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as a `System.DateTime` object.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static DateTime GetDateTime(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as a `System.Decimal`.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static decimal GetDecimal(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as a double-precision floating point number.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <returns>The value of the specified column.</returns>
  public static double GetDouble(DbDataReader reader, string name);

  /// <summary>Gets the data type of the specified column.</summary>
  /// <param name="reader">The data reader to get the field type from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The data type of the specified column.</returns>
  public static Type GetFieldType(DbDataReader reader, string name);

  /// <summary>Asynchronously gets the value of the specified column as the requested type.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during data retrieval. -or- The data reader was closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or it returned `false`). -or- Tried to read a previously-read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get_*_ methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The value returned by the database doesn't match or cannot be cast to `T`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task whose `System.Threading.Tasks.Task.Result` contains the value of the specified column.</returns>
  public static Task<T> GetFieldValueAsync<T>(DbDataReader reader, string name, CancellationToken cancellationToken = default);

  /// <summary>Gets the value of the specified column as the requested type.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during data retrieval. -or- The data reader was closed during data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or it returned `false`). -or- The reader tried to read a previously-read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get* methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The value returned by the database doesn't match or cannot be cast to `T`.</exception>
  /// <returns>The value of the specified column.</returns>
  public static T GetFieldValue<T>(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as a single-precision floating point number.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static float GetFloat(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as a globally unique identifier (GUID).</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static Guid GetGuid(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as a 16-bit signed integer.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static short GetInt16(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as a 32-bit signed integer.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static int GetInt32(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as a 64-bit signed integer.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static long GetInt64(DbDataReader reader, string name);

  /// <summary>Gets the provider-specific type of the specified column.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <returns>A provider-specific .NET type.</returns>
  public static Type GetProviderSpecificFieldType(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as an instance of a provider-specific type.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static object GetProviderSpecificValue(DbDataReader reader, string name);

  /// <summary>Gets a stream to retrieve data from the specified column.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during the data retrieval. -or- The data reader is closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or returned false). -or- The data reader tried to read a previously-read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get* methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column isn't a binary type that supports reading with a `System.IO.Stream`.</exception>
  /// <returns>A stream.</returns>
  public static Stream GetStream(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as an instance of `System.String`.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified cast is not valid.</exception>
  /// <returns>The value of the specified column.</returns>
  public static string GetString(DbDataReader reader, string name);

  /// <summary>Gets a text reader to retrieve data from the column.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during the data retrieval. -or- The data reader is closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or returned false). -or- The data reader tried to read a previously-read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get* methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.InvalidCastException">The specified column isn't a text type that supports reading with a `System.IO.TextReader`.</exception>
  /// <returns>A text reader.</returns>
  public static TextReader GetTextReader(DbDataReader reader, string name);

  /// <summary>Gets the value of the specified column as an instance of `System.Object`.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <returns>The value of the specified column.</returns>
  public static object GetValue(DbDataReader reader, string name);

  /// <summary>Gets a value that indicates whether the column contains nonexistent or missing values.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <returns>`true` if the specified column is equivalent to `System.DBNull`; otherwise, `false`.</returns>
  public static bool IsDBNull(DbDataReader reader, string name);

  /// <summary>Asynchronously gets a value that indicates whether the column contains non-existent or missing values.</summary>
  /// <param name="reader">The data reader to get the column value from.</param>
  /// <param name="name">The name of the column.</param>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.InvalidOperationException">The connection was dropped or closed during the data retrieval. -or- The data reader is closed during the data retrieval. -or- There is no data ready to be read (for example, the first `System.Data.Common.DbDataReader.Read` hasn't been called, or returned false). -or- Trying to read a previously read column in sequential mode. -or- There was an asynchronous operation in progress. This applies to all Get* methods when running in sequential mode, as they could be called while reading a stream.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The name specified is not a valid column name.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` whose `System.Threading.Tasks.Task.Result` property is `true` if the specified column value is equivalent to `DBNull` or `false` if it is not.</returns>
  public static Task<bool> IsDBNullAsync(DbDataReader reader, string name, CancellationToken cancellationToken = default);
}
