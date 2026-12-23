import 'dart:io';

/// A TCP connection between two sockets.
///
/// A socket connection connects a local socket to a remote socket. Data, as Uint8Lists, is received by the local socket, made available by the Stream interface of this class, and can be sent to the remote socket through the IOSink interface of this class.
class Socket implements Stream, IOSink {

  /// Unsupported operation on sockets.
  ///
  /// This method, which is inherited from IOSink, is not supported on sockets, and must not be called. Sockets have no way to report errors, so any error passed in to a socket using addError would be lost.
  void addError(Object error, [ StackTrace? stackTrace ]);

  /// The InternetAddress used to connect this socket.
  ///
  /// Throws a SocketException if the socket is closed.
  InternetAddress address;

  /// Close the target consumer.
  ///
  /// NOTE: Writes to the IOSink may be buffered, and may not be flushed by a call to `close()`. To flush all buffered writes, call `flush()` before calling `close()`.
  Future close();

  /// Creates a new socket connection to the host and port and returns a Future that will complete with either a Socket once connected or an error if the host-lookup or connection failed.
  ///
  /// `host` can either be a String or an InternetAddress. If `host` is a String, connect will perform a InternetAddress.lookup and try all returned InternetAddresses, until connected. Unless a connection was established, the error from the first failing connection is returned.
  static Future<Socket> connect(dynamic host, int port, { dynamic sourceAddress, int sourcePort = 0, Duration? timeout, });

  /// Destroys the socket in both directions.
  ///
  /// Calling destroy will make the send a close event on the stream and will no longer react on data being piped to it.
  void destroy();

  /// A future that will complete when the consumer closes, or when an error occurs.
  ///
  /// This future is identical to the future returned by close.
  Future done;

  /// Reads low level information about the RawSocket.
  ///
  /// See RawSocketOption for available options.
  Uint8List getRawOption(RawSocketOption option);

  /// The port used by this socket.
  ///
  /// Throws a SocketException if the socket is closed. The port is 0 if the socket is a Unix domain socket.
  int port;

  /// The remote InternetAddress connected to by this socket.
  ///
  /// Throws a SocketException if the socket is closed.
  InternetAddress remoteAddress;

  /// The remote port connected to by this socket.
  ///
  /// Throws a SocketException if the socket is closed. The port is 0 if the socket is a Unix domain socket.
  int remotePort;

  /// Customizes the RawSocket.
  ///
  /// See SocketOption for available options.
  bool setOption(SocketOption option, bool enabled);

  /// Customizes the RawSocket.
  ///
  /// See RawSocketOption for available options.
  void setRawOption(RawSocketOption option);

  /// Like connect, but returns a Future that completes with a ConnectionTask that can be cancelled if the Socket is no longer needed.
  static Future<ConnectionTask<Socket>> startConnect(dynamic host, int port, { dynamic sourceAddress, int sourcePort = 0, });

}
