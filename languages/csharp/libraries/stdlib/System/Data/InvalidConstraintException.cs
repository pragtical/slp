using System.Data;

/// <summary>Represents the exception that is thrown when incorrectly trying to create or access a relation.</summary>
public class InvalidConstraintException : DataException {

  /// <summary>Initializes a new instance of the `System.Data.InvalidConstraintException` class.</summary>
  public InvalidConstraintException();

  /// <summary>Initializes a new instance of the `System.Data.InvalidConstraintException` class with the specified string.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  public InvalidConstraintException(string s);

  /// <summary>Initializes a new instance of the `System.Data.InvalidConstraintException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public InvalidConstraintException(string message, Exception innerException);
}
