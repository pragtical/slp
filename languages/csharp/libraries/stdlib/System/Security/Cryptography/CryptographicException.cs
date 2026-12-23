using System.Security.Cryptography;

/// <summary>The exception that is thrown when an error occurs during a cryptographic operation.</summary>
public class CryptographicException : SystemException {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptographicException` class with default properties.</summary>
  public CryptographicException();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptographicException` class with the specified `HRESULT` error code.</summary>
  /// <param name="hr">The `HRESULT` error code.</param>
  public CryptographicException(int hr);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptographicException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public CryptographicException(string message);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptographicException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public CryptographicException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptographicException` class with a specified error message in the specified format.</summary>
  /// <param name="format">The format used to output the error message.</param>
  /// <param name="insert">The error message that explains the reason for the exception.</param>
  public CryptographicException(string format, string insert);
}
