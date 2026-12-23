using System.Transactions;

/// <summary>The exception that is thrown when you attempt to do work on a transaction that cannot accept new work.</summary>
public class TransactionException : SystemException {

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionException` class.</summary>
  public TransactionException();

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionException` class with the specified message.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  public TransactionException(string message);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionException` class with the specified message and inner exception.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  /// <param name="innerException">Gets the exception instance that causes the current exception. For more information, see the `System.Exception.InnerException` property.</param>
  public TransactionException(string message, Exception innerException);
}
