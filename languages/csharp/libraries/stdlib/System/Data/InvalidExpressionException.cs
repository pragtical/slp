using System.Data;

/// <summary>Represents the exception that is thrown when you try to add a `System.Data.DataColumn` that contains an invalid `System.Data.DataColumn.Expression` to a `System.Data.DataColumnCollection`.</summary>
public class InvalidExpressionException : DataException {

  /// <summary>Initializes a new instance of the `System.Data.InvalidExpressionException` class.</summary>
  public InvalidExpressionException();

  /// <summary>Initializes a new instance of the `System.Data.InvalidExpressionException` class with the specified string.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  public InvalidExpressionException(string s);

  /// <summary>Initializes a new instance of the `System.Data.InvalidExpressionException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public InvalidExpressionException(string message, Exception innerException);
}
