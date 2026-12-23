import 'dart:io';

/// Summary statistics about an HttpServers current socket connections.
class HttpConnectionsInfo {

  /// Declared by `dart:io`. Use `HttpConnectionsInfo();` on `HttpConnectionsInfo`.
  HttpConnectionsInfo();

  /// Number of active connections where actual request/response processing is active.
  int active;

  /// Number of connections which are preparing to close.
  ///
  /// Note: These connections are also part of the active count as they might still be sending data to the client before finally closing.
  int closing;

  /// Number of idle connections held by clients as persistent connections.
  int idle;

  /// Total number of socket connections.
  int total;

}
