using System.Security;

/// <summary>The exception that is thrown when the security policy requires code to be type safe and the verification process is unable to verify that the code is type safe.</summary>
public class VerificationException : SystemException {

  /// <summary>Initializes a new instance of the `System.Security.VerificationException` class with default properties.</summary>
  public VerificationException();

  /// <summary>Initializes a new instance of the `System.Security.VerificationException` class with an explanatory message.</summary>
  /// <param name="message">A message indicating the reason the exception occurred.</param>
  public VerificationException(string message);

  /// <summary>Initializes a new instance of the `System.Security.VerificationException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public VerificationException(string message, Exception innerException);
}
