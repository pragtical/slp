using System.Security.Authentication;

/// <summary>The exception that is thrown when authentication fails for an authentication stream.</summary>
public class AuthenticationException : SystemException {

  /// <summary>Initializes a new instance of the `System.Security.Authentication.AuthenticationException` class with no message.</summary>
  public AuthenticationException();

  /// <summary>Initializes a new instance of the `System.Security.Authentication.AuthenticationException` class with the specified message.</summary>
  /// <param name="message">A `System.String` that describes the authentication failure.</param>
  public AuthenticationException(string message);

  /// <summary>Initializes a new instance of the `System.Security.Authentication.AuthenticationException` class with the specified message and inner exception.</summary>
  /// <param name="message">A `System.String` that describes the authentication failure.</param>
  /// <param name="innerException">The `System.Exception` that is the cause of the current exception.</param>
  public AuthenticationException(string message, Exception innerException);
}
