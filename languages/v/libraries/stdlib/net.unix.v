// Use `import net.unix` for unix support. The module provides `close`, `connect_stream`, `listen_stream` and `shutdown`.
module unix

  // addr returns the local address of the stream
  pub fn (s StreamConn) addr() !net.Addr

  // close closes the connection
  pub fn (s StreamConn) close() !

  // peer_addr returns the address of the remote peer of the stream
  pub fn (s StreamConn) peer_addr() !net.Addr

  // read data into `buf`
  pub fn (s StreamConn) read(mut buf []u8) !int

  // read_deadline returns the current read deadline, or an error when it is unset.
  pub fn (s StreamConn) read_deadline() !time.Time

  // read_ptr attempts to write all data
  pub fn (s StreamConn) read_ptr(buf_ptr &u8, len int) !int

  // read_timeout returns the read timeout
  pub fn (s StreamConn) read_timeout() time.Duration

  // set_read_deadlien sets the read deadline
  pub fn (s StreamConn) set_read_deadline(deadline time.Time)

  // set_read_timeout sets the read timeout
  pub fn (s StreamConn) set_read_timeout(t time.Duration)

  // set_write_deadline sets the write deadline
  pub fn (s StreamConn) set_write_deadline(deadline time.Time)

  // set_write_timeout sets the write timeout
  pub fn (s StreamConn) set_write_timeout(t time.Duration)

  // str returns a string representation of connection `c`
  pub fn (s StreamConn) str() string

  // wait_for_read blocks until the socket is ready to read
  pub fn (s StreamConn) wait_for_read() !

  // wait_for_read blocks until the socket is ready to write
  pub fn (s StreamConn) wait_for_write() !

  // write blocks and attempts to write all data
  pub fn (s StreamConn) write(bytes []u8) !int

  // write_deadline returns the current write deadline, or an error when it is unset.
  pub fn (s StreamConn) write_deadline() !time.Time

  // write_ptr blocks and attempts to write all data
  pub fn (s StreamConn) write_ptr(b &u8, len int) !int

  // write_string blocks and attempts to write all data
  pub fn (s StreamConn) write_string(s string) !int

  // write_timeout returns the write timeout
  pub fn (s StreamConn) write_timeout() time.Duration

  // accept accepts blocks until a new connection occurs
  pub fn (s StreamListener) accept() !&StreamConn

  // accept_deadline returns the current accept deadline, or an error when it is unset.
  pub fn (s StreamListener) accept_deadline() !time.Time

  // accept_timeout returns the timeout until a new client is accepted
  pub fn (s StreamListener) accept_timeout() time.Duration

  // addr returns the `net.Addr` version of the listening socket's path
  pub fn (s StreamListener) addr() !net.Addr

  // close closes the listening socket and unlinks/removes the socket file
  pub fn (s StreamListener) close() !

  // set_accept_deadline sets the deadlinme until a new client is accepted
  pub fn (s StreamListener) set_accept_deadline(deadline time.Time)

  // set_accept_timeout sets the timeout until a new client is accepted
  pub fn (s StreamListener) set_accept_timeout(t time.Duration)

  // unlink removes the unix socket from the file system
  pub fn (s StreamListener) unlink() !

  // unlink_on_signal removes the socket from the filesystem when signal `signum` occurs
  pub fn (s StreamListener) unlink_on_signal(signum os.Signal) !

  // wait_for_accept blocks until a client can be accepted
  pub fn (s StreamListener) wait_for_accept() !

  // set_option_bool sets a boolean option on the socket
  pub fn (s StreamSocket) set_option_bool(opt net.SocketOption, value bool) !

  // set_option_bool sets an int option on the socket
  pub fn (s StreamSocket) set_option_int(opt net.SocketOption, value int) !

  // dial will try to create a new abstract connection to the given address.
  // It will return an error, if that is not possible.
  pub fn (s UnixDialer) dial(address string) !net.Connection

  // close a socket, given its file descriptor `handle`.
  pub fn close(handle int) !

  // connect_stream returns a SOCK_STREAM connection for an unix domain socket on `socket_path`
  pub fn connect_stream(socket_path string) !&StreamConn

  // listen_stream creates an unix domain socket at `socket_path`
  pub fn listen_stream(socket_path string, options ListenOptions) !&StreamListener

  // shutdown shutsdown a socket, given its file descriptor `handle`.
  // By default it shuts it down in both directions, both for reading
  // and for writing. You can change that using `net.shutdown(handle, how: .read)`
  // or `net.shutdown(handle, how: .write)`
  pub fn shutdown(handle int, config net.ShutdownConfig) int

  // stream_socket_from_handle returns a `StreamSocket` instance from the raw file descriptor `sockfd`
  pub fn stream_socket_from_handle(sockfd int) !&StreamSocket
  // Options for listen in `net.unix`. Pass to `unix.listen_stream()`.
  pub struct ListenOptions {
  pub:

    // Defaults to `128` when omitted from the `ListenOptions` initializer.
    backlog int
  }
  // Represents stream conn in `net.unix`. Returned by `unix.StreamListener.accept()` and `unix.connect_stream()`.
  pub struct StreamConn {
  pub:
    // Sock of `StreamConn`. Used by `close()` and `write_ptr()`.
    sock StreamSocket
  }
  // Represents stream listener in `net.unix`. Returned by `unix.listen_stream()`.
  pub struct StreamListener {
  pub:
    // Sock of `StreamListener`. Used by `accept()` and `wait_for_accept()`.
    sock StreamSocket
  }
  // Represents stream socket in `net.unix`. Returned by `unix.stream_socket_from_handle()`.
  pub struct StreamSocket {
  }

  // UnixDialer is a concrete instance of the Dialer interface,
  // for creating unix socket connections.
  pub struct UnixDialer {
  }
