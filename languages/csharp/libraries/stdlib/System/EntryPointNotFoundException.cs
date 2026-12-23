using System;

/// <summary>The exception that is thrown when an attempt to load a class fails due to the absence of an entry method.</summary>
public class EntryPointNotFoundException : TypeLoadException {

  /// <summary>Initializes a new instance of the `System.EntryPointNotFoundException` class.</summary>
  public EntryPointNotFoundException();

  /// <summary>Initializes a new instance of the `System.EntryPointNotFoundException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public EntryPointNotFoundException(string message);

  /// <summary>Initializes a new instance of the `System.EntryPointNotFoundException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public EntryPointNotFoundException(string message, Exception inner);
}
