using System.Transactions;

/// <summary>Contains methods used for transaction management. This class cannot be inherited.</summary>
public class TransactionManager {

  /// <summary>Gets the default timeout interval for new transactions.</summary>
  /// <returns>A `System.TimeSpan` value that specifies the timeout interval for new transactions.</returns>
  public static TimeSpan DefaultTimeout { get; set; }

  /// <summary>Gets or sets a custom transaction factory.</summary>
  /// <returns>A `System.Transactions.HostCurrentTransactionCallback` that contains a custom transaction factory.</returns>
  public static HostCurrentTransactionCallback HostCurrentCallback { get; set; }

  /// <summary>Gets the default maximum timeout interval for new transactions.</summary>
  /// <returns>A `System.TimeSpan` value that specifies the maximum timeout interval that is allowed when creating new transactions.</returns>
  public static TimeSpan MaximumTimeout { get; set; }

  /// <summary>Gets or sets a value that indicates whether usage of `System.Transactions` APIs that require escalation to a distributed transaction will do so.</summary>
  /// <returns>`true` if transactions APIs are opted into distributed transaction; `false` if a `System.NotSupportedException` is thrown when transactions APIs escalate to a distributed transaction. The default is `false`.</returns>
  public static bool ImplicitDistributedTransactions { get; set; }

  /// <summary>Indicates that a distributed transaction has started.</summary>
  public static event TransactionStartedEventHandler DistributedTransactionStarted;

  /// <summary>Notifies the transaction manager that a resource manager recovering from failure has finished reenlisting in all unresolved transactions.</summary>
  /// <param name="resourceManagerIdentifier">A `System.Guid` that uniquely identifies the resource to be recovered from.</param>
  /// <exception cref="T:System.ArgumentNullException">The `resourceManagerIdentifier` parameter is `null`.</exception>
  public static void RecoveryComplete(Guid resourceManagerIdentifier);

  /// <summary>Reenlists a durable participant in a transaction.</summary>
  /// <param name="resourceManagerIdentifier">A `System.Guid` that uniquely identifies the resource manager.</param>
  /// <param name="recoveryInformation">Contains additional information of recovery information.</param>
  /// <param name="enlistmentNotification">A resource object that implements `System.Transactions.IEnlistmentNotification` to receive notifications.</param>
  /// <exception cref="T:System.ArgumentException">`recoveryInformation` is invalid. -or- Transaction Manager information in `recoveryInformation` does not match the configured transaction manager. -or- `recoveryInformation` is not recognized by `System.Transactions`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Transactions.TransactionManager.RecoveryComplete(System.Guid)` has already been called for the specified `resourceManagerIdentifier`. The reenlistment is rejected.</exception>
  /// <exception cref="T:System.Transactions.TransactionException">The `resourceManagerIdentifier` does not match the content of the specified recovery information in `recoveryInformation`.</exception>
  /// <returns>An `System.Transactions.Enlistment` that describes the enlistment.</returns>
  public static Enlistment Reenlist(Guid resourceManagerIdentifier, byte[] recoveryInformation, IEnlistmentNotification enlistmentNotification);
}
