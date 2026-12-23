using System.Data.Common;

/// <summary>Represents an SQL statement or stored procedure to execute against a data source. Provides a base class for database-specific classes that represent commands. `erload:System.Data.Common.DbCommand.ExecuteNonQueryAsync`.</summary>
public class DbCommand : Component {

  /// <summary>Gets or sets the text command to run against the data source.</summary>
  /// <returns>The text command to execute. The default value is an empty string ("").</returns>
  public string CommandText { get; set; }

  /// <summary>Gets or sets the wait time (in seconds) before terminating the attempt to execute the command and generating an error.</summary>
  /// <returns>The time in seconds to wait for the command to execute.</returns>
  public int CommandTimeout { get; set; }

  /// <summary>Gets or sets how the `System.Data.Common.DbCommand.CommandText` property is interpreted.</summary>
  /// <returns>One of the enumeration values that specifies how a command string is interpreted. The default is `Text`.</returns>
  public CommandType CommandType { get; set; }

  /// <summary>Gets or sets the `System.Data.Common.DbConnection` used by this `System.Data.Common.DbCommand`.</summary>
  /// <returns>The connection to the data source.</returns>
  public DbConnection Connection { get; set; }

  /// <summary>Gets or sets a value indicating whether the command object should be visible in a customized interface control.</summary>
  /// <returns>`true`, if the command object should be visible in a control; otherwise `false`. The default is `true`.</returns>
  public bool DesignTimeVisible { get; set; }

  /// <summary>Gets the collection of `System.Data.Common.DbParameter` objects. For more information on parameters, see Configuring Parameters and Parameter Data Types.</summary>
  /// <returns>The parameters of the SQL statement or stored procedure.</returns>
  public DbParameterCollection Parameters { get; }

  /// <summary>Gets or sets the `System.Data.Common.DbTransaction` within which this `System.Data.Common.DbCommand` object executes.</summary>
  /// <returns>The transaction within which a command object of a .NET Framework data provider executes. The default value is a null reference (`Nothing` in Visual Basic).</returns>
  public DbTransaction Transaction { get; set; }

  /// <summary>Gets or sets how command results are applied to the `System.Data.DataRow` when used by the Update method of a `System.Data.Common.DbDataAdapter`.</summary>
  /// <returns>One of the enumeration values that indicates how command results are applied. The default is `Both` unless the command is automatically generated. Then the default is `None`.</returns>
  public UpdateRowSource UpdatedRowSource { get; set; }

  /// <summary>Attempts to cancel the execution of a `System.Data.Common.DbCommand`.</summary>
  public void Cancel();

  /// <summary>Creates a new instance of a `System.Data.Common.DbParameter` object.</summary>
  /// <returns>A `System.Data.Common.DbParameter` object.</returns>
  public DbParameter CreateParameter();

  /// <summary>Asynchronously disposes the command object.</summary>
  /// <returns>A `System.Threading.Tasks.ValueTask` representing the asynchronous operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Executes the command against its connection object, returning the number of rows affected.</summary>
  /// <returns>The number of rows affected.</returns>
  public int ExecuteNonQuery();

  /// <summary>An asynchronous version of `System.Data.Common.DbCommand.ExecuteNonQuery`, which executes the command against its connection object, returning the number of rows affected. Invokes `System.Data.Common.DbCommand.ExecuteNonQueryAsync(System.Threading.CancellationToken)` with CancellationToken.None.</summary>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<int> ExecuteNonQueryAsync();

  /// <summary>This is the asynchronous version of `System.Data.Common.DbCommand.ExecuteNonQuery`. Providers should override with an appropriate implementation. The cancellation token may optionally be ignored. The default implementation invokes the synchronous `System.Data.Common.DbCommand.ExecuteNonQuery` method and returns a completed task, blocking the calling thread. The default implementation will return a cancelled task if passed an already cancelled cancellation token. Exceptions thrown by `System.Data.Common.DbCommand.ExecuteNonQuery` will be communicated via the returned Task Exception property. Do not invoke other methods and properties of the `DbCommand` object until the returned Task is complete.</summary>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<int> ExecuteNonQueryAsync(CancellationToken cancellationToken);

  /// <summary>Executes the command against its connection, returning a `System.Data.Common.DbDataReader` that can be used to access the results.</summary>
  /// <returns>A `System.Data.Common.DbDataReader` object.</returns>
  public DbDataReader ExecuteReader();

