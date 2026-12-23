using System.Net.Http;

/// <summary>A base class for exceptions thrown by the `System.Net.Http.HttpClient` and `System.Net.Http.HttpMessageHandler` classes.</summary>
public class HttpRequestException : Exception {

  /// <summary>Gets the `System.Net.Http.HttpRequestError` that caused the exception.</summary>
  public HttpRequestError HttpRequestError { get; }

  /// <summary>Gets the HTTP status code to be returned with the exception.</summary>
  /// <returns>An HTTP status code if the exception represents a non-successful result, otherwise `null`.</returns>
  public Nullable<HttpStatusCode> StatusCode { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpRequestException` class.</summary>
  public HttpRequestException();

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpRequestException` class with a specific message an inner exception, and an HTTP status code and an `System.Net.Http.HttpRequestException.HttpRequestError`.</summary>
  /// <param name="httpRequestError">The `System.Net.Http.HttpRequestException.HttpRequestError` that caused the exception.</param>
  /// <param name="message">A message that describes the current exception.</param>
  /// <param name="inner">The inner exception.</param>
  /// <param name="statusCode">The HTTP status code.</param>
  public HttpRequestException(HttpRequestError httpRequestError, string message = default, Exception inner = default, Nullable<HttpStatusCode> statusCode = default);

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpRequestException` class with a specific message that describes the current exception.</summary>
  /// <param name="message">A message that describes the current exception.</param>
  public HttpRequestException(string message);

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpRequestException` class with a specific message that describes the current exception and an inner exception.</summary>
  /// <param name="message">A message that describes the current exception.</param>
  /// <param name="inner">The inner exception.</param>
  public HttpRequestException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpRequestException` class with a specific message that describes the current exception, an inner exception, and an HTTP status code.</summary>
  /// <param name="message">A message that describes the current exception.</param>
  /// <param name="inner">The inner exception.</param>
  /// <param name="statusCode">The HTTP status code.</param>
  public HttpRequestException(string message, Exception inner, Nullable<HttpStatusCode> statusCode);
}
