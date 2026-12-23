using System.Data.Common;

/// <summary>Defines the core behavior of database connections and provides a base class for database-specific connections.</summary>
public class DbConnection : Component {

  /// <summary>When overridden in a derived class, gets or sets the string used to open the connection.</summary>
  /// <returns>The connection string used to establish the initial connection. The exact contents of the connection string depend on the specific data source for this connection. The default value is an empty string.</returns>
  public string ConnectionString { get; set; }

  /// <summary>Gets the time to wait (in seconds) while establishing a connection before terminating the attempt and generating an error.</summary>
  /// <returns>The time (in seconds) to wait for a connection to open. The default value is determined by the specific type of connection that you are using.</returns>
  public int ConnectionTimeout { get; }

  /// <summary>When overridden in a derived class, gets the name of the current database after a connection is opened, or the database name specified in the connection string before the connection is opened.</summary>
  /// <returns>The name of the current database or the name of the database to be used after a connection is opened. The default value is an empty string.</returns>
  public string Database { get; }

  /// <summary>When overridden in a derived class, gets the name of the database server to which to connect.</summary>
  /// <returns>The name of the database server to which to connect. The default value is an empty string.</returns>
  public string DataSource { get; }

  /// <summary>When overridden in a derived class, gets a string that represents the version of the server to which the object is connected.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Data.Common.DbConnection.ServerVersion` was called while the returned Task was not completed and the connection was not opened after a call to `erload:System.Data.Common.DbConnection.OpenAsync`.</exception>
  /// <returns>The version of the database. The format of the string returned depends on the specific type of connection you are using.</returns>
  public string ServerVersion { get; }

  /// <summary>Gets a value that describes the state of the connection.</summary>
  /// <returns>The state of the connection, for example, open or closed.</returns>
  public ConnectionState State { get; }

  /// <summary>Gets a value that indicates whether this `System.Data.Common.DbConnection` instance supports the `System.Data.Common.DbBatch` class.</summary>
  /// <returns>`true` if this instance supports the `System.Data.Common.DbBatch` class; otherwise, `false`. The default is `false`.</returns>
  public bool CanCreateBatch { get; }

  /// <summary>Occurs when the state of the connection changes.</summary>
  public event StateChangeEventHandler StateChange;

  /// <summary>Starts a database transaction.</summary>
  /// <returns>An object representing the new transaction.</returns>
  public DbTransaction BeginTransaction();

  /// <summary>Starts a database transaction with the specified isolation level.</summary>
  /// <param name="isolationLevel">One of the enumeration values that specifies the isolation level for the transaction to use.</param>
  /// <returns>An object representing the new transaction.</returns>
  public DbTransaction BeginTransaction(IsolationLevel isolationLevel);

