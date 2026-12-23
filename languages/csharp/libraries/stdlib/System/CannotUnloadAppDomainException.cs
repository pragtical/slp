using System;

/// <summary>The exception that is thrown when an attempt to unload an application domain fails.</summary>
public class CannotUnloadAppDomainException : SystemException {

  /// <summary>Initializes a new instance of the `System.CannotUnloadAppDomainException` class.</summary>
  public CannotUnloadAppDomainException();

  /// <summary>Initializes a new instance of the `System.CannotUnloadAppDomainException` class with a specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error.</param>
  public CannotUnloadAppDomainException(string message);

  /// <summary>Initializes a new instance of the `System.CannotUnloadAppDomainException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public CannotUnloadAppDomainException(string message, Exception innerException);
}
