using System.Data;

/// <summary>Represents a transaction to be performed at a data source, and is implemented by .NET data providers that access relational databases.</summary>
public interface IDbTransaction {

  /// <summary>Specifies the Connection object to associate with the transaction.</summary>
  /// <returns>The Connection object to associate with the transaction.</returns>
  public IDbConnection Connection { get; }

  /// <summary>Specifies the `System.Data.IsolationLevel` for this transaction.</summary>
  /// <returns>The `System.Data.IsolationLevel` for this transaction. The default is `ReadCommitted`.</returns>
  public IsolationLevel IsolationLevel { get; }

  /// <summary>Commits the database transaction.</summary>
  /// <exception cref="T:System.Exception">An error occurred while trying to commit the transaction.</exception>
  /// <exception cref="T:System.InvalidOperationException">The transaction has already been committed or rolled back. -or- The connection is broken.</exception>
  public void Commit();

  /// <summary>Rolls back a transaction from a pending state.</summary>
  /// <exception cref="T:System.Exception">An error occurred while trying to commit the transaction.</exception>
  /// <exception cref="T:System.InvalidOperationException">The transaction has already been committed or rolled back. -or- The connection is broken.</exception>
  public void Rollback();
}
