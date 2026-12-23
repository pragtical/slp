using System.Net.Http;

/// <summary>The exception that is thrown when an error occurs while reading the response.</summary>
public class HttpIOException : IOException {

  /// <summary>Gets the `System.Net.Http.HttpRequestError` that caused the exception.</summary>
  public HttpRequestError HttpRequestError { get; }

  /// <summary>Gets a message that describes the current exception.</summary>
  /// <returns>The error message that explains the reason for the exception, or an empty string ("").</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpIOException` class.</summary>
  /// <param name="httpRequestError">The `System.Net.Http.HttpRequestError` that caused the exception.</param>
  /// <param name="message">The message string describing the error.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public HttpIOException(HttpRequestError httpRequestError, string message = default, Exception innerException = default);
}
