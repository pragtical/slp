use net::tcp;

// Import `net::tcp` to use these exported functions.
export namespace tcp {

  // Opens a TCP connection to the given host and port. Blocks until the
  // connection is established.
  export fn connect(addr: ip::addr, port: u16, options: connect_option...) (net::socket | net::error);

  // Binds a TCP socket to the given address.
  export fn listen(addr: ip::addr, port: u16, options: listen_option...) (net::socket | net::error);

  // Returns the remote address for a given connection, or void if none is
  // available.
  export fn peeraddr(peer: net::socket) ((ip::addr, u16) | void);

  // Accepts the next connection from a socket. Blocks until a new connection is
  // available. This is a convenience wrapper around `net::accept`.
  export fn accept(sock: net::socket, flags: net::sockflag = 0) (net::socket | net::error);

}
