using System;

/// <summary>The exception that is thrown when an attempt is made to store an element of the wrong type within an array.</summary>
public class ArrayTypeMismatchException : SystemException {

  /// <summary>Initializes a new instance of the `System.ArrayTypeMismatchException` class.</summary>
  public ArrayTypeMismatchException();

  /// <summary>Initializes a new instance of the `System.ArrayTypeMismatchException` class with a specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error.</param>
  public ArrayTypeMismatchException(string message);

  /// <summary>Initializes a new instance of the `System.ArrayTypeMismatchException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public ArrayTypeMismatchException(string message, Exception innerException);
}
