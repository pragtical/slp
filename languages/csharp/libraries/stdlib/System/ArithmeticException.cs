using System;

/// <summary>The exception that is thrown for errors in an arithmetic, casting, or conversion operation.</summary>
public class ArithmeticException : SystemException {

  /// <summary>Initializes a new instance of the `System.ArithmeticException` class.</summary>
  public ArithmeticException();

  /// <summary>Initializes a new instance of the `System.ArithmeticException` class with a specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error.</param>
  public ArithmeticException(string message);

  /// <summary>Initializes a new instance of the `System.ArithmeticException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public ArithmeticException(string message, Exception innerException);
}
