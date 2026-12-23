using System.Data;

/// <summary>The exception that is thrown by a strongly typed `System.Data.DataSet` when the user accesses a `DBNull` value.</summary>
public class StrongTypingException : DataException {

  /// <summary>Initializes a new instance of the `System.Data.StrongTypingException` class.</summary>
  public StrongTypingException();

  /// <summary>Initializes a new instance of the `System.Data.StrongTypingException` class with the specified string.</summary>
  /// <param name="message">The string to display when the exception is thrown.</param>
  public StrongTypingException(string message);

  /// <summary>Initializes a new instance of the `System.Data.StrongTypingException` class with the specified string and inner exception.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  /// <param name="innerException">A reference to an inner exception.</param>
  public StrongTypingException(string s, Exception innerException);
}
