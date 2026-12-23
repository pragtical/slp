using System.Data;

/// <summary>Represents the exception that is thrown when you try to perform an operation on a `System.Data.DataRow` that is not in a `System.Data.DataTable`.</summary>
public class RowNotInTableException : DataException {

  /// <summary>Initializes a new instance of the `System.Data.RowNotInTableException` class.</summary>
  public RowNotInTableException();

  /// <summary>Initializes a new instance of the `System.Data.RowNotInTableException` class with the specified string.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  public RowNotInTableException(string s);

  /// <summary>Initializes a new instance of the `System.Data.RowNotInTableException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public RowNotInTableException(string message, Exception innerException);
}
