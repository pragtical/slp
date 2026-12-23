using System;

/// <summary>The exception that is thrown when there is an invalid attempt to access a method, such as accessing a private method from partially trusted code.</summary>
public class MethodAccessException : MemberAccessException {

  /// <summary>Initializes a new instance of the `System.MethodAccessException` class, setting the `System.Exception.Message` property of the new instance to a system-supplied message that describes the error, such as "Attempt to access the method failed." This message takes into account the current system culture.</summary>
  public MethodAccessException();

  /// <summary>Initializes a new instance of the `System.MethodAccessException` class with a specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error.</param>
  public MethodAccessException(string message);

  /// <summary>Initializes a new instance of the `System.MethodAccessException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public MethodAccessException(string message, Exception inner);
}