  /// <summary>Executes the command against its connection, returning a `System.Data.Common.DbDataReader` that can be used to access the results.</summary>
  /// <param name="behavior">An instance of `System.Data.CommandBehavior`, specifying options for command execution and data retrieval.</param>
  /// <returns>An `System.Data.Common.DbDataReader` object.</returns>
  public DbDataReader ExecuteReader(CommandBehavior behavior);

  /// <summary>An asynchronous version of `erload:System.Data.Common.DbCommand.ExecuteReader`, which executes the command against its connection, returning a `System.Data.Common.DbDataReader` that can be used to access the results. Invokes `System.Data.Common.DbCommand.ExecuteDbDataReaderAsync(System.Data.CommandBehavior,System.Threading.CancellationToken)` with CancellationToken.None.</summary>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command.</exception>
  /// <exception cref="T:System.ArgumentException">An invalid `System.Data.CommandBehavior` value.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DbDataReader> ExecuteReaderAsync();

  /// <summary>An asynchronous version of `erload:System.Data.Common.DbCommand.ExecuteReader`, which executes the command against its connection, returning a `System.Data.Common.DbDataReader` that can be used to access the results. Invokes `System.Data.Common.DbCommand.ExecuteDbDataReaderAsync(System.Data.CommandBehavior,System.Threading.CancellationToken)`.</summary>
  /// <param name="behavior">One of the enumeration values that specifies how the command should execute and how data should be retrieved.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command.</exception>
  /// <exception cref="T:System.ArgumentException">An invalid `System.Data.CommandBehavior` value.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DbDataReader> ExecuteReaderAsync(CommandBehavior behavior);

  /// <summary>Invokes `System.Data.Common.DbCommand.ExecuteDbDataReaderAsync(System.Data.CommandBehavior,System.Threading.CancellationToken)`.</summary>
  /// <param name="behavior">One of the enumeration values that specifies the command behavior.</param>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command.</exception>
  /// <exception cref="T:System.ArgumentException">An invalid `System.Data.CommandBehavior` value.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DbDataReader> ExecuteReaderAsync(CommandBehavior behavior, CancellationToken cancellationToken);

  /// <summary>An asynchronous version of `erload:System.Data.Common.DbCommand.ExecuteReader`, which executes the command against its connection, returning a `System.Data.Common.DbDataReader` that can be used to access the results. Invokes `System.Data.Common.DbCommand.ExecuteDbDataReaderAsync(System.Data.CommandBehavior,System.Threading.CancellationToken)`.</summary>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command.</exception>
  /// <exception cref="T:System.ArgumentException">An invalid `System.Data.CommandBehavior` value.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DbDataReader> ExecuteReaderAsync(CancellationToken cancellationToken);

  /// <summary>Executes the command and returns the first column of the first row in the first returned result set. All other columns, rows and result sets are ignored.</summary>
  /// <returns>The first column of the first row in the first result set.</returns>
  public object ExecuteScalar();

  /// <summary>An asynchronous version of `System.Data.Common.DbCommand.ExecuteScalar`, which executes the command and returns the first column of the first row in the first returned result set. All other columns, rows and result sets are ignored. Invokes `System.Data.Common.DbCommand.ExecuteScalarAsync(System.Threading.CancellationToken)` with CancellationToken.None.</summary>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<object> ExecuteScalarAsync();

  /// <summary>This is the asynchronous version of `System.Data.Common.DbCommand.ExecuteScalar`. Providers should override with an appropriate implementation. The cancellation token may optionally be ignored. The default implementation invokes the synchronous `System.Data.Common.DbCommand.ExecuteScalar` method and returns a completed task, blocking the calling thread. The default implementation will return a cancelled task if passed an already cancelled cancellation token. Exceptions thrown by ExecuteScalar will be communicated via the returned Task Exception property. Do not invoke other methods and properties of the `DbCommand` object until the returned Task is complete.</summary>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the command.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<object> ExecuteScalarAsync(CancellationToken cancellationToken);

  /// <summary>Creates a prepared (or compiled) version of the command on the data source.</summary>
  public void Prepare();

  /// <summary>Asynchronously creates a prepared (or compiled) version of the command on the data source.</summary>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task PrepareAsync(CancellationToken cancellationToken = default);
}
