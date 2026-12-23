using System.Data.Common;

/// <summary>Represents a batch of commands that can be executed against a data source in a single round trip. Provides a base class for database-specific classes that represent command batches.</summary>
public class DbBatch {

  /// <summary>Gets the collection of `System.Data.Common.DbBatchCommand` objects.</summary>
  /// <returns>The commands contained within the batch.</returns>
  public DbBatchCommandCollection BatchCommands { get; }

  /// <summary>Gets or sets the wait time (in seconds) before terminating the attempt to execute the batch and generating an error.</summary>
  /// <returns>The time in seconds to wait for the batch to execute.</returns>
  public int Timeout { get; set; }

  /// <summary>Gets or sets the `System.Data.Common.DbConnection` used by this `System.Data.Common.DbBatch`.</summary>
  /// <returns>The connection to the data source.</returns>
  public DbConnection Connection { get; set; }

  /// <summary>Gets or sets the `System.Data.Common.DbTransaction` within which this `System.Data.Common.DbBatch` object executes.</summary>
  /// <returns>The transaction within which a batch of a .NET data provider executes. The default value is a null reference (`Nothing` in Visual Basic).</returns>
  public DbTransaction Transaction { get; set; }

  /// <summary>Executes the batch against its connection, returning a `System.Data.Common.DbDataReader` that can be used to access the results.</summary>
  /// <param name="behavior">One of the enumeration values that specifies options for batch execution and data retrieval.</param>
  /// <returns>A `System.Data.Common.DbDataReader` object.</returns>
  public DbDataReader ExecuteReader(CommandBehavior behavior = 0);

  /// <summary>An asynchronous version of `erload:System.Data.Common.DbBatch.ExecuteReader`, which executes the batch against its connection, returning a `System.Data.Common.DbDataReader` that can be used to access the results.</summary>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the batch.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Data.CommandBehavior` value is invalid.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DbDataReader> ExecuteReaderAsync(CancellationToken cancellationToken = default);

  /// <summary>An asynchronous version of `erload:System.Data.Common.DbBatch.ExecuteReader`, which executes the batch against its connection, returning a `System.Data.Common.DbDataReader` that can be used to access the results.</summary>
  /// <param name="behavior">One of the enumeration values that specifies options for batch execution and data retrieval.</param>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the batch.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Data.CommandBehavior` value is invalid.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DbDataReader> ExecuteReaderAsync(CommandBehavior behavior, CancellationToken cancellationToken = default);

  /// <summary>Executes the batch against its connection object, returning the total number of rows affected across all the batch commands.</summary>
  /// <returns>The total number of rows affected across all the batch commands.</returns>
  public int ExecuteNonQuery();

  /// <summary>This is the asynchronous version of `System.Data.Common.DbBatch.ExecuteNonQuery`. Providers should override with an appropriate implementation. The cancellation token may optionally be ignored. The default implementation invokes the synchronous `System.Data.Common.DbBatch.ExecuteNonQuery` method and returns a completed task, blocking the calling thread. The default implementation will return a cancelled task if passed an already cancelled cancellation token. Exceptions thrown by `System.Data.Common.DbBatch.ExecuteNonQuery` will be communicated via the returned Task Exception property. Do not invoke other methods and properties of the `DbCommand` object until the returned Task is complete.</summary>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the batch.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<int> ExecuteNonQueryAsync(CancellationToken cancellationToken = default);

  /// <summary>Executes the batch and returns the first column of the first row in the first returned result set. All other columns, rows and resultsets are ignored.</summary>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the batch.</exception>
  /// <returns>The first column of the first row in the first result set.</returns>
  public object ExecuteScalar();

  /// <summary>An asynchronous version of `System.Data.Common.DbBatch.ExecuteScalar`, which executes the batch and returns the first column of the first row in the first returned result set. All other columns, rows and result sets are ignored.</summary>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.Data.Common.DbException">An error occurred while executing the batch.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The first column of the first row in the first result set.</returns>
  public Task<object> ExecuteScalarAsync(CancellationToken cancellationToken = default);

  /// <summary>Creates a prepared (or compiled) version of the batch, or of each of its commands, on the data source.</summary>
  public void Prepare();

  /// <summary>Asynchronously creates a prepared (or compiled) version of the batch, or of each of its commands, on the data source.</summary>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task PrepareAsync(CancellationToken cancellationToken = default);

  /// <summary>Attempts to cancel the execution of a `System.Data.Common.DbBatch`.</summary>
  public void Cancel();

  /// <summary>Creates a new instance of a `System.Data.Common.DbBatchCommand` object.</summary>
  /// <returns>A `System.Data.Common.DbBatchCommand` object.</returns>
  public DbBatchCommand CreateBatchCommand();

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
  public void Dispose();

  /// <summary>Asynchronously disposes the batch object.</summary>
  /// <returns>A `System.Threading.Tasks.ValueTask` representing the asynchronous operation.</returns>
  public ValueTask DisposeAsync();
}
