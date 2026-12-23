use net::unix;

// Import `net::unix` to use these exported functions.
export namespace unix {

  // Opens a UNIX socket connection to the path. Blocks until the connection is
  // established.
  export fn connect(addr: addr, options: connect_option...) (net::socket | net::error);

  // Binds a UNIX socket to the given path.
  export fn listen(addr: addr, options: listen_option...) (net::socket | net::error);

  // Adds a list of file descriptors to "send" over a Unix socket with
  // `net::sendmsg` using a `net::msghdr` prepared with `net::newmsg`.
  //
  // See `allocfiles` and `recvfiles` for details on the recipient
  // (`net::recvmsg`) operation.
  export fn addfiles(buf: *net::msghdr, files: io::file...) (void | nomem);

  // Prepares a buffer in which to store file descriptors received from a call to
  // `net::recvmsg` over a Unix socket. One must call allocfiles prior to
  // calling `net::recvmsg` to prepare this buffer, then use `recvfiles` to
  // extract `io::file` handles from the buffer after the message is received.
  //
  // This function concerns receiving files, see `addfiles` for information
  // about sending files.
  export fn allocfiles(buf: *net::msghdr, nfile: size) (void | nomem);

  // Receives files from a control message which was previously prepared with
  // `allocfiles`.
  export fn recvfiles(buf: *net::msghdr, nfile: size) ( []io::file | net::controlerror );

  // Returns the number of file descriptors in the first SCM_RIGHTS control
  // message in a header. Must be called on a header previously populated by
  // `net::recvmsg`.
  // Returns an error if the control data is invalid or was truncated.
  export fn countfiles(mhdr: *net::msghdr) (size | net::controlerror);

  // Accepts the next connection from a socket. Blocks until a new connection is
  // available. This is a convenience wrapper around `net::accept`.
  export fn accept(sock: net::socket, flags: net::sockflag = 0) (net::socket | net::error);

  // A thin wrapper around socketpair(2) that presumes `sys::AF_UNIX` for the
  // domain and returns an unnamed pair of sockets of type `sys::SOCK_STREAM`.
  export fn socketpair(flags: net::sockflag = 0) ((net::socket, net::socket) | net::error);

}
