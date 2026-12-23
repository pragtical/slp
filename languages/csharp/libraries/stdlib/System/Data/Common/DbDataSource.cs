using System.Data.Common;

/// <summary>Represents a data source that can be used to obtain open connections, and against which commands can be executed directly.</summary>
public class DbDataSource {

  /// <summary>Gets the connection string of the database represented by this `System.Data.Common.DbDataSource`. The exact contents of the connection string depend on the specific data source for this connection.</summary>
  /// <returns>The connection string of the database represented by this `System.Data.Common.DbDataSource`. The exact contents of the connection string depend on the specific data source for this connection.</returns>
  public string ConnectionString { get; }

  /// <summary>Returns a new, closed connection to the database represented by this `System.Data.Common.DbDataSource`.</summary>
  /// <returns>A new, closed connection to the database represented by this `System.Data.Common.DbDataSource`.</returns>
  public DbConnection CreateConnection();

  /// <summary>Returns a new, open connection to the database represented by this `System.Data.Common.DbDataSource`.</summary>
  /// <returns>A new, open connection to the database represented by this `System.Data.Common.DbDataSource`.</returns>
  public DbConnection OpenConnection();

  /// <summary>Asynchronously returns a new, open connection to the database represented by this `System.Data.Common.DbDataSource`.</summary>
  /// <param name="cancellationToken">A token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A new, open connection to the database represented by this `System.Data.Common.DbDataSource`.</returns>
  public ValueTask<DbConnection> OpenConnectionAsync(CancellationToken cancellationToken = default);

  /// <summary>Returns a `System.Data.Common.DbCommand` that's ready for execution against the `System.Data.Common.DbDataSource`.</summary>
  /// <param name="commandText">The text command with which to initialize the `System.Data.Common.DbCommand` that this method returns.</param>
  /// <returns>A `System.Data.Common.DbCommand` that's ready for execution against the `System.Data.Common.DbDataSource`.</returns>
  public DbCommand CreateCommand(string commandText = default);

  /// <summary>Returns a `System.Data.Common.DbBatch` that's ready for execution against the `System.Data.Common.DbDataSource`.</summary>
  /// <returns>A `System.Data.Common.DbBatch` that's ready for execution against the `System.Data.Common.DbDataSource`.</returns>
  public DbBatch CreateBatch();

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources asynchronously.</summary>
  public void Dispose();

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources asynchronously.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();
}
