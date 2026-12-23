using System.ComponentModel;

/// <summary>Thrown when a thread on which an operation should execute no longer exists or has no message loop.</summary>
public class InvalidAsynchronousStateException : ArgumentException {

  /// <summary>Initializes a new instance of the `System.ComponentModel.InvalidAsynchronousStateException` class.</summary>
  public InvalidAsynchronousStateException();

  /// <summary>Initializes a new instance of the `System.ComponentModel.InvalidAsynchronousStateException` class with the specified detailed description.</summary>
  /// <param name="message">A detailed description of the error.</param>
  public InvalidAsynchronousStateException(string message);

  /// <summary>Initializes a new instance of the `System.ComponentModel.InvalidAsynchronousStateException` class with the specified detailed description and the specified exception.</summary>
  /// <param name="message">A detailed description of the error.</param>
  /// <param name="innerException">A reference to the inner exception that is the cause of this exception.</param>
  public InvalidAsynchronousStateException(string message, Exception innerException);
}
