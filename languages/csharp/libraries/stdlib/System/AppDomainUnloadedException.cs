using System;

/// <summary>The exception that is thrown when an attempt is made to access an unloaded application domain.</summary>
public class AppDomainUnloadedException : SystemException {

  /// <summary>Initializes a new instance of the `System.AppDomainUnloadedException` class.</summary>
  public AppDomainUnloadedException();

  /// <summary>Initializes a new instance of the `System.AppDomainUnloadedException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public AppDomainUnloadedException(string message);

  /// <summary>Initializes a new instance of the `System.AppDomainUnloadedException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message that describes the error.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public AppDomainUnloadedException(string message, Exception innerException);
}
