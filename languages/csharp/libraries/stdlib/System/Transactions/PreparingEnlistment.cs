using System.Transactions;

/// <summary>Facilitates communication between an enlisted transaction participant and the transaction manager during the Prepare phase of the transaction.</summary>
public class PreparingEnlistment : Enlistment {

  /// <summary>Indicates that the transaction should be rolled back.</summary>
  public void ForceRollback();

  /// <summary>Indicates that the transaction should be rolled back.</summary>
  /// <param name="e">An explanation of why a rollback is triggered.</param>
  public void ForceRollback(Exception e);

  /// <summary>Indicates that the transaction can be committed.</summary>
  public void Prepared();

  /// <summary>Gets the recovery information of an enlistment.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt to get recovery information inside a volatile enlistment, which does not generate any recovery information.</exception>
  /// <returns>The recovery information of an enlistment.</returns>
  public byte[] RecoveryInformation();
}
