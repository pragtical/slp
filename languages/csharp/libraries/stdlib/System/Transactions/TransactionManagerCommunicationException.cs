using System.Transactions;

/// <summary>The exception that is thrown when a resource manager cannot communicate with the transaction manager.</summary>
public class TransactionManagerCommunicationException : TransactionException {

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionManagerCommunicationException` class.</summary>
  public TransactionManagerCommunicationException();

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionManagerCommunicationException` class with the specified message.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  public TransactionManagerCommunicationException(string message);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionManagerCommunicationException` class with the specified message and inner exception.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  /// <param name="innerException">Gets the exception instance that causes the current exception. For more information, see the `System.Exception.InnerException` property.</param>
  public TransactionManagerCommunicationException(string message, Exception innerException);
}
