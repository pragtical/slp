using System.Transactions;

/// <summary>Provides data for the following transaction events: `System.Transactions.TransactionManager.DistributedTransactionStarted`, `System.Transactions.Transaction.TransactionCompleted`.</summary>
public class TransactionEventArgs : EventArgs {

  /// <summary>Gets the transaction for which event status is provided.</summary>
  /// <returns>A `System.Transactions.Transaction` for which event status is provided.</returns>
  public Transaction Transaction { get; }

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionEventArgs` class.</summary>
  public TransactionEventArgs();
}
