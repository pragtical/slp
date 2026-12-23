using System.Transactions;

/// <summary>Represents a transaction.</summary>
public class Transaction {

  /// <summary>Gets or sets the ambient transaction.</summary>
  /// <returns>A `System.Transactions.Transaction` that describes the current transaction.</returns>
  public static Transaction Current { get; set; }

  /// <summary>Gets the isolation level of the transaction.</summary>
  /// <returns>One of the `System.Transactions.IsolationLevel` values that indicates the isolation level of the transaction.</returns>
  public IsolationLevel IsolationLevel { get; }

  /// <summary>Uniquely identifies the format of the `byte[]` returned by the Promote method when the transaction is promoted.</summary>
  /// <returns>A guid that uniquely identifies the format of the `byte[]` returned by the Promote method when the transaction is promoted.</returns>
  public Guid PromoterType { get; }

  /// <summary>Retrieves additional information about a transaction.</summary>
  /// <returns>A `System.Transactions.TransactionInformation` that contains additional information about the transaction.</returns>
  public TransactionInformation TransactionInformation { get; }

  /// <summary>Indicates that the transaction is completed.</summary>
  /// <exception cref="T:System.ObjectDisposedException">An attempt to subscribe this event on a transaction that has been disposed.</exception>
  public event TransactionCompletedEventHandler TransactionCompleted;

  /// <summary>Creates a clone of the transaction.</summary>
  /// <returns>A `System.Transactions.Transaction` that is a copy of the current transaction object.</returns>
  public Transaction Clone();

  /// <summary>Creates a dependent clone of the transaction.</summary>
  /// <param name="cloneOption">A `System.Transactions.DependentCloneOption` that controls what kind of dependent transaction to create.</param>
  /// <returns>A `System.Transactions.DependentTransaction` that represents the dependent clone.</returns>
  public DependentTransaction DependentClone(DependentCloneOption cloneOption);

  /// <summary>Releases the resources that are held by the object.</summary>
  public void Dispose();

  /// <summary>Enlists a durable resource manager that supports two phase commit to participate in a transaction.</summary>
  /// <param name="resourceManagerIdentifier">A unique identifier for a resource manager, which should persist across resource manager failure or reboot.</param>
  /// <param name="enlistmentNotification">An object that implements the `System.Transactions.IEnlistmentNotification` interface to receive two phase commit notifications.</param>
  /// <param name="enlistmentOptions">`System.Transactions.EnlistmentOptions.EnlistDuringPrepareRequired` if the resource manager wants to perform additional work during the prepare phase.</param>
  /// <returns>An `System.Transactions.Enlistment` object that describes the enlistment.</returns>
  public Enlistment EnlistDurable(Guid resourceManagerIdentifier, IEnlistmentNotification enlistmentNotification, EnlistmentOptions enlistmentOptions);

  /// <summary>Enlists a durable resource manager that supports single phase commit optimization to participate in a transaction.</summary>
  /// <param name="resourceManagerIdentifier">A unique identifier for a resource manager, which should persist across resource manager failure or reboot.</param>
  /// <param name="singlePhaseNotification">An object that implements the `System.Transactions.ISinglePhaseNotification` interface that must be able to receive single phase commit and two phase commit notifications.</param>
  /// <param name="enlistmentOptions">`System.Transactions.EnlistmentOptions.EnlistDuringPrepareRequired` if the resource manager wants to perform additional work during the prepare phase.</param>
  /// <returns>An `System.Transactions.Enlistment` object that describes the enlistment.</returns>
  public Enlistment EnlistDurable(Guid resourceManagerIdentifier, ISinglePhaseNotification singlePhaseNotification, EnlistmentOptions enlistmentOptions);

  /// <summary>Enlists a resource manager that has an internal transaction using a promotable single phase enlistment (PSPE).</summary>
  /// <param name="promotableSinglePhaseNotification">A `System.Transactions.IPromotableSinglePhaseNotification` interface implemented by the participant.</param>
  /// <returns>A `System.Transactions.SinglePhaseEnlistment` interface implementation that describes the enlistment.</returns>
  public bool EnlistPromotableSinglePhase(IPromotableSinglePhaseNotification promotableSinglePhaseNotification);

