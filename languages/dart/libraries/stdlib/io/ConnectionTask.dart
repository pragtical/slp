import 'dart:io';

/// A cancelable connection attempt.
///
/// Returned by the `startConnect` methods on client-side socket types `S`, `ConnectionTask<S>` allows canceling an attempt to connect to a host.
class ConnectionTask {

  /// Cancels the connection attempt.
  ///
  /// This also causes the socket `Future` to complete with a SocketException error.
  void cancel();

  /// Create a `ConnectionTask` from an existing `Future<Socket>`.
  ///
  /// You can use this method to return existing socket connections in HttpClient.connectionFactory.
  static ConnectionTask<T> fromSocket<T extends Socket>(Future<T> socket, void onCancel());

  /// A `Future` that completes with value that `S.connect()` would return unless cancel is called on this ConnectionTask.
  ///
  /// If cancel is called, the future completes with a SocketException error whose message indicates that the connection attempt was cancelled.
  Future<S> socket;

}
