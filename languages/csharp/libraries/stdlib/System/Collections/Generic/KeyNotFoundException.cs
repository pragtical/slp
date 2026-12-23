using System.Collections.Generic;

/// <summary>The exception that is thrown when the key specified for accessing an element in a collection does not match any key in the collection.</summary>
public class KeyNotFoundException : SystemException {

  /// <summary>Initializes a new instance of the `System.Collections.Generic.KeyNotFoundException` class using default property values.</summary>
  public KeyNotFoundException();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.KeyNotFoundException` class with the specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public KeyNotFoundException(string message);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.KeyNotFoundException` class with the specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public KeyNotFoundException(string message, Exception innerException);
}
