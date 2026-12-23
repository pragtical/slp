using System;

/// <summary>The exception that is thrown when a feature does not run on a particular platform.</summary>
public class PlatformNotSupportedException : NotSupportedException {

  /// <summary>Initializes a new instance of the `System.PlatformNotSupportedException` class with default properties.</summary>
  public PlatformNotSupportedException();

  /// <summary>Initializes a new instance of the `System.PlatformNotSupportedException` class with a specified error message.</summary>
  /// <param name="message">The text message that explains the reason for the exception.</param>
  public PlatformNotSupportedException(string message);

  /// <summary>Initializes a new instance of the `System.PlatformNotSupportedException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public PlatformNotSupportedException(string message, Exception inner);
}
