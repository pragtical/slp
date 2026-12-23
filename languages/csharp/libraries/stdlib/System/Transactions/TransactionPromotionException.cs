using System.Transactions;

/// <summary>The exception that is thrown when a promotion fails.</summary>
public class TransactionPromotionException : TransactionException {

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionPromotionException` class.</summary>
  public TransactionPromotionException();

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionPromotionException` class with the specified message.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  public TransactionPromotionException(string message);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionPromotionException` class with the specified message and inner exception.</summary>
  /// <param name="message">A `System.String` that contains a message that explains why the exception occurred.</param>
  /// <param name="innerException">Gets the exception instance that causes the current exception. For more information, see the `System.Exception.InnerException` property.</param>
  public TransactionPromotionException(string message, Exception innerException);
}
