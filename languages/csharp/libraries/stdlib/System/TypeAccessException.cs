using System;

/// <summary>The exception that is thrown when a method attempts to use a type that it does not have access to.</summary>
public class TypeAccessException : TypeLoadException {

  /// <summary>Initializes a new instance of the `System.TypeAccessException` class with a system-supplied message that describes the error.</summary>
  public TypeAccessException();

  /// <summary>Initializes a new instance of the `System.TypeAccessException` class with a specified message that describes the error.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor must ensure that this string has been localized for the current system culture.</param>
  public TypeAccessException(string message);

  /// <summary>Initializes a new instance of the `System.TypeAccessException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor must ensure that this string has been localized for the current system culture.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public TypeAccessException(string message, Exception inner);
}
