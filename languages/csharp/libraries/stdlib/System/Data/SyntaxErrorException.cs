using System.Data;

/// <summary>Represents the exception that is thrown when the `System.Data.DataColumn.Expression` property of a `System.Data.DataColumn` contains a syntax error.</summary>
public class SyntaxErrorException : InvalidExpressionException {

  /// <summary>Initializes a new instance of the `System.Data.SyntaxErrorException` class.</summary>
  public SyntaxErrorException();

  /// <summary>Initializes a new instance of the `System.Data.SyntaxErrorException` class with the specified string.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  public SyntaxErrorException(string s);

  /// <summary>Initializes a new instance of the `System.Data.SyntaxErrorException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public SyntaxErrorException(string message, Exception innerException);
}
