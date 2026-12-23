// `net` provides networking functions. It is mostly a wrapper to BSD sockets, so you can listen on a port, connect to remote TCP/UDP services, and communicate with them.
module net
  // C constant used by `net`. Refer to the named constant so the value follows the selected target.
  pub const C
  // Err connect failed in `net`, defined as `error_with_code('net: connect failed', errors_base + 7)`.
  pub const err_connect_failed
  // Err connect timed out in `net`, defined as `error_with_code('net: connect timed out', errors_base + 8)`.
  pub const err_connect_timed_out
  // Err connection refused in `net`, defined as `error_with_code('net: connection refused', errors_base + 10)`.
  pub const err_connection_refused
  // Err new socket failed constant used by `net`. Refer to the named constant so the value follows the selected target.
  pub const err_new_socket_failed
  // Err no UDP remote in `net`, defined as `error_with_code('net: no udp remote', errors_base + 6)`.
  pub const err_no_udp_remote
  // Err option not settable constant used by `net`. Refer to the named constant so the value follows the selected target.
  pub const err_option_not_settable
  // Err option wrong type constant used by `net`. Refer to the named constant so the value follows the selected target.
  pub const err_option_wrong_type
  // Err port out of range in `net`, defined as `error_with_code('net: port out of range', errors_base + 5)`.
  pub const err_port_out_of_range
  // Err timed out in `net`, defined as `error_with_code('net: op timed out', errors_base + 9)`.
  pub const err_timed_out
  // Err timed out code in `net`, defined as `errors_base + 9`.
  pub const err_timed_out_code

  // on windows, is also wsaewouldblock
  pub const error_eagain
  // Error einprogress in `net`, defined as `int(C.EINPROGRESS)`.
  pub const error_einprogress
  // Error eintr in `net`, defined as `int(C.EINTR)`.
  pub const error_eintr
  // Error ewouldblock in `net`, defined as `int(C.EWOULDBLOCK)`.
  pub const error_ewouldblock

  // Well defined errors that are returned from socket functions
  pub const errors_base

  // Constants that windows needs
  pub const fionbio

  // infinite_timeout disables the relative socket timeout, like no_timeout.
  // An explicit deadline still applies.
  pub const infinite_timeout

  // Use `net.msg_dontwait` for the declared value `0`.
  pub const msg_dontwait

  // Use `net.msg_nosignal` for the declared value `0`.
  pub const msg_nosignal

  // no_timeout disables the relative socket timeout. An explicit deadline still applies;
  // with no deadline, socket waits block until ready or an error occurs.
  pub const no_timeout
  // Opts bool constant used by `net`. Refer to the named constant so the value follows the selected target.
  pub const opts_bool
  // Opts can set constant used by `net`. Refer to the named constant so the value follows the selected target.
  pub const opts_can_set
  // Opts int constant used by `net`. Refer to the named constant so the value follows the selected target.
  pub const opts_int
  // TCP default read timeout in `net`, defined as `30 * time.second`.
  pub const tcp_default_read_timeout
  // TCP default write timeout in `net`, defined as `30 * time.second`.
  pub const tcp_default_write_timeout

  // AddrFamily are the available address families
  pub enum AddrFamily

  // Protocol specifies the IP protocol to use with raw sockets.
  pub enum Protocol

  // ShutdownDirection is used by `net.shutdown`, for specifying the direction for which the
  // communication will be cut.
  pub enum ShutdownDirection
  // Select one of the socket option alternatives in `net`. Pass to `net.RawSocket.set_option_bool()` and `net.RawSocket.set_option_int()`.
  pub enum SocketOption

  // SocketType are the available sockets
  pub enum SocketType

  // WsaError is the subset of Windows socket errors needed for cross C generation.
  pub enum WsaError

  // family returns the family/kind of the given address `a`
  pub fn (s Addr) family() AddrFamily

  // len returns the length in bytes of the address `a`, depending on its family
  pub fn (s Addr) len() u32

  // port returns the ip or ip6 port of the given address `a`
  pub fn (s Addr) port() !u16

  // str returns a string representation of the address `a`
  pub fn (s Addr) str() string

  // broadcast returns the directed-broadcast literal (network | ~mask).
  pub fn (s IPNet) broadcast() string

  // contains reports whether the dotted-quad ip lies in the block.
  // Malformed input is simply not contained.
  pub fn (s IPNet) contains(ip string) bool

  // network returns the network address literal.
  pub fn (s IPNet) network() string

  // size returns the number of addresses in the block (2 for /31, 1 for /32).
  pub fn (s IPNet) size() u64

  // str returns a string representation of `a`
  pub fn (s Ip) str() string

  // str returns a string representation of `a`. The IPv6 portion is
  // rendered per RFC 5952 by canonical_ipv6_from_bytes (pure V), instead
  // of libc's inet_ntop, which historically emits the deprecated
  // IPv4-compatible mixed form (`::a.b.c.d`) for any address with the
  // upper 96 bits zero.
  //
  // A non-zero `scope_id` is appended as an RFC 4007 zone identifier, as in
  // `[fe80::1%3]:8080`. Without it, link-local peers reached over different
  // interfaces are indistinguishable, and the address cannot be dialled back:
  // a link-local address only identifies a host together with its zone. The
  // zone is the numeric interface index the kernel reported, which is what
  // `getaddrinfo` (and so `net.dial_tcp`/`split_address`) accepts here, since
  // V does not wrap `if_indextoname` to map it to a name.
  //
  // scope_id is zero for every global and loopback address, so ordinary IPv6
  // addresses render exactly as before.
  pub fn (s Ip6) str() string

  // addr returns the local address of the socket.
  pub fn (s RawConn) addr() !Addr

  // close closes the raw socket connection.
  pub fn (s RawConn) close() !

  // protocol returns the protocol used by this socket.
  pub fn (s RawConn) protocol() Protocol

  // read reads from the socket into `buf`, returning the number of bytes read and the source `Addr`.
  pub fn (s RawConn) read(mut buf []u8) !(int, Addr)

  // read_deadline returns the current read deadline, or an error when it is unset.
  pub fn (s RawConn) read_deadline() !time.Time

  // read_ptr reads from the socket into `buf_ptr` up to `len` bytes,
  // returning the number of bytes read and the source `Addr`.
  pub fn (s RawConn) read_ptr(buf_ptr &u8, len int) !(int, Addr)

  // read_timeout returns the current read timeout duration.
  pub fn (s RawConn) read_timeout() time.Duration

  // set_read_deadline sets the read deadline.
  pub fn (s RawConn) set_read_deadline(deadline time.Time)

  // set_read_timeout sets the read timeout duration.
  pub fn (s RawConn) set_read_timeout(t time.Duration)

  // set_remote sets the remote address for write operations.
  pub fn (s RawConn) set_remote(addr Addr)

  // set_write_deadline sets the write deadline.
  pub fn (s RawConn) set_write_deadline(deadline time.Time)

  // set_write_timeout sets the write timeout duration.
  pub fn (s RawConn) set_write_timeout(t time.Duration)

  // str returns a string representation of the RawConn.
  pub fn (s RawConn) str() string

  // wait_for_read waits for a read operation to be available.
  pub fn (s RawConn) wait_for_read() !

  // wait_for_write waits for a write operation to be available.
  pub fn (s RawConn) wait_for_write() !

  // write writes `buf` to the connected remote address.
  pub fn (s RawConn) write(buf []u8) !int

  // write_deadline returns the current write deadline, or an error when it is unset.
  pub fn (s RawConn) write_deadline() !time.Time

  // write_ptr writes data from `b` of length `len` to the connected remote address.
  pub fn (s RawConn) write_ptr(b &u8, len int) !int

  // write_string writes string `s` to the connected remote address.
  pub fn (s RawConn) write_string(s string) !int

  // write_timeout returns the current write timeout duration.
  pub fn (s RawConn) write_timeout() time.Duration

  // write_to writes `buf` to the specified `addr`.
  pub fn (s RawConn) write_to(addr Addr, buf []u8) !int

  // write_to_ptr writes data from `b` of length `len` to the specified `addr`.
  pub fn (s RawConn) write_to_ptr(addr Addr, b &u8, len int) !int

  // write_to_string writes string `s` to the specified `addr`.
  pub fn (s RawConn) write_to_string(addr Addr, s string) !int

  // close shuts down and closes the socket.
  pub fn (s RawSocket) close() !

  // remote returns the remote `Addr` of the socket or `none` if not set.
  pub fn (s RawSocket) remote() ?Addr

  // select waits for no more than `timeout` for the IO operation, defined by `test`, to be available.
  pub fn (s RawSocket) select(test Select, timeout time.Duration) !bool

  // set_ip_header_included enables or disables the IP_HDRINCL option.
  // When enabled, the user must provide the complete IP header.
  pub fn (s RawSocket) set_ip_header_included(on bool) !

  // set_option_bool sets a boolean socket option.
  pub fn (s RawSocket) set_option_bool(opt SocketOption, value bool) !

  // set_option_int sets an integer socket option.
  pub fn (s RawSocket) set_option_int(opt SocketOption, value int) !

  // address gets the address of a socket
  pub fn (s Socket) address() !Addr

  // dial will try to create a new abstract connection to the given address.
  // It will return an error, if that is not possible.
  pub fn (s TCPDialer) dial(address string) !Connection
  // Address using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s TcpConn) addr() !Addr

  // close closes the tcp connection
  pub fn (s TcpConn) close() !

  // get_blocking returns whether the connection is in a blocking state,
  // that is calls to .read_line, C.recv etc will block till there is new
  // data arrived, instead of returning immediately.
  pub fn (s TcpConn) get_blocking() bool

  // peer_addr retrieves the ip address and port number used by the peer
  pub fn (s TcpConn) peer_addr() !Addr

  // peer_ip retrieves the ip address used by the peer, and returns it as a string
  pub fn (s TcpConn) peer_ip() !string

  // read reads data from the tcp connection into the mutable buffer `buf`.
  // The number of bytes read is limited to the length of the buffer `buf.len`.
  // The returned value is the number of read bytes (between 0 and `buf.len`).
  pub fn (s TcpConn) read(mut buf []u8) !int

  // read_deadline returns the current read deadline, or an error when it is unset.
  pub fn (s TcpConn) read_deadline() !time.Time

  // read_line is a *simple*, *non customizable*, blocking line reader.
  // It will return a line, ending with LF, or just '', on EOF.
  // Note: if you want more control over the buffer, please use a buffered IO
  // reader instead: `io.new_buffered_reader({reader: io.make_reader(con)})`
  pub fn (s TcpConn) read_line() string

  // read_line_max is a *simple*, *non customizable*, blocking line reader.
  // It will return a line, ending with LF, '' on EOF.
  // It stops reading, when the result line length exceeds max_line_len.
  pub fn (s TcpConn) read_line_max(max_line_len int) string

  // read_ptr reads data from the tcp connection to the given buffer. It reads at most `len` bytes.
  // It returns the number of actually read bytes, which can vary between 0 to `len`.
  pub fn (s TcpConn) read_ptr(buf_ptr &u8, len int) !int
  // Read timeout using the `net` API. Use `TcpConn.read_timeout` with the TCP conn state.
  pub fn (s TcpConn) read_timeout() time.Duration

  // set_blocking will change the state of the connection to either blocking,
  // when state is true, or non blocking (false).
  // The default for `net` tcp connections is the blocking mode.
  // Calling .read_line will set the connection to blocking mode.
  // In general, changing the blocking mode after a successful connection may cause unexpected surprises,
  // so this function is not recommended to be called anywhere but for this file.
  pub fn (s TcpConn) set_blocking(state bool) !
  // Change the read deadline for `TcpConn`.
  pub fn (s TcpConn) set_read_deadline(deadline time.Time)

  // set_read_timeout sets the timeout used by subsequent reads.
  // On POSIX sockets, blocking recv enforces it directly when the socket option is available.
  pub fn (s TcpConn) set_read_timeout(t time.Duration)

  // set_sock initialises the c.sock field. It should be called after `.accept_only()!`.
  // Note: just use `.accept()!`. In most cases it is simpler, and calls `.set_sock()!` for you.
  pub fn (s TcpConn) set_sock() !
  // Change the write deadline for `TcpConn`.
  pub fn (s TcpConn) set_write_deadline(deadline time.Time)
  // Change the write timeout for `TcpConn`.
  pub fn (s TcpConn) set_write_timeout(t time.Duration)
  // Return a printable representation of the value, as used by string interpolation.
  pub fn (s TcpConn) str() string
  // Wait for read using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s TcpConn) wait_for_read() !
  // Wait for write using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s TcpConn) wait_for_write() !

  // write blocks and attempts to write all data
  pub fn (s TcpConn) write(bytes []u8) !int

  // write_deadline returns the current write deadline, or an error when it is unset.
  pub fn (s TcpConn) write_deadline() !time.Time

  // write_ptr blocks and attempts to write all data
  pub fn (s TcpConn) write_ptr(b &u8, len int) !int

  // write_string blocks and attempts to write all data
  pub fn (s TcpConn) write_string(s string) !int
  // Write timeout using the `net` API. Use `TcpConn.write_timeout` with the TCP conn state.
  pub fn (s TcpConn) write_timeout() time.Duration

  // accept a tcp connection from an external source to the listener `l`.
  pub fn (s TcpListener) accept() !&TcpConn

  // accept_deadline returns the current accept deadline, or an error when it is unset.
  pub fn (s TcpListener) accept_deadline() !time.Time

  // accept_only accepts a tcp connection from an external source to the listener `l`.
  // Unlike `accept`, `accept_only` *will not call* `.set_sock()!` on the result,
  // and is thus faster.
  //
  // Note: you *need* to call `.set_sock()!` manually, before using the
  // connection after calling `.accept_only()!`, but that does not have to happen
  // in the same thread that called `.accept_only()!`.
  // The intention of this API, is to have a more efficient way to accept
  // connections, that are later processed by a thread pool, while the main
  // thread remains active, so that it can accept other connections.
  // See also vlib/veb/veb.v .
  //
  // If you do not need that, just call `.accept()!` instead, which will call
  // `.set_sock()!` for you.
  pub fn (s TcpListener) accept_only() !&TcpConn
  // Accept timeout using the `net` API. Use `TcpListener.accept_timeout` with the TCP listener state.
  pub fn (s TcpListener) accept_timeout() time.Duration
  // Address using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s TcpListener) addr() !Addr
  // Finish using the underlying resource and release its handle.
  pub fn (s TcpListener) close() !
  // Change the accept deadline for `TcpListener`.
  pub fn (s TcpListener) set_accept_deadline(deadline time.Time)
  // Change the accept timeout for `TcpListener`.
  pub fn (s TcpListener) set_accept_timeout(t time.Duration)
  // Wait for accept using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s TcpListener) wait_for_accept() !

  // bind a local rddress for TcpSocket
  pub fn (s TcpSocket) bind(addr string) !
  // Change the dualstack for `TcpSocket`.
  pub fn (s TcpSocket) set_dualstack(on bool) !
  // Change the option bool for `TcpSocket`.
  pub fn (s TcpSocket) set_option_bool(opt SocketOption, value bool) !
  // Change the option int for `TcpSocket`.
  pub fn (s TcpSocket) set_option_int(opt SocketOption, value int) !
  // Finish using the underlying resource and release its handle.
  pub fn (s UdpConn) close() !

  // join_multicast_group joins the UDP socket to an IPv4 or IPv6 multicast group.
  // For IPv4 sockets, `iface_addr` must be an IPv4 address or `''` to use the default interface.
  // For IPv6 sockets, `iface_addr` must be a numeric interface index or `''` to use the default interface.
  pub fn (s UdpConn) join_multicast_group(multicast_addr string, iface_addr string) !

  // leave_multicast_group leaves an IPv4 or IPv6 multicast group previously joined by the socket.
  // `iface_addr` follows the same rules as `join_multicast_group`.
  pub fn (s UdpConn) leave_multicast_group(multicast_addr string, iface_addr string) !

  // read reads from the socket into buf up to buf.len returning the number of bytes read
  pub fn (s UdpConn) read(mut buf []u8) !(int, Addr)

  // read_deadline returns the current read deadline, or an error when it is unset.
  pub fn (s UdpConn) read_deadline() !time.Time

  // read_ptr reads from the socket into `buf_ptr` up to `len` bytes, returning the number of bytes read and the `Addr` read from.
  pub fn (s UdpConn) read_ptr(buf_ptr &u8, len int) !(int, Addr)
  // Read timeout using the `net` API. Use `UdpConn.read_timeout` with the UDP conn state.
  pub fn (s UdpConn) read_timeout() time.Duration

  // set_multicast_interface sets the outgoing multicast interface for the UDP socket.
  // For IPv4 sockets, `iface_addr` must be an IPv4 address or `''` to clear it to the default interface.
  // For IPv6 sockets, `iface_addr` must be a numeric interface index or `''` to use the default interface.
  pub fn (s UdpConn) set_multicast_interface(iface_addr string) !

  // set_multicast_loop enables or disables local loopback for outgoing multicast packets.
  pub fn (s UdpConn) set_multicast_loop(enable bool) !

  // set_multicast_ttl sets the IPv4 TTL or IPv6 hop limit used for outgoing multicast traffic.
  // Valid values are between 0 and 255 inclusive.
  pub fn (s UdpConn) set_multicast_ttl(ttl int) !
  // Change the read deadline for `UdpConn`.
  pub fn (s UdpConn) set_read_deadline(deadline time.Time)
  // Change the read timeout for `UdpConn`.
  pub fn (s UdpConn) set_read_timeout(t time.Duration)
  // Change the write deadline for `UdpConn`.
  pub fn (s UdpConn) set_write_deadline(deadline time.Time)
  // Change the write timeout for `UdpConn`.
  pub fn (s UdpConn) set_write_timeout(t time.Duration)
  // Return a printable representation of the value, as used by string interpolation.
  pub fn (s UdpConn) str() string
  // Wait for read using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s UdpConn) wait_for_read() !
  // Wait for write using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s UdpConn) wait_for_write() !
  // Send the supplied data to the destination. Check the returned byte count before discarding the input.
  pub fn (s UdpConn) write(buf []u8) !int

  // write_deadline returns the current write deadline, or an error when it is unset.
  pub fn (s UdpConn) write_deadline() !time.Time
  // Write pointer using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s UdpConn) write_ptr(b &u8, len int) !int
  // Write string using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s UdpConn) write_string(s string) !int
  // Write timeout using the `net` API. Use `UdpConn.write_timeout` with the UDP conn state.
  pub fn (s UdpConn) write_timeout() time.Duration

  // write_to blocks and writes the buf to the remote addr specified
  pub fn (s UdpConn) write_to(addr Addr, buf []u8) !int
  // Write to pointer using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s UdpConn) write_to_ptr(addr Addr, b &u8, len int) !int

  // write_to_string blocks and writes the buf to the remote addr specified
  pub fn (s UdpConn) write_to_string(addr Addr, s string) !int

  // close shuts down and closes the socket for communication.
  pub fn (s UdpSocket) close() !

  // remote returns the remote `Addr` address of the socket or `none` if no remote is has been resolved.
  pub fn (s UdpSocket) remote() ?Addr

  // select waits for no more than `timeout` for the IO operation, defined by `test`, to be available.
  pub fn (s UdpSocket) select(test Select, timeout time.Duration) !bool

  // set_dualstack enables or disables dual-stack behavior for IPv6 UDP sockets.
  pub fn (s UdpSocket) set_dualstack(on bool) !

  // set_option_bool sets a boolean socket option on the UDP socket.
  pub fn (s UdpSocket) set_option_bool(opt SocketOption, value bool) !

  // addr_from_socket_handle returns an address, based on the given integer socket `handle`
  pub fn addr_from_socket_handle(handle int) Addr

  // canonical_ipv6 takes any RFC 4291 legitimate text form (full,
  // "::"-compressed, or with an embedded IPv4 dotted-quad tail) and
  // returns the RFC 5952 canonical form.
  pub fn canonical_ipv6(addr string) !string

  // canonical_ipv6_from_bytes formats a 16-byte IPv6 address as the
  // canonical text representation defined by RFC 5952. Errors only when
  // the input slice is not exactly 16 octets long.
  pub fn canonical_ipv6_from_bytes(b []u8) !string

  // close a socket, given its file descriptor `handle`.
  // In non-blocking mode, if `close()` does not succeed immediately,
  // it causes an error to be propagated to `TcpSocket.close()`, which is not intended.
  // Therefore, `select` is used just like `connect()`.
  pub fn close(handle int) !

  // default_tcp_dialer will give you an instance of Dialer, that is suitable for making new tcp connections.
  pub fn default_tcp_dialer() Dialer

  // dial_tcp will try to create a new TcpConn to the given address.
  pub fn dial_tcp(oaddress string) !&TcpConn

  // dial_tcp_with_bind will bind the given local address `laddr` and dial.
  pub fn dial_tcp_with_bind(saddr string, laddr string) !&TcpConn
  // Dial UDP using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn dial_udp(raddr string) !&UdpConn

  // Error code returns the last socket error
  pub fn error_code() int

  // format_ip renders a u32 as a dotted quad.
  pub fn format_ip(ip u32) string
  // Listen TCP using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn listen_tcp(family AddrFamily, saddr string, options ListenOptions) !&TcpListener
  // Listen UDP using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn listen_udp(laddr string) !&UdpConn

  // lookup_host resolves a host name to the list of its IP address literals,
  // in the order the resolver returned them. Numeric inputs resolve without
  // touching DNS, so the function is safe on values that may or may not need
  // resolution. name is a host name, not a host:port pair. IPv6 literals may
  // optionally be bracketed; a trailing port is rejected.
  // It is the V-idiomatic equivalent of Node's `dns.lookup` / Go's
  // `net.LookupHost`.
  pub fn lookup_host(name string) ![]string

  // new_ip creates a new Addr from the IPv4 address family, based on the given port and addr
  pub fn new_ip(port u16, addr [4]u8) Addr

  // new_ip6 creates a new Addr from the IP6 address family, based on the given port and addr
  pub fn new_ip6(port u16, addr [16]u8) Addr

  // new_raw_socket creates a new raw socket with the given configuration.
  // Raw sockets typically require elevated privileges (root/administrator).
  pub fn new_raw_socket(config RawSocketConfig) !&RawConn

  // This is a workaround for issue https://github.com/vlang/v/issues/20858
  // `noline` ensure that in `-prod` mode(CFLAG = `-O3 -flto`), gcc does not generate wrong instruction sequence
  pub fn new_tcp_socket(family AddrFamily) !TcpSocket

  // parse_cidr parses 'address/prefix' with prefix 0..32.
  pub fn parse_cidr(s string) !IPNet

  // parse_ip parses a dotted quad into its u32 value.
  pub fn parse_ip(s string) !u32

  // peer_addr_from_socket_handle retrieves the ip address and port number, given a socket handle
  pub fn peer_addr_from_socket_handle(handle int) !Addr

  // resolve_addrs converts the given `addr`, `family` and `typ` to a list of addresses
  pub fn resolve_addrs(addr string, family AddrFamily, typ SocketType) ![]Addr

  // resolve_addrs converts the given `addr` and `typ` to a list of addresses
  pub fn resolve_addrs_fuzzy(addr string, typ SocketType) ![]Addr

  // resolve_ip resolves a host name and returns its first address, the common
  // convenience case.
  pub fn resolve_ip(name string) !string

  // resolve_ipaddrs converts the given `addr`, `family` and `typ` to a list of addresses.
  // An empty address returns an error; `:port` selects the wildcard address.
  pub fn resolve_ipaddrs(addr string, family AddrFamily, typ SocketType) ![]Addr

  // set_blocking will change the state of the socket to either blocking,
  // when state is true, or non blocking (false).
  pub fn set_blocking(handle int, state bool) !

  // shutdown shutsdown a socket, given its file descriptor `handle`.
  // By default it shuts it down in both directions, both for reading
  // and for writing. You can change that using `net.shutdown(handle, how: .read)`
  // or `net.shutdown(handle, how: .write)`
  // In non-blocking mode, `shutdown()` may not succeed immediately,
  // so `select` is also used to make sure that the function doesn't return an incorrect result.
  pub fn shutdown(handle int, config ShutdownConfig) int
  // Socket error using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn socket_error(potential_code int) !int
  // Socket error message using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn socket_error_message(potential_code int, s string) !int

  // split_address splits an address into its host name and its port
  pub fn split_address(addr string) !(string, u16)

  // tcp_socket_from_handle_raw is similar to tcp_socket_from_handle, but it does not modify any socket options
  pub fn tcp_socket_from_handle_raw(sockfd int) TcpSocket

  // validate_port checks whether a port is valid and returns the port or an error.
  // The valid ports numbers are between 0 and 0xFFFF.
  // For TCP, port number 0 is reserved and cannot be used, while for UDP, the source port
  // is optional and a value of zero means no port.
  // See also https://en.wikipedia.org/wiki/Port_%28computer_networking%29 .
  pub fn validate_port(port int) !u16
  // Wrap error using the `net` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn wrap_error(error_code int) !

  // wsa_error casts an int to its WsaError value.
  pub fn wsa_error(code int) WsaError

  // Connection provides a generic SOCK_STREAM style interface that protocols can use
  // as a base connection object to support TCP, UNIX Domain Sockets and various
  // proxying solutions.
  pub interface Connection

  // Dialer is an abstract dialer interface for producing connections to addresses.
  pub interface Dialer
  // Represents address in `net`. Pass to `net.RawConn.set_remote()` and `net.RawConn.write_to()`.
  pub struct Addr {
  pub:
    // Address of `Addr`. Used by `port()` and `str()`.
    addr AddrData
    // F of `Addr`. Used by `family()` and `port()`.
    f u16
    // F of `Addr`. Used by `family()` and `port()`.
    f u8
    // Number of units tracked by `Addr`. Use this count when iterating over the corresponding data. Pass to `net.RawConn.set_remote()` and `net.RawConn.write_to()`.
    len u8
  }
  // Represents c in `net`. Refer to the type as `C` in declarations that use this module.
  pub struct C {
  }

  // IPNet is a parsed IPv4 CIDR block, e.g. 192.168.1.0/24: the network
  // address, prefix length and derived broadcast/size. It is the V-idiomatic
  // equivalent of the IPv4 half of Python's `ipaddress` (IPv6 is a stated
  // follow-up reusing ipv6.v). ACLs, firewall rules and peer selection all
  // need this; `vlib/net` previously only canonicalized addresses.
  pub struct IPNet {
  pub:
    // Broadcast of `IPNet`. Used by `broadcast()`.
    broadcast_ u32

    // the address as written, before masking
    ip u32
    // Mask of `IPNet`. Used by `contains()`.
    mask u32
    // Network of `IPNet`. Used by `contains()` and `network()`.
    network_ u32
    // Prefix of `IPNet`. Used by `size()`.
    prefix int
  }
  // Represents IP in `net`. Available operations include `str`.
  pub struct Ip {
  }
  // Represents ip6 in `net`. Available operations include `str`.
  pub struct Ip6 {
  }
  // Options for listen in `net`. Pass to `net.listen_tcp()`.
  pub struct ListenOptions {
  pub:

    // Defaults to `128` when omitted from the `ListenOptions` initializer.
    backlog int

    // Defaults to `true` when omitted from the `ListenOptions` initializer.
    dualstack bool
  }

  // RawConn represents a raw socket connection for low-level network access.
  // Raw sockets allow sending and receiving packets at the IP layer,
  // bypassing the TCP/UDP transport layer.
  pub struct RawConn {
  pub:
    // Sock of `RawConn`. Used by `write_ptr()` and `write_to_ptr()`.
    sock RawSocket
  }

  // RawSocketConfig configures the creation of a raw socket.
  pub struct RawSocketConfig {
  pub:
    // Set family when constructing `RawSocketConfig`. Defaults to `.ip`. Used by `new_raw_socket()`.
    family AddrFamily
    // Set protocol when constructing `RawSocketConfig`. Defaults to `.icmp`. Used by `new_raw_socket()`.
    protocol Protocol
  }
  // Options for shutdown in `net`. Pass to `net.shutdown()`.
  pub struct ShutdownConfig {
  pub:
    // Set how when constructing `ShutdownConfig`. Defaults to `.read_and_write`. Used by `shutdown()`.
    how ShutdownDirection
  }
  // Represents socket in `net`. Available operations include `address`.
  pub struct Socket {
  pub:
    // Handle of `Socket`. Used by `address()`.
    handle int
  }

  // TCPDialer is a concrete instance of the Dialer interface,
  // for creating tcp connections.
  pub struct TCPDialer {
  }
  // Represents TCP conn in `net`. Returned by `net.TcpListener.accept()` and `net.TcpListener.accept_only()`.
  pub struct TcpConn {
  pub:
    // Handle of `TcpConn`. Used by `set_sock()`.
    handle int

    // Defaults to `true` when omitted from the `TcpConn` initializer.
    is_blocking bool

    // last_write_sent is the exact number of bytes the most recent write_ptr
    // call sent, valid even when it then returned an error (send() is
    // byte-accurate), so a caller can tell a zero-byte failure — 0, safe to
    // replay — from a partial write. (The TLS backends expose the same field but
    // use -1 for the indeterminate case they cannot prove; plain TCP never does.)
    last_write_sent int
    // Read deadline of `TcpConn`. Used by `read_ptr()` and `set_read_deadline()`.
    read_deadline time.Time
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Used by `read_ptr()` and `set_read_timeout()`.
    read_timeout time.Duration
    // Sock of `TcpConn`. Used by `close()` and `read_ptr()`.
    sock TcpSocket
    // Write deadline of `TcpConn`. Used by `set_write_deadline()` and `wait_for_write()`.
    write_deadline time.Time
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Used by `write_ptr()` and `set_write_timeout()`.
    write_timeout time.Duration
  }
  // Represents TCP listener in `net`. Returned by `net.listen_tcp()`.
  pub struct TcpListener {
  pub:
    // Accept deadline of `TcpListener`. Used by `set_accept_deadline()` and `wait_for_accept()`.
    accept_deadline time.Time
    // Accept timeout of `TcpListener`. Used by `set_accept_timeout()` and `wait_for_accept()`.
    accept_timeout time.Duration

    // Defaults to `true` when omitted from the `TcpListener` initializer.
    is_blocking bool
    // Sock of `TcpListener`. Used by `accept_only()` and `wait_for_accept()`.
    sock TcpSocket
  }
  // Represents TCP socket in `net`. Returned by `net.new_tcp_socket()` and `net.tcp_socket_from_handle_raw()`.
  pub struct TcpSocket {
  }
  // Represents UDP conn in `net`. Returned by `net.dial_udp()` and `net.listen_udp()`.
  pub struct UdpConn {
  pub:
    // Sock of `UdpConn`. Used by `write_ptr()` and `write_to_ptr()`.
    sock UdpSocket
  }
  // Represents unix in `net`. Refer to the type as `Unix` in declarations that use this module.
  pub struct Unix {
  }
