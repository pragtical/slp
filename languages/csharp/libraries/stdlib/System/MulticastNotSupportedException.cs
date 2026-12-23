using System;

/// <summary>The exception that is thrown when there is an attempt to combine two delegates based on the `System.Delegate` type instead of the `System.MulticastDelegate` type. This class cannot be inherited.</summary>
public class MulticastNotSupportedException : SystemException {

  /// <summary>Initializes a new instance of the `System.MulticastNotSupportedException` class.</summary>
  public MulticastNotSupportedException();

  /// <summary>Initializes a new instance of the `System.MulticastNotSupportedException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public MulticastNotSupportedException(string message);

  /// <summary>Initializes a new instance of the `System.MulticastNotSupportedException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public MulticastNotSupportedException(string message, Exception inner);
}
