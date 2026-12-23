using System;

/// <summary>The exception that is thrown when an operation is performed on a disposed object.</summary>
public class ObjectDisposedException : InvalidOperationException {

  /// <summary>Gets the message that describes the error.</summary>
  /// <returns>A string that describes the error.</returns>
  public string Message { get; }

  /// <summary>Gets the name of the disposed object.</summary>
  /// <returns>A string containing the name of the disposed object.</returns>
  public string ObjectName { get; }

  /// <summary>Initializes a new instance of the `System.ObjectDisposedException` class with a string containing the name of the disposed object.</summary>
  /// <param name="objectName">A string containing the name of the disposed object.</param>
  public ObjectDisposedException(string objectName);

  /// <summary>Initializes a new instance of the `System.ObjectDisposedException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If `innerException` is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public ObjectDisposedException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.ObjectDisposedException` class with the specified object name and message.</summary>
  /// <param name="objectName">The name of the disposed object.</param>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public ObjectDisposedException(string objectName, string message);

  /// <summary>Retrieves the `System.Runtime.Serialization.SerializationInfo` object with the parameter name and additional exception information.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` that holds the serialized object data about the exception being thrown.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` that contains contextual information about the source or destination.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Throws an `System.ObjectDisposedException` if the specified `condition` is `true`.</summary>
  /// <param name="condition">The condition to evaluate.</param>
  /// <param name="instance">The object whose type's full name should be included in any resulting `System.ObjectDisposedException`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `condition` is `true`.</exception>
  public static void ThrowIf(bool condition, object instance);

  /// <summary>Throws an `System.ObjectDisposedException` if the specified `condition` is `true`.</summary>
  /// <param name="condition">The condition to evaluate.</param>
  /// <param name="type">The type whose full name should be included in any resulting `System.ObjectDisposedException`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `condition` is `true`.</exception>
  public static void ThrowIf(bool condition, Type type);
}
