using System.Data.SqlTypes;

/// <summary>The base exception class for the `System.Data.SqlTypes`.</summary>
public class SqlTypeException : SystemException {

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlTypeException` class.</summary>
  public SqlTypeException();

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlTypeException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public SqlTypeException(string message);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlTypeException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="e">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public SqlTypeException(string message, Exception e);
}
