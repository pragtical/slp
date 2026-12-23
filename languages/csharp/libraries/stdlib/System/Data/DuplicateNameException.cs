using System.Data;

/// <summary>Represents the exception that is thrown when a duplicate database object name is encountered during an add operation in a `System.Data.DataSet` -related object.</summary>
public class DuplicateNameException : DataException {

  /// <summary>Initializes a new instance of the `System.Data.DuplicateNameException` class.</summary>
  public DuplicateNameException();

  /// <summary>Initializes a new instance of the `System.Data.DuplicateNameException` class with the specified string.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  public DuplicateNameException(string s);

  /// <summary>Initializes a new instance of the `System.Data.DuplicateNameException` class with the specified string and exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public DuplicateNameException(string message, Exception innerException);
}
