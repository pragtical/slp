/// A network socket. Check connection status and close it when done. Available when the
/// host registers this SDK add-on.
class socket {
  /// Starts listening to incoming connections on the requested port. Returns a negative value
  /// if the action failed, e.g. if the port is already in use.
  int listen(uint16 port);

  /// Closes the socket if it is open. Returns a negative value if the action failed, e.g. if
  /// the socket wasn't open to begin with.
  int close();

  /// This method can be used on sockets that are listening for incoming connections. If a
  /// client is trying to connect the method will return a new socket object with the
  /// connection established. If timeout is given as zero, the function will return
  /// immediately if there is no incoming connection, otherwise it will wait for as long as
  /// the given timeout before returning if no connection comes. The timeout is given in
  /// microseconds. Returns a new socket object if a connection could be established, or null
  /// if no connection was established.
  socket@ accept(int64 timeout = 0);

  /// Connect to a remote socket at the given ip address and port. The ip address is
  /// represented as a 32bit unsigned integer, e.g. ip address 127.0.0.1 is given as
  /// (127<<24)|(0<<16)|(0<<8)|(1), or simply as 0x7F000001. Returns a negative value if the
  /// action failed, e.g. no connection could be established.
  int connect(uint ipv4address, uint16 port);

  /// Sends data over an already established connection. Returns the number of bytes that was
  /// sent, or a negative value if the action failed.
  int send(const string &in data);

  /// Receives data that was sent over the connection. If timeout is given as zero, the
  /// function will return immediately if there is no incoming data, otherwise it will wait
  /// for as long as the given timeout before returning if no data comes. The timeout is given
  /// in microseconds. Returns a string with the bytes that was received.
  string receive(int64 timeout = 0);

  /// Returns true if the socket is active, i.e. either listening or is connected.
  bool isActive();
}
