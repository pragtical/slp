using System;

/// <summary>The exception that is thrown when an attempt to access a class member fails.</summary>
public class MemberAccessException : SystemException {

  /// <summary>Initializes a new instance of the `System.MemberAccessException` class.</summary>
  public MemberAccessException();

  /// <summary>Initializes a new instance of the `System.MemberAccessException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public MemberAccessException(string message);

  /// <summary>Initializes a new instance of the `System.MemberAccessException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public MemberAccessException(string message, Exception inner);
}
