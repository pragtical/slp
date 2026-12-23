using System.Data;

/// <summary>Represents the exception that is thrown when an action is tried on a `System.Data.DataRow` that has been deleted.</summary>
public class DeletedRowInaccessibleException : DataException {

  /// <summary>Initializes a new instance of the `System.Data.DeletedRowInaccessibleException` class.</summary>
  public DeletedRowInaccessibleException();

  /// <summary>Initializes a new instance of the `System.Data.DeletedRowInaccessibleException` class with the specified string.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  public DeletedRowInaccessibleException(string s);

  /// <summary>Initializes a new instance of the `System.Data.DeletedRowInaccessibleException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public DeletedRowInaccessibleException(string message, Exception innerException);
}
