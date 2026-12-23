using System.Security.Authentication;

/// <summary>The exception that is thrown when authentication fails for an authentication stream and cannot be retried.</summary>
public class InvalidCredentialException : AuthenticationException {

  /// <summary>Initializes a new instance of the `System.Security.Authentication.InvalidCredentialException` class with no message.</summary>
  public InvalidCredentialException();

  /// <summary>Initializes a new instance of the `System.Security.Authentication.InvalidCredentialException` class with the specified message.</summary>
  /// <param name="message">A `System.String` that describes the authentication failure.</param>
  public InvalidCredentialException(string message);

  /// <summary>Initializes a new instance of the `System.Security.Authentication.InvalidCredentialException` class with the specified message and inner exception.</summary>
  /// <param name="message">A `System.String` that describes the authentication failure.</param>
  /// <param name="innerException">The `System.Exception` that is the cause of the current exception.</param>
  public InvalidCredentialException(string message, Exception innerException);
}
