using System.Data;

/// <summary>Represents the exception that is thrown when you try to access a row in a table that has no primary key.</summary>
public class MissingPrimaryKeyException : DataException {

  /// <summary>Initializes a new instance of the `System.Data.MissingPrimaryKeyException` class.</summary>
  public MissingPrimaryKeyException();

  /// <summary>Initializes a new instance of the `System.Data.MissingPrimaryKeyException` class with the specified string.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  public MissingPrimaryKeyException(string s);

  /// <summary>Initializes a new instance of the `System.Data.MissingPrimaryKeyException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public MissingPrimaryKeyException(string message, Exception innerException);
}
