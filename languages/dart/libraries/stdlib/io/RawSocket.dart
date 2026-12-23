import 'dart:io';

/// A TCP connection.
///
/// A socket connection connects a local socket to a remote socket. Data, as Uint8Lists, is received by the local socket and made available by the read method, and can be sent to the remote socket through the write method.
class RawSocket implements Stream {

  /// The InternetAddress used to connect this socket.
  ///
  /// Throws a SocketException if the socket is closed.
  InternetAddress address;

  /// The number of received and non-read bytes in the socket that can be read.
  int available();

  /// Closes the socket.
  ///
  /// Returns a future that completes with this socket when the underlying connection is completely destroyed.
  Future<RawSocket> close();

  /// Creates a new socket connection to the host and port.
  ///
  /// Returns a Future that will complete with either a RawSocket once connected, or an error if the host-lookup or connection failed.
  static Future<RawSocket> connect(dynamic host, int port, { dynamic sourceAddress, int sourcePort = 0, Duration? timeout, });

  /// Reads low level information about the RawSocket.
  ///
  /// See RawSocketOption for available options.
  Uint8List getRawOption(RawSocketOption option);

  /// The port used by this socket.
  ///
  /// Throws a SocketException if the socket is closed.
  int port;

  /// Read up to `len` bytes from the socket.
  ///
  /// This function is non-blocking and will only return data if data is available. The number of bytes read can be less than `len` if fewer bytes are available for immediate reading. If no data is available `null` is returned.
  Uint8List? read([ int? len ]);

  /// Set or get, if the RawSocket should listen for RawSocketEvent.read and RawSocketEvent.readClosed events. Default is `true`.
  ///
  /// Warning: setting readEventsEnabled to `false` might prevent socket from fully closing when SocketDirection.receive and SocketDirection.send directions are shutdown independently. See shutdown for more details.
  bool readEventsEnabled;

  /// Reads a message containing up to `count` bytes from the socket.
  ///
  /// This function differs from read in that it will also return any SocketControlMessage that have been sent.
  SocketMessage? readMessage([ int? count ]);

  /// The remote InternetAddress connected to by this socket.
  ///
  /// Throws a SocketException if the socket is closed.
  InternetAddress remoteAddress;

  /// The remote port connected to by this socket.
  ///
  /// Throws a SocketException if the socket is closed.
  int remotePort;

  /// Writes socket control messages and data bytes to the socket.
  ///
  /// Writes `controlMessages` and up to `count` bytes of `data`, starting at `offset`, to the socket. If `count` is not provided, as many bytes as possible are written. Use write instead if no control messages are required to be sent.
  int sendMessage(List<SocketControlMessage> controlMessages, List<int> data, [ int offset = 0, int? count, ]);

  /// Customize the RawSocket.
  ///
  /// See SocketOption for available options.
  bool setOption(SocketOption option, bool enabled);

  /// Customizes the RawSocket.
  ///
  /// See RawSocketOption for available options.
  void setRawOption(RawSocketOption option);

  /// Shuts down the socket in the `direction`.
  ///
  /// Calling shutdown will never throw an exception and calling it several times is supported. Calling shutdown with either SocketDirection.both or SocketDirection.receive can result in a RawSocketEvent.readClosed event.
  void shutdown(SocketDirection direction);

  /// Like connect, but returns a Future that completes with a ConnectionTask that can be cancelled if the RawSocket is no longer needed.
  static Future<ConnectionTask<RawSocket>> startConnect(dynamic host, int port, { dynamic sourceAddress, int sourcePort = 0, });

  /// Writes up to `count` bytes of the buffer from `offset` buffer offset to the socket.
  ///
  /// The number of successfully written bytes is returned. This function is non-blocking and will only write data if buffer space is available in the socket. This means that the number of successfully written bytes may be less than `count` or even 0.
  int write(List<int> buffer, [ int offset = 0, int? count ]);

  /// Set or get, if the RawSocket should listen for RawSocketEvent.write events. Default is `true`. This is a one-shot listener, and writeEventsEnabled must be set to true again to receive another write event.
  bool writeEventsEnabled;

}
