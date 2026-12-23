using System;

/// <summary>The exception that is thrown when there is an attempt to read or write protected memory.</summary>
public class AccessViolationException : SystemException {

  /// <summary>Initializes a new instance of the `System.AccessViolationException` class with a system-supplied message that describes the error.</summary>
  public AccessViolationException();

  /// <summary>Initializes a new instance of the `System.AccessViolationException` class with a specified message that describes the error.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public AccessViolationException(string message);

  /// <summary>Initializes a new instance of the `System.AccessViolationException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public AccessViolationException(string message, Exception innerException);
}
