-doc """
Erlang/OTP inets module. Call its exports as `httpd_socket:Function(Args)`.
""".
-module(httpd_socket).

  -doc """
  deliver/3 sends Data over Socket using the specified SocketType. Socket and SocketType is to be the socket and the socket_type form the mod record as defined in httpd.hrl
  Types: `SocketType :: httpd:socket_type(), Socket :: inet:socket(), Data :: iolist() | binary(), Result :: ok | socket_closed`.
  """.
  -spec deliver(SocketType, Socket, Data) -> Result.

  -doc """
  peername/2 returns the Port and IPAddress of the remote Socket.
  Types: `SocketType :: httpd:socket_type(), Socket :: inet:socket() | ssl:sslsocket(), Port :: inet:port_number(), IpAdress :: inet:ip4_address() | inet:ip6_address() | string()`.
  """.
  -spec peername(SocketType, Socket) -> {Port, IpAdress}.

  -doc """
  resolve/0 returns the official HostName of the current host.
  Types: `HostName :: inet:hostname()`.
  """.
  -spec resolve() -> HostName.
