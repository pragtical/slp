using System.Data.Common;

/// <summary>Defines the core behavior of database transactions and provides a base class for database-specific transactions.</summary>
public class DbTransaction : MarshalByRefObject {

  /// <summary>Specifies the `System.Data.Common.DbConnection` object associated with the transaction.</summary>
  /// <returns>The `System.Data.Common.DbConnection` object associated with the transaction.</returns>
  public DbConnection Connection { get; }

  /// <summary>When overridden in a derived class, gets the isolation level for this transaction.</summary>
  /// <returns>The isolation level for this transaction.</returns>
  public IsolationLevel IsolationLevel { get; }

  /// <summary>Gets a value that indicates whether this `System.Data.Common.DbTransaction` instance supports database savepoints. If `false`, the methods `System.Data.Common.DbTransaction.SaveAsync(System.String,System.Threading.CancellationToken)`, `System.Data.Common.DbTransaction.RollbackAsync(System.String,System.Threading.CancellationToken)` and `System.Data.Common.DbTransaction.ReleaseAsync(System.String,System.Threading.CancellationToken)` as well as their synchronous counterparts are expected to throw `System.NotSupportedException`.</summary>
  /// <returns>`true` if this `System.Data.Common.DbTransaction` instance supports database savepoints; otherwise, `false`.</returns>
  public bool SupportsSavepoints { get; }

  /// <summary>When overridden in a derived class, commits the database transaction.</summary>
  public void Commit();

  /// <summary>Asynchronously commits the database transaction.</summary>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task CommitAsync(CancellationToken cancellationToken = default);

  /// <summary>Releases the unmanaged resources used by the `System.Data.Common.DbTransaction`.</summary>
  public void Dispose();

  /// <summary>Asynchronously disposes the transaction object.</summary>
  /// <returns>A `System.Threading.Tasks.ValueTask` representing the asynchronous operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>When overridden in a derived class, rolls back a transaction from a pending state.</summary>
  public void Rollback();

  /// <summary>Asynchronously rolls back a transaction from a pending state.</summary>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task RollbackAsync(CancellationToken cancellationToken = default);

  /// <summary>Creates a savepoint in the transaction. This allows all commands that are executed after the savepoint was established to be rolled back, restoring the transaction state to what it was at the time of the savepoint.</summary>
  /// <param name="savepointName">The name of the savepoint to be created.</param>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task SaveAsync(string savepointName, CancellationToken cancellationToken = default);

  /// <summary>Rolls back all commands that were executed after the specified savepoint was established.</summary>
  /// <param name="savepointName">The name of the savepoint to roll back to.</param>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task RollbackAsync(string savepointName, CancellationToken cancellationToken = default);

  /// <summary>Destroys a savepoint previously defined in the current transaction. This allows the system to reclaim some resources before the transaction ends.</summary>
  /// <param name="savepointName">The name of the savepoint to release.</param>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task ReleaseAsync(string savepointName, CancellationToken cancellationToken = default);

  /// <summary>Creates a savepoint in the transaction. This allows all commands that are executed after the savepoint was established to be rolled back, restoring the transaction state to what it was at the time of the savepoint.</summary>
  /// <param name="savepointName">The name of the savepoint to be created.</param>
  public void Save(string savepointName);

  /// <summary>Rolls back all commands that were executed after the specified savepoint was established.</summary>
  /// <param name="savepointName">The name of the savepoint to roll back to.</param>
  public void Rollback(string savepointName);

  /// <summary>Destroys a savepoint previously defined in the current transaction. This allows the system to reclaim some resources before the transaction ends.</summary>
  /// <param name="savepointName">The name of the savepoint to release.</param>
  public void Release(string savepointName);
}
