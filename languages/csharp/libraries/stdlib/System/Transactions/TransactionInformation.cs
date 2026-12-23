using System.Transactions;

/// <summary>Provides additional information regarding a transaction.</summary>
public class TransactionInformation {

  /// <summary>Gets the creation time of the transaction.</summary>
  /// <returns>A `System.DateTime` that contains the creation time of the transaction.</returns>
  public DateTime CreationTime { get; }

  /// <summary>Gets a unique identifier of the escalated transaction.</summary>
  /// <returns>A `System.Guid` that contains the unique identifier of the escalated transaction.</returns>
  public Guid DistributedIdentifier { get; }

  /// <summary>Gets a unique identifier of the transaction.</summary>
  /// <returns>A unique identifier of the transaction.</returns>
  public string LocalIdentifier { get; }

  /// <summary>Gets the status of the transaction.</summary>
  /// <returns>A `System.Transactions.TransactionStatus` that contains the status of the transaction.</returns>
  public TransactionStatus Status { get; }
}
