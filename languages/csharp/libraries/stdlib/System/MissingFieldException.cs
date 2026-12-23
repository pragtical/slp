using System;

/// <summary>The exception that is thrown when there is an attempt to dynamically access a field that does not exist. If a field in a class library has been removed or renamed, recompile any assemblies that reference that library.</summary>
public class MissingFieldException : MissingMemberException {

  /// <summary>Gets the text string showing the signature of the missing field, the class name, and the field name. This property is read-only.</summary>
  /// <returns>The error message string.</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.MissingFieldException` class.</summary>
  public MissingFieldException();

  /// <summary>Initializes a new instance of the `System.MissingFieldException` class with a specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error.</param>
  public MissingFieldException(string message);

  /// <summary>Initializes a new instance of the `System.MissingFieldException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public MissingFieldException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.MissingFieldException` class with the specified class name and field name.</summary>
  /// <param name="className">The name of the class in which access to a nonexistent field was attempted.</param>
  /// <param name="fieldName">The name of the field that cannot be accessed.</param>
  public MissingFieldException(string className, string fieldName);
}
