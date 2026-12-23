using System;

/// <summary>The exception that is thrown when there is an attempt to dynamically access a method that does not exist.</summary>
public class MissingMethodException : MissingMemberException {

  /// <summary>Gets the text string showing the class name, the method name, and the signature of the missing method. This property is read-only.</summary>
  /// <returns>The error message string.</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.MissingMethodException` class.</summary>
  public MissingMethodException();

  /// <summary>Initializes a new instance of the `System.MissingMethodException` class with a specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error.</param>
  public MissingMethodException(string message);

  /// <summary>Initializes a new instance of the `System.MissingMethodException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public MissingMethodException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.MissingMethodException` class with the specified class name and method name.</summary>
  /// <param name="className">The name of the class in which access to a nonexistent method was attempted.</param>
  /// <param name="methodName">The name of the method that cannot be accessed.</param>
  public MissingMethodException(string className, string methodName);
}
