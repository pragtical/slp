using System.Net.Http;

/// <summary>Defines error categories representing the reason for `System.Net.Http.HttpRequestException` or `System.Net.Http.HttpIOException`.</summary>
public enum HttpRequestError {

  /// <summary>A generic or unknown error occurred.</summary>
  Unknown,

  /// <summary>The DNS name resolution failed.</summary>
  NameResolutionError,

  /// <summary>A transport-level failure occurred while connecting to the remote endpoint.</summary>
  ConnectionError,

  /// <summary>An error occurred during the TLS handshake.</summary>
  SecureConnectionError,

  /// <summary>An HTTP/2 or HTTP/3 protocol error occurred.</summary>
  HttpProtocolError,

  /// <summary>Extended CONNECT for WebSockets over HTTP/2 is not supported by the peer.</summary>
  ExtendedConnectNotSupported,

  /// <summary>Cannot negotiate the HTTP version requested.</summary>
  VersionNegotiationError,

  /// <summary>The authentication failed.</summary>
  UserAuthenticationError,

  /// <summary>An error occurred while establishing a connection to the proxy tunnel.</summary>
  ProxyTunnelError,

  /// <summary>An invalid or malformed response has been received.</summary>
  InvalidResponse,

  /// <summary>The response ended prematurely.</summary>
  ResponseEnded,

  /// <summary>The response exceeded a pre-configured limit such as `System.Net.Http.HttpClient.MaxResponseContentBufferSize` or `System.Net.Http.HttpClientHandler.MaxResponseHeadersLength`.</summary>
  ConfigurationLimitExceeded,
}
