using System.Transactions;

/// <summary>Describes a resource object that supports single phase commit optimization to participate in a transaction.</summary>
public interface ISinglePhaseNotification {

  /// <summary>Represents the resource manager's implementation of the callback for the single phase commit optimization.</summary>
  /// <param name="singlePhaseEnlistment">A `System.Transactions.SinglePhaseEnlistment` used to send a response to the transaction manager.</param>
  public void SinglePhaseCommit(SinglePhaseEnlistment singlePhaseEnlistment);
}
