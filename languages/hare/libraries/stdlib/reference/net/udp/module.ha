use net::udp;

// Import `net::udp` to use these exported functions.
export namespace udp {

  // Creates a UDP socket and sets the default destination to the given address.
  export fn connect(dest: ip::addr, port: u16, options: connect_option...) (net::socket | net::error);

  // Creates a UDP socket bound to an interface.
  export fn listen(addr: ip::addr, port: u16, options: listen_option...) (net::socket | net::error);

  // Sends a UDP packet to a `connect`ed UDP socket.
  export fn send(sock: net::socket, buf: []u8) (size | net::error);

  // Sends a UDP packet using this socket.
  export fn sendto(sock: net::socket, buf: []u8, dest: ip::addr, port: u16) (size | net::error);

  // Receives a UDP packet from a `connect`ed UDP socket.
  export fn recv(sock: net::socket, buf: []u8) (size | net::error);

  // Receives a UDP packet from a bound socket.
  export fn recvfrom(sock: net::socket, buf: []u8, src: nullable *ip::addr, port: nullable *u16) (size | net::error);

}
