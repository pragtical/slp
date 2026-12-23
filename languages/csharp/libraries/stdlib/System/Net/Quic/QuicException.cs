using System.Net.Quic;

/// <summary>The exception that is thrown when a QUIC error occurs.</summary>
public class QuicException : IOException {

  /// <summary>Gets the application protocol error code associated with the error.</summary>
  public Nullable<long> ApplicationErrorCode { get; }

  /// <summary>Gets the error that's associated with this exception.</summary>
  public QuicError QuicError { get; }

  /// <summary>The transport protocol error code associated with the error.</summary>
  public Nullable<long> TransportErrorCode { get; }

  /// <summary>Initializes a new instance of the `System.Net.Quic.QuicException` class.</summary>
  /// <param name="error">The error associated with the exception.</param>
  /// <param name="applicationErrorCode">The application protocol error code associated with the error.</param>
  /// <param name="message">The message for the exception.</param>
  public QuicException(QuicError error, Nullable<long> applicationErrorCode, string message);
}
