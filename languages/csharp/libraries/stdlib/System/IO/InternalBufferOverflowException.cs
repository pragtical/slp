using System.IO;

/// <summary>The exception thrown when the internal buffer overflows.</summary>
public class InternalBufferOverflowException : SystemException {

  /// <summary>Initializes a new default instance of the `System.IO.InternalBufferOverflowException` class.</summary>
  public InternalBufferOverflowException();

  /// <summary>Initializes a new instance of the `System.IO.InternalBufferOverflowException` class with the error message to be displayed specified.</summary>
  /// <param name="message">The message to be given for the exception.</param>
  public InternalBufferOverflowException(string message);

  /// <summary>Initializes a new instance of the `System.IO.InternalBufferOverflowException` class with the message to be displayed and the generated inner exception specified.</summary>
  /// <param name="message">The message to be given for the exception.</param>
  /// <param name="inner">The inner exception.</param>
  public InternalBufferOverflowException(string message, Exception inner);
}
