using System.Transactions;

/// <summary>Describes an interface that a resource manager should implement to provide two phase commit notification callbacks for the transaction manager upon enlisting for participation.</summary>
public interface IEnlistmentNotification {

  /// <summary>Notifies an enlisted object that a transaction is being committed.</summary>
  /// <param name="enlistment">An `System.Transactions.Enlistment` object used to send a response to the transaction manager.</param>
  public void Commit(Enlistment enlistment);

  /// <summary>Notifies an enlisted object that the status of a transaction is in doubt.</summary>
  /// <param name="enlistment">An `System.Transactions.Enlistment` object used to send a response to the transaction manager.</param>
  public void InDoubt(Enlistment enlistment);

  /// <summary>Notifies an enlisted object that a transaction is being prepared for commitment.</summary>
  /// <param name="preparingEnlistment">A `System.Transactions.PreparingEnlistment` object used to send a response to the transaction manager.</param>
  public void Prepare(PreparingEnlistment preparingEnlistment);

  /// <summary>Notifies an enlisted object that a transaction is being rolled back (aborted).</summary>
  /// <param name="enlistment">A `System.Transactions.Enlistment` object used to send a response to the transaction manager.</param>
  public void Rollback(Enlistment enlistment);
}
