using System.Runtime.CompilerServices;

/// <summary>Indicates that a switch expression that was non-exhaustive failed to match its input at runtime. The exception optionally contains an object representing the unmatched value.</summary>
public class SwitchExpressionException : InvalidOperationException {

  /// <summary>Gets the exception message.</summary>
  /// <returns>The complete message string.</returns>
  public string Message { get; }

  /// <summary>Gets the unmatched value associated with the exception.</summary>
  /// <returns>The unmatched value causing the exception.</returns>
  public object UnmatchedValue { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.SwitchExpressionException` class.</summary>
  public SwitchExpressionException();

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.SwitchExpressionException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public SwitchExpressionException(Exception innerException);

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.SwitchExpressionException` class with an unmatched switch value.</summary>
  /// <param name="unmatchedValue">The switch value that does not match any switch cases.</param>
  public SwitchExpressionException(object unmatchedValue);

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.SwitchExpressionException` class with the specified message.</summary>
  /// <param name="message">The message to display to the end user.</param>
  public SwitchExpressionException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.SwitchExpressionException` class with the specified detailed description and the specified exception.</summary>
  /// <param name="message">The message to display to the end user.</param>
  /// <param name="innerException">A reference to the inner exception that is the cause of this exception.</param>
  public SwitchExpressionException(string message, Exception innerException);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` with the parameter name and additional exception information.</summary>
  /// <param name="info">Stores the data that was being used to serialize or deserialize the object that the `System.ComponentModel.Design.Serialization.CodeDomSerializer` was serializing or deserializing.</param>
  /// <param name="context">Describes the source and destination of the stream that generated the exception, as well as a means for serialization to retain that context and an additional caller-defined context.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
