using System.Transactions;

/// <summary>Describes a committable transaction.</summary>
public class CommittableTransaction : Transaction {

  /// <summary>Initializes a new instance of the `System.Transactions.CommittableTransaction` class.</summary>
  public CommittableTransaction();

  /// <summary>Initializes a new instance of the `System.Transactions.CommittableTransaction` class with the specified `timeout` value.</summary>
  /// <param name="timeout">The maximum amount of time the transaction can exist, before it is aborted.</param>
  public CommittableTransaction(TimeSpan timeout);

  /// <summary>Initializes a new instance of the `System.Transactions.CommittableTransaction` class with the specified transaction options.</summary>
  /// <param name="options">A `System.Transactions.TransactionOptions` structure that describes the transaction options to use for the new transaction.</param>
  /// <exception cref="T:System.ArgumentException">`options` is invalid.</exception>
  public CommittableTransaction(TransactionOptions options);

  /// <summary>Begins an attempt to commit the transaction asynchronously.</summary>
  /// <param name="asyncCallback">The `System.AsyncCallback` delegate that is invoked when the transaction completes. This parameter can be `null`, in which case the application is not notified of the transaction's completion. Instead, the application must use the `System.IAsyncResult` interface to check for completion and wait accordingly, or call `System.Transactions.CommittableTransaction.EndCommit(System.IAsyncResult)` to wait for completion.</param>
  /// <param name="asyncState">An object, which might contain arbitrary state information, associated with the asynchronous commitment. This object is passed to the callback, and is not interpreted by `System.Transactions`. A null reference is permitted.</param>
  /// <returns>An `System.IAsyncResult` interface that can be used by the caller to check the status of the asynchronous operation, or to wait for the operation to complete.</returns>
  public IAsyncResult BeginCommit(AsyncCallback asyncCallback, object asyncState);

  /// <summary>Attempts to commit the transaction.</summary>
  /// <exception cref="T:System.Transactions.TransactionInDoubtException">`System.Transactions.CommittableTransaction.Commit` is called on a transaction and the transaction becomes `System.Transactions.TransactionStatus.InDoubt`.</exception>
  /// <exception cref="T:System.Transactions.TransactionAbortedException">`System.Transactions.CommittableTransaction.Commit` is called and the transaction rolls back for the first time.</exception>
  public void Commit();

  /// <summary>Ends an attempt to commit the transaction asynchronously.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` object associated with the asynchronous commitment.</param>
  /// <exception cref="T:System.Transactions.TransactionAbortedException">`System.Transactions.CommittableTransaction.BeginCommit(System.AsyncCallback,System.Object)` is called and the transaction rolls back for the first time.</exception>
  public void EndCommit(IAsyncResult asyncResult);
}
