using System.Security;

/// <summary>The exception that is thrown when a security error is detected.</summary>
public class SecurityException : SystemException {

  /// <summary>Gets or sets the demanded security permission, permission set, or permission set collection that failed.</summary>
  /// <returns>A permission, permission set, or permission set collection object.</returns>
  public object Demanded { get; set; }

  /// <summary>Gets or sets the denied security permission, permission set, or permission set collection that caused a demand to fail.</summary>
  /// <returns>A permission, permission set, or permission set collection object.</returns>
  public object DenySetInstance { get; set; }

  /// <summary>Gets or sets information about the failed assembly.</summary>
  /// <returns>An `System.Reflection.AssemblyName` that identifies the failed assembly.</returns>
  public AssemblyName FailedAssemblyInfo { get; set; }

  /// <summary>Gets or sets the granted permission set of the assembly that caused the `System.Security.SecurityException`.</summary>
  /// <returns>The XML representation of the granted set of the assembly.</returns>
  public string GrantedSet { get; set; }

  /// <summary>Gets or sets the information about the method associated with the exception.</summary>
  /// <returns>A `System.Reflection.MethodInfo` object describing the method.</returns>
  public MethodInfo Method { get; set; }

  /// <summary>Gets or sets the state of the permission that threw the exception.</summary>
  /// <returns>The state of the permission at the time the exception was thrown.</returns>
  public string PermissionState { get; set; }

  /// <summary>Gets or sets the type of the permission that failed.</summary>
  /// <returns>The type of the permission that failed.</returns>
  public Type PermissionType { get; set; }

  /// <summary>Gets or sets the permission, permission set, or permission set collection that is part of the permit-only stack frame that caused a security check to fail.</summary>
  /// <returns>A permission, permission set, or permission set collection object.</returns>
  public object PermitOnlySetInstance { get; set; }

  /// <summary>Gets or sets the refused permission set of the assembly that caused the `System.Security.SecurityException`.</summary>
  /// <returns>The XML representation of the refused permission set of the assembly.</returns>
  public string RefusedSet { get; set; }

  /// <summary>Gets or sets the URL of the assembly that caused the exception.</summary>
  /// <returns>A URL that identifies the location of the assembly.</returns>
  public string Url { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.SecurityException` class with default properties.</summary>
  public SecurityException();

  /// <summary>Initializes a new instance of the `System.Security.SecurityException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public SecurityException(string message);

  /// <summary>Initializes a new instance of the `System.Security.SecurityException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public SecurityException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.Security.SecurityException` class with a specified error message and the permission type that caused the exception to be thrown.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="type">The type of the permission that caused the exception to be thrown.</param>
  public SecurityException(string message, Type type);

  /// <summary>Initializes a new instance of the `System.Security.SecurityException` class with a specified error message, the permission type that caused the exception to be thrown, and the permission state.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="type">The type of the permission that caused the exception to be thrown.</param>
  /// <param name="state">The state of the permission that caused the exception to be thrown.</param>
  public SecurityException(string message, Type type, string state);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` with information about the `System.Security.SecurityException`.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` that holds the serialized object data about the exception being thrown.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` that contains contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` parameter is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Returns a representation of the current `System.Security.SecurityException`.</summary>
  /// <returns>A string representation of the current `System.Security.SecurityException`.</returns>
  public string ToString();
}
