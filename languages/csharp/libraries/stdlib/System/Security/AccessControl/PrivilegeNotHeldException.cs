using System.Security.AccessControl;

/// <summary>The exception that is thrown when a method in the `System.Security.AccessControl` namespace attempts to enable a privilege that it does not have.</summary>
public class PrivilegeNotHeldException : UnauthorizedAccessException {

  /// <summary>Gets the name of the privilege that is not enabled.</summary>
  /// <returns>The name of the privilege that the method failed to enable.</returns>
  public string PrivilegeName { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.PrivilegeNotHeldException` class.</summary>
  public PrivilegeNotHeldException();

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.PrivilegeNotHeldException` class by using the specified privilege.</summary>
  /// <param name="privilege">The privilege that is not enabled.</param>
  public PrivilegeNotHeldException(string privilege);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.PrivilegeNotHeldException` class by using the specified exception.</summary>
  /// <param name="privilege">The privilege that is not enabled.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public PrivilegeNotHeldException(string privilege, Exception inner);

  /// <summary>Sets the `info` parameter with information about the exception.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` that holds the serialized object data about the exception being thrown.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` that contains contextual information about the source or destination.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
