using System.Data.SqlTypes;

/// <summary>The exception that is thrown when you set a value into a `System.Data.SqlTypes` structure would truncate that value.</summary>
public class SqlTruncateException : SqlTypeException {

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlTruncateException` class.</summary>
  public SqlTruncateException();

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlTruncateException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public SqlTruncateException(string message);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlTruncateException` class with a specified error message and a reference to the `System.Exception`.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="e">A reference to an inner `System.Exception`.</param>
  public SqlTruncateException(string message, Exception e);
}
