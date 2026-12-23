using System.Security.Cryptography;

/// <summary>The exception that is thrown when an unexpected operation occurs during a cryptographic operation.</summary>
public class CryptographicUnexpectedOperationException : CryptographicException {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptographicUnexpectedOperationException` class with default properties.</summary>
  public CryptographicUnexpectedOperationException();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptographicUnexpectedOperationException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public CryptographicUnexpectedOperationException(string message);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptographicUnexpectedOperationException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public CryptographicUnexpectedOperationException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptographicUnexpectedOperationException` class with a specified error message in the specified format.</summary>
  /// <param name="format">The format used to output the error message.</param>
  /// <param name="insert">The error message that explains the reason for the exception.</param>
  public CryptographicUnexpectedOperationException(string format, string insert);
}