  /// <summary>Asynchronously begins a database transaction.</summary>
  /// <param name="isolationLevel">One of the enumeration values that specifies the isolation level for the transaction to use.</param>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task whose `System.Threading.Tasks.Task.Result` property is an object representing the new transaction.</returns>
  public ValueTask<DbTransaction> BeginTransactionAsync(IsolationLevel isolationLevel, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously begins a database transaction.</summary>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task whose `System.Threading.Tasks.Task.Result` property is an object representing the new transaction.</returns>
  public ValueTask<DbTransaction> BeginTransactionAsync(CancellationToken cancellationToken = default);

  /// <summary>When overridden in a derived class, changes the current database for an open connection.</summary>
  /// <param name="databaseName">The name of the database for the connection to use.</param>
  public void ChangeDatabase(string databaseName);

  /// <summary>Asynchronously changes the current database for an open connection.</summary>
  /// <param name="databaseName">The name of the database for the connection to use.</param>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task ChangeDatabaseAsync(string databaseName, CancellationToken cancellationToken = default);

  /// <summary>When overridden in a derived class, closes the connection to the database.</summary>
  public void Close();

  /// <summary>Asynchronously closes the connection to the database.</summary>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task CloseAsync();

  /// <summary>Returns a new instance of the provider's class that implements the `System.Data.Common.DbBatch` class.</summary>
  /// <returns>A new instance of `System.Data.Common.DbBatch`.</returns>
  public DbBatch CreateBatch();

  /// <summary>Creates and returns a `System.Data.Common.DbCommand` object associated with the current connection.</summary>
  /// <returns>A `System.Data.Common.DbCommand` object.</returns>
  public DbCommand CreateCommand();

  /// <summary>Asynchronously disposes the connection object.</summary>
  /// <returns>A `System.Threading.Tasks.ValueTask` representing the asynchronous operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Enlists in the specified transaction.</summary>
  /// <param name="transaction">A reference to an existing `System.Transactions.Transaction` in which to enlist.</param>
  public void EnlistTransaction(Transaction transaction);

  /// <summary>Returns schema information for the data source of this `System.Data.Common.DbConnection`.</summary>
  /// <returns>A `System.Data.DataTable` that contains schema information.</returns>
  public DataTable GetSchema();

  /// <summary>Returns schema information for the data source of this `System.Data.Common.DbConnection` using the specified string for the schema name.</summary>
  /// <param name="collectionName">Specifies the name of the schema to return.</param>
  /// <exception cref="T:System.ArgumentException">`collectionName` is specified as null.</exception>
  /// <returns>A `System.Data.DataTable` that contains schema information.</returns>
  public DataTable GetSchema(string collectionName);

  /// <summary>Returns schema information for the data source of this `System.Data.Common.DbConnection` using the specified string for the schema name and the specified string array for the restriction values.</summary>
  /// <param name="collectionName">Specifies the name of the schema to return.</param>
  /// <param name="restrictionValues">Specifies a set of restriction values for the requested schema.</param>
  /// <exception cref="T:System.ArgumentException">`collectionName` is specified as null.</exception>
  /// <returns>A `System.Data.DataTable` that contains schema information.</returns>
  public DataTable GetSchema(string collectionName, string[] restrictionValues);

  /// <summary>This is an asynchronous version of `System.Data.Common.DbConnection.GetSchema`. Providers should override with an appropriate implementation. The `cancellationToken` can optionally be honored. The default implementation invokes the synchronous `System.Data.Common.DbConnection.GetSchema` call and returns a completed task. The default implementation will return a cancelled task if passed an already cancelled `cancellationToken`. Exceptions thrown by `System.Data.Common.DbConnection.GetSchema` will be communicated via the returned Task Exception property.</summary>
  /// <param name="cancellationToken">The cancellation instruction.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DataTable> GetSchemaAsync(CancellationToken cancellationToken = default);

  /// <summary>This is the asynchronous version of `System.Data.Common.DbConnection.GetSchema(System.String)`. Providers should override with an appropriate implementation. The `cancellationToken` can optionally be honored. The default implementation invokes the synchronous `System.Data.Common.DbConnection.GetSchema(System.String)` call and returns a completed task. The default implementation will return a cancelled task if passed an already cancelled `cancellationToken`. Exceptions thrown by `System.Data.Common.DbConnection.GetSchema(System.String)` will be communicated via the returned Task Exception property.</summary>
  /// <param name="collectionName">Specifies the name of the schema to return.</param>
  /// <param name="cancellationToken">The cancellation instruction.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DataTable> GetSchemaAsync(string collectionName, CancellationToken cancellationToken = default);

  /// <summary>This is the asynchronous version of `System.Data.Common.DbConnection.GetSchema(System.String,System.String[])`. Providers should override with an appropriate implementation. The `cancellationToken` can optionally be honored. The default implementation invokes the synchronous `System.Data.Common.DbConnection.GetSchema(System.String,System.String[])` call and returns a completed task. The default implementation will return a cancelled task if passed an already cancelled `cancellationToken`. Exceptions thrown by `System.Data.Common.DbConnection.GetSchema(System.String,System.String[])` will be communicated via the returned Task Exception property.</summary>
  /// <param name="collectionName">Specifies the name of the schema to return.</param>
  /// <param name="restrictionValues">Specifies a set of restriction values for the requested schema.</param>
  /// <param name="cancellationToken">The cancellation instruction.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task<DataTable> GetSchemaAsync(string collectionName, string[] restrictionValues, CancellationToken cancellationToken = default);

  /// <summary>When overridden in a derived class, opens a database connection with the settings specified by the `System.Data.Common.DbConnection.ConnectionString`.</summary>
  public void Open();

  /// <summary>An asynchronous version of `System.Data.Common.DbConnection.Open`, which opens a database connection with the settings specified by the `System.Data.Common.DbConnection.ConnectionString`. This method invokes the virtual method `System.Data.Common.DbConnection.OpenAsync(System.Threading.CancellationToken)` with CancellationToken.None.</summary>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task OpenAsync();

  /// <summary>This is the asynchronous version of `System.Data.Common.DbConnection.Open`. Providers should override with an appropriate implementation. The cancellation token can optionally be honored. The default implementation invokes the synchronous `System.Data.Common.DbConnection.Open` call and returns a completed task. The default implementation will return a cancelled task if passed an already cancelled cancellationToken. Exceptions thrown by Open will be communicated via the returned Task Exception property. Do not invoke other methods and properties of the `DbConnection` object until the returned Task is complete.</summary>
  /// <param name="cancellationToken">The cancellation instruction.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task OpenAsync(CancellationToken cancellationToken);
}
