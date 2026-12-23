using System;

/// <summary>The exception that is thrown when there is an attempt to divide an integral or `System.Decimal` value by zero.</summary>
public class DivideByZeroException : ArithmeticException {

  /// <summary>Initializes a new instance of the `System.DivideByZeroException` class.</summary>
  public DivideByZeroException();

  /// <summary>Initializes a new instance of the `System.DivideByZeroException` class with a specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error.</param>
  public DivideByZeroException(string message);

  /// <summary>Initializes a new instance of the `System.DivideByZeroException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public DivideByZeroException(string message, Exception innerException);
}
