using System.Transactions;

/// <summary>Describes a clone of a transaction providing guarantee that the transaction cannot be committed until the application comes to rest regarding work on the transaction. This class cannot be inherited.</summary>
public class DependentTransaction : Transaction {

  /// <summary>Attempts to complete the dependent transaction.</summary>
  /// <exception cref="T:System.Transactions.TransactionException">Any attempt for additional work on the transaction after this method is called. These include invoking methods such as `erload:System.Transactions.Transaction.EnlistVolatile`, `erload:System.Transactions.Transaction.EnlistDurable`, `System.Transactions.Transaction.Clone`, `System.Transactions.Transaction.DependentClone(System.Transactions.DependentCloneOption)` , or any serialization operations on the transaction.</exception>
  public void Complete();
}
