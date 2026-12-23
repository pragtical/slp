using System;

/// <summary>The exception that is thrown when there is an attempt to dynamically access a class member that does not exist or that is not declared as public. If a member in a class library has been removed or renamed, recompile any assemblies that reference that library.</summary>
public class MissingMemberException : MemberAccessException {

  /// <summary>Gets the text string showing the class name, the member name, and the signature of the missing member.</summary>
  /// <returns>The error message string.</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.MissingMemberException` class.</summary>
  public MissingMemberException();

  /// <summary>Initializes a new instance of the `System.MissingMemberException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public MissingMemberException(string message);

  /// <summary>Initializes a new instance of the `System.MissingMemberException` class with a specified error message and a reference to the inner exception that is the root cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">An instance of `System.Exception` that is the cause of the current `Exception`. If `inner` is not a null reference (`Nothing` in Visual Basic), then the current `Exception` is raised in a catch block handling `inner`.</param>
  public MissingMemberException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.MissingMemberException` class with the specified class name and member name.</summary>
  /// <param name="className">The name of the class in which access to a nonexistent member was attempted.</param>
  /// <param name="memberName">The name of the member that cannot be accessed.</param>
  public MissingMemberException(string className, string memberName);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the class name, the member name, the signature of the missing member, and additional exception information.</summary>
  /// <param name="info">The object that holds the serialized object data.</param>
  /// <param name="context">The contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` object is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
