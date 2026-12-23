using System.Transactions;

/// <summary>The exception that is thrown when an operation is attempted on a transaction that has already been rolled back, or an attempt is made to commit the transaction and the transaction aborts.</summary>
public class TransactionAbortedException : TransactionException {

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionAbortedException` class.</summary>
  public TransactionAbortedException();

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionAbortedException` class with the specified message.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  public TransactionAbortedException(string message);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionAbortedException` class with the specified message and inner exception.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  /// <param name="innerException">Gets the exception instance that causes the current exception. For more information, see the `System.Exception.InnerException` property.</param>
  public TransactionAbortedException(string message, Exception innerException);
}
