using System.Net.Quic;

/// <summary>Defines the various error conditions for `System.Net.Quic.QuicListener`, `System.Net.Quic.QuicConnection`, and `System.Net.Quic.QuicStream` operations.</summary>
public enum QuicError {

  /// <summary>No error.</summary>
  Success,

  /// <summary>An internal implementation error occurred.</summary>
  InternalError,

  /// <summary>The connection was aborted by the peer. This error is associated with an application-level error code.</summary>
  ConnectionAborted,

  /// <summary>The read or write direction of the stream was aborted by the peer. This error is associated with an application-level error code.</summary>
  StreamAborted,

  /// <summary>The connection timed out waiting for a response from the peer.</summary>
  ConnectionTimeout,

  /// <summary>The server refused the connection.</summary>
  ConnectionRefused,

  /// <summary>A version negotiation error occurred.</summary>
  VersionNegotiationError,

  /// <summary>The connection timed out from inactivity.</summary>
  ConnectionIdle,

  /// <summary>The operation has been aborted.</summary>
  OperationAborted,

  /// <summary>Another QUIC listener is already listening on one of the requested application protocols on the same port.</summary>
  AlpnInUse,

  /// <summary>The operation failed because a peer transport error occurred.</summary>
  TransportError,

  /// <summary>An error occurred in the user provided callback.</summary>
  CallbackError,
}
