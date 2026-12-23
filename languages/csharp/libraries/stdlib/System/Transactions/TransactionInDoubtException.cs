using System.Transactions;

/// <summary>The exception that is thrown when an operation is attempted on a transaction that is in doubt, or an attempt is made to commit the transaction and the transaction becomes InDoubt.</summary>
public class TransactionInDoubtException : TransactionException {

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionInDoubtException` class.</summary>
  public TransactionInDoubtException();

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionInDoubtException` class with the specified message.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  public TransactionInDoubtException(string message);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionInDoubtException` class with the specified message and inner exception.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  /// <param name="innerException">Gets the exception instance that causes the current exception. For more information, see the `System.Exception.InnerException` property.</param>
  public TransactionInDoubtException(string message, Exception innerException);
}
