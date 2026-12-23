-doc """
Erlang/OTP kernel module. Call its exports as `gen_tcp:Function(Args)`.
""".
-module(gen_tcp).

  -doc """
  Equivalent to accept(ListenSocket, infinity).
  Types: `ListenSocket :: socket(), Socket :: socket(), Reason :: closed | system_limit | inet:posix()`.
  """.
  -spec accept(ListenSocket) -> {ok, Socket} | {error, Reason}.

  -doc """
  Accept an incoming connection request on a listen socket.
  Types: `ListenSocket :: socket(), Timeout :: timeout(), Socket :: socket(), Reason :: closed | timeout | system_limit | inet:posix()`.
  """.
  -spec accept(ListenSocket, Timeout) -> {ok, Socket} | {error, Reason}.

  -doc """
  Close a TCP socket.
  Types: `Socket :: socket()`.
  """.
  -spec close(Socket) -> ok.

  -doc """
  Equivalent to connect(SockAddr, Opts, infinity).
  Types: `SockAddr :: socket:sockaddr_in() | socket:sockaddr_in6(), Opts :: [inet:inet_backend() | connect_option()], Socket :: socket(), Reason :: inet:posix()`.
  """.
  -spec connect(SockAddr, Opts) -> {ok, Socket} | {error, Reason}.

  -doc """
  Create a socket connected to the specified address.
  Types: `Address :: inet:socket_address() | inet:hostname(), Port :: inet:port_number(), Opts :: [inet:inet_backend() | connect_option()], Socket :: socket(), Reason :: inet:posix(); (SockAddr, Opts, Timeout) -> {ok, Socket} | {error, Reason} when SockAddr :: socket:sockaddr_in() | socket:sockaddr_in6(), Opts :: [inet:inet_backend() | connect_option()], Timeout :: timeout(), Socket :: socket(), Reason :: timeout | inet:posix()`.
  """.
  -spec connect(Address, Port, Opts) -> {ok, Socket} | {error, Reason}.

  -doc """
  Create a socket connected to the specified address.
  Types: `Address :: inet:socket_address() | inet:hostname(), Port :: inet:port_number(), Opts :: [inet:inet_backend() | connect_option()], Timeout :: timeout(), Socket :: socket(), Reason :: timeout | inet:posix()`.
  """.
  -spec connect(Address, Port, Opts, Timeout) -> {ok, Socket} | {error, Reason}.

  -doc """
  Change the controlling process (owner) of a socket.
  Types: `Socket :: socket(), Pid :: pid(), Reason :: closed | not_owner | badarg | inet:posix()`.
  """.
  -spec controlling_process(Socket, Pid) -> ok | {error, Reason}.

  -doc """
  Create a listen socket.
  Types: `Port :: inet:port_number(), Options :: [inet:inet_backend() | listen_option()], ListenSocket :: socket(), Reason :: system_limit | inet:posix()`.
  """.
  -spec listen(Port, Options) -> {ok, ListenSocket} | {error, Reason}.

  -doc """
  Equivalent to recv(Socket, Length, infinity).
  Types: `Socket :: socket(), Length :: non_neg_integer(), Packet :: string() | binary() | HttpPacket, Reason :: closed | inet:posix(), HttpPacket :: term()`.
  """.
  -spec recv(Socket, Length) -> {ok, Packet} | {error, Reason}.

  -doc """
  Receive a packet, from a socket in passive mode.
  Types: `Socket :: socket(), Length :: non_neg_integer(), Timeout :: timeout(), Packet :: string() | binary() | HttpPacket, Reason :: closed | timeout | inet:posix(), HttpPacket :: term()`.
  """.
  -spec recv(Socket, Length, Timeout) -> {ok, Packet} | {error, Reason}.

  -doc """
  Send a packet on a socket.
  Types: `Socket :: socket(), Packet :: iodata(), Reason :: closed | {timeout, RestData} | inet:posix(), RestData :: binary() | erlang:iovec()`.
  """.
  -spec send(Socket, Packet) -> ok | {error, Reason}.

  -doc """
  Close the socket in one or both directions.
  Types: `Socket :: socket(), How :: read | write | read_write, Reason :: inet:posix()`.
  """.
  -spec shutdown(Socket, How) -> ok | {error, Reason}.
