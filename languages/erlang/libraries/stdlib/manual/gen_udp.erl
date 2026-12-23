-doc """
Erlang/OTP kernel module. Call its exports as `gen_udp:Function(Args)`.
""".
-module(gen_udp).

  -doc """
  Closes a UDP socket.
  Types: `Socket :: socket()`.
  """.
  -spec close(Socket) -> ok.

  -doc """
  Connect a UDP socket.
  Types: `Socket :: socket(), SockAddr :: socket:sockaddr_in() | socket:sockaddr_in6(), Reason :: inet:posix()`.
  """.
  -spec connect(Socket, SockAddr) -> ok | {error, Reason}.

  -doc """
  Connect a UDP socket.
  Types: `Socket :: socket(), Address :: inet:socket_address() | inet:hostname(), Port :: inet:port_number(), Reason :: inet:posix()`.
  """.
  -spec connect(Socket, Address, Port) -> ok | {error, Reason}.

  -doc """
  Change the controlling process (owner) of a socket.
  Types: `Socket :: socket(), Pid :: pid(), Reason :: closed | not_owner | badarg | inet:posix()`.
  """.
  -spec controlling_process(Socket, Pid) -> ok | {error, Reason}.

  -doc """
  Equivalent to open(Port, []).
  Types: `Port :: inet:port_number(), Socket :: socket(), Reason :: system_limit | inet:posix()`.
  """.
  -spec open(Port) -> {ok, Socket} | {error, Reason}.

  -doc """
  Open a UDP socket.
  Types: `Port :: inet:port_number(), Opts :: [inet:inet_backend() | open_option()], Socket :: socket(), Reason :: system_limit | inet:posix()`.
  """.
  -spec open(Port, Opts) -> {ok, Socket} | {error, Reason}.

  -doc """
  Equivalent to recv(Socket, Length, infinity).
  Types: `Socket :: socket(), Length :: non_neg_integer(), RecvData :: {Address, Port, Packet} | {Address, Port, AncData, Packet}, Address :: inet:ip_address() | inet:returned_non_ip_address(), Port :: inet:port_number(), AncData :: inet:ancillary_data(), Packet :: string() | binary(), Reason :: not_owner | inet:posix()`.
  """.
  -spec recv(Socket, Length) -> {ok, RecvData} | {error, Reason}.

  -doc """
  Receive a packet from a socket in passive mode.
  Types: `Socket :: socket(), Length :: non_neg_integer(), Timeout :: timeout(), RecvData :: {Address, Port, Packet} | {Address, Port, AncData, Packet}, Address :: inet:ip_address() | inet:returned_non_ip_address(), Port :: inet:port_number(), AncData :: inet:ancillary_data(), Packet :: string() | binary(), Reason :: not_owner | timeout | inet:posix()`.
  """.
  -spec recv(Socket, Length, Timeout) -> {ok, RecvData} | {error, Reason}.

  -doc """
  Send a packet on a connected UDP socket.
  Types: `Socket :: socket(), Packet :: iodata(), Reason :: not_owner | inet:posix()`.
  """.
  -spec send(Socket, Packet) -> ok | {error, Reason}.

  -doc """
  Equivalent to send(Socket, Destination, [], Packet).
  Types: `Socket :: socket(), Destination :: {inet:ip_address(), inet:port_number()} | inet:family_address() | socket:sockaddr_in() | socket:sockaddr_in6(), Packet :: iodata(), Reason :: not_owner | inet:posix()`.
  """.
  -spec send(Socket, Destination, Packet) -> ok | {error, Reason}.

  -doc """
  Send a UDP packet to the specified destination.
  Types: `Socket :: socket(), Host :: inet:hostname() | inet:ip_address(), Port :: inet:port_number() | atom(), Packet :: iodata(), Reason :: not_owner | inet:posix(); (Socket, Destination, AncData, Packet) -> ok | {error, Reason} when Socket :: socket(), Destination :: {inet:ip_address(), inet:port_number()} | inet:family_address() | socket:sockaddr_in() | socket:sockaddr_in6(), AncData :: inet:ancillary_data(), Packet :: iodata(), Reason :: not_owner | inet:posix(); (Socket, Destination, PortZero, Packet) -> ok | {error, Reason} when Socket :: socket(), Destination :: {inet:ip_address(), inet:port_number()} | inet:family_address(), PortZero :: inet:port_number(), Packet :: iodata(), Reason :: not_owner | inet:posix()`.
  """.
  -spec send(Socket, Host, Port, Packet) -> ok | {error, Reason}.

  -doc """
  Send a packet to the specified destination, with ancillary data.
  Types: `Socket :: socket(), Host :: inet:hostname() | inet:ip_address() | inet:local_address(), Port :: inet:port_number() | atom(), AncData :: inet:ancillary_data(), Packet :: iodata(), Reason :: not_owner | inet:posix()`.
  """.
  -spec send(Socket, Host, Port, AncData, Packet) -> ok | {error, Reason}.
