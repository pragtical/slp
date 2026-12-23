using System;

/// <summary>The exception that is thrown when type-loading failures occur.</summary>
public class TypeLoadException : SystemException {

  /// <summary>Gets the error message for this exception.</summary>
  /// <returns>The error message string.</returns>
  public string Message { get; }

  /// <summary>Gets the fully qualified name of the type that causes the exception.</summary>
  /// <returns>The fully qualified type name.</returns>
  public string TypeName { get; }

  /// <summary>Initializes a new instance of the `System.TypeLoadException` class.</summary>
  public TypeLoadException();

  /// <summary>Initializes a new instance of the `System.TypeLoadException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public TypeLoadException(string message);

  /// <summary>Initializes a new instance of the `System.TypeLoadException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public TypeLoadException(string message, Exception inner);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the class name, method name, resource ID, and additional exception information.</summary>
  /// <param name="info">The object that holds the serialized object data.</param>
  /// <param name="context">The contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` object is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
