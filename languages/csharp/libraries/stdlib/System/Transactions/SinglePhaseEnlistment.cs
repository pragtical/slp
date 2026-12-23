using System.Transactions;

/// <summary>Provides a set of callbacks that facilitate communication between a participant enlisted for Single Phase Commit and the transaction manager when the `System.Transactions.ISinglePhaseNotification.SinglePhaseCommit(System.Transactions.SinglePhaseEnlistment)` notification is received.</summary>
public class SinglePhaseEnlistment : Enlistment {

  /// <summary>Represents a callback that is used to indicate to the transaction manager that the transaction should be rolled back.</summary>
  public void Aborted();

  /// <summary>Represents a callback that is used to indicate to the transaction manager that the transaction should be rolled back, and provides an explanation.</summary>
  /// <param name="e">An explanation of why a rollback is initiated.</param>
  public void Aborted(Exception e);

  /// <summary>Represents a callback that is used to indicate to the transaction manager that the SinglePhaseCommit was successful.</summary>
  public void Committed();

  /// <summary>Represents a callback that is used to indicate to the transaction manager that the status of the transaction is in doubt.</summary>
  public void InDoubt();

  /// <summary>Represents a callback that is used to indicate to the transaction manager that the status of the transaction is in doubt, and provides an explanation.</summary>
  /// <param name="e">An explanation of why the transaction is in doubt.</param>
  public void InDoubt(Exception e);
}
