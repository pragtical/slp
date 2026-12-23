using System;

/// <summary>The exception that is thrown when an attempt is made to access an element of an array or collection with an index that is outside its bounds.</summary>
public class IndexOutOfRangeException : SystemException {

  /// <summary>Initializes a new instance of the `System.IndexOutOfRangeException` class.</summary>
  public IndexOutOfRangeException();

  /// <summary>Initializes a new instance of the `System.IndexOutOfRangeException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public IndexOutOfRangeException(string message);

  /// <summary>Initializes a new instance of the `System.IndexOutOfRangeException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public IndexOutOfRangeException(string message, Exception innerException);
}