  /// <summary>Enlists a resource manager that has an internal transaction using a promotable single phase enlistment (PSPE).</summary>
  /// <param name="promotableSinglePhaseNotification">A `System.Transactions.IPromotableSinglePhaseNotification` interface implemented by the participant.</param>
  /// <param name="promoterType">The type of the distributed transaction processor.</param>
  /// <returns>A `System.Transactions.SinglePhaseEnlistment` interface implementation that describes the enlistment.</returns>
  public bool EnlistPromotableSinglePhase(IPromotableSinglePhaseNotification promotableSinglePhaseNotification, Guid promoterType);

  /// <summary>Enlists a volatile resource manager that supports two phase commit to participate in a transaction.</summary>
  /// <param name="enlistmentNotification">An object that implements the `System.Transactions.IEnlistmentNotification` interface to receive two-phase commit notifications.</param>
  /// <param name="enlistmentOptions">`System.Transactions.EnlistmentOptions.EnlistDuringPrepareRequired` if the resource manager wants to perform additional work during the prepare phase.</param>
  /// <returns>An `System.Transactions.Enlistment` object that describes the enlistment.</returns>
  public Enlistment EnlistVolatile(IEnlistmentNotification enlistmentNotification, EnlistmentOptions enlistmentOptions);

  /// <summary>Enlists a volatile resource manager that supports single phase commit optimization to participate in a transaction.</summary>
  /// <param name="singlePhaseNotification">An object that implements the `System.Transactions.ISinglePhaseNotification` interface that must be able to receive single phase commit and two phase commit notifications.</param>
  /// <param name="enlistmentOptions">`System.Transactions.EnlistmentOptions.EnlistDuringPrepareRequired` if the resource manager wants to perform additional work during the prepare phase.</param>
  /// <returns>An `System.Transactions.Enlistment` object that describes the enlistment.</returns>
  public Enlistment EnlistVolatile(ISinglePhaseNotification singlePhaseNotification, EnlistmentOptions enlistmentOptions);

  /// <summary>Determines whether this transaction and the specified object are equal.</summary>
  /// <param name="obj">The object to compare with this instance.</param>
  /// <returns>`true` if `obj` and this transaction are identical; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets the `byte[]` returned by the `Promote` method when the transaction is promoted.</summary>
  /// <returns>The `byte[]` returned by the `Promote` method when the transaction is promoted.</returns>
  public byte[] GetPromotedToken();

  /// <summary>Promotes and enlists a durable resource manager that supports two phase commit to participate in a transaction.</summary>
  /// <param name="resourceManagerIdentifier">A unique identifier for a resource manager, which should persist across resource manager failure or reboot.</param>
  /// <param name="promotableNotification">An object that acts as a commit delegate for a non-distributed transaction internal to a resource manager.</param>
  /// <param name="enlistmentNotification">An object that implements the `System.Transactions.IEnlistmentNotification` interface to receive two phase commit notifications.</param>
  /// <param name="enlistmentOptions">`System.Transactions.EnlistmentOptions.EnlistDuringPrepareRequired` if the resource manager wants to perform additional work during the prepare phase.</param>
  public Enlistment PromoteAndEnlistDurable(Guid resourceManagerIdentifier, IPromotableSinglePhaseNotification promotableNotification, ISinglePhaseNotification enlistmentNotification, EnlistmentOptions enlistmentOptions);

  /// <summary>Rolls back (aborts) the transaction.</summary>
  public void Rollback();

  /// <summary>Rolls back (aborts) the transaction.</summary>
  /// <param name="e">An explanation of why a rollback occurred.</param>
  public void Rollback(Exception e);

  /// <summary>Sets the distributed transaction identifier generated by the non-MSDTC promoter.</summary>
  /// <param name="promotableNotification">A `System.Transactions.IPromotableSinglePhaseNotification` interface implemented by the participant.</param>
  /// <param name="distributedTransactionIdentifier">The identifier for the transaction used by the distributed transaction manager.</param>
  public void SetDistributedTransactionIdentifier(IPromotableSinglePhaseNotification promotableNotification, Guid distributedTransactionIdentifier);
}
