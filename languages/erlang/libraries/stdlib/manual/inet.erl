-doc """
Erlang/OTP kernel module. Call its exports as `inet:Function(Args)`.
""".
-module(inet).

  -doc """
  Cancel a socket monitor.
  Types: `MRef :: reference()`.
  """.
  -spec cancel_monitor(MRef) -> boolean().

  -doc """
  Close a socket of any type.
  Types: `Socket :: socket()`.
  """.
  -spec close(Socket) -> ok.

  -doc """
  Format an error code into a string/0.
  Types: `Reason :: posix() | system_limit`.
  """.
  -spec format_error(Reason) -> string().

  -doc """
  Get the inet configuration.
  """.
  -spec get_rc() -> [{Par :: atom(), Val :: any()} | {Par :: atom(), Val1 :: any(), Val2 :: any()}].

  -doc """
  Resolve a host to an address, in a specific addresss family.
  Types: `Host :: ip_address() | hostname(), Family :: address_family(), Address :: ip_address()`.
  """.
  -spec getaddr(Host, Family) -> {ok, Address} | {error, posix()}.

  -doc """
  Resolve a host to a list of addresses, in a specific address family.
  Types: `Host :: ip_address() | hostname(), Family :: address_family(), Addresses :: [ip_address()]`.
  """.
  -spec getaddrs(Host, Family) -> {ok, Addresses} | {error, posix()}.

  -doc """
  Resolve (reverse) an address to a #hostent{} record.
  Types: `Address :: string() | ip_address(), Hostent :: hostent()`.
  """.
  -spec gethostbyaddr(Address) -> {ok, Hostent} | {error, posix()}.

  -doc """
  Resolve a hostname to a #hostent{} record.
  Types: `Hostname :: hostname(), Hostent :: hostent()`.
  """.
  -spec gethostbyname(Hostname) -> {ok, Hostent} | {error, posix()}.

  -doc """
  Resolve a hostname to a #hostent{} record, in a specific address family.
  Types: `Hostname :: hostname(), Family :: address_family(), Hostent :: hostent()`.
  """.
  -spec gethostbyname(Hostname, Family) -> {ok, Hostent} | {error, posix()}.

  -doc """
  Get the local hostname.
  Types: `Hostname :: string()`.
  """.
  -spec gethostname() -> {ok, Hostname}.

  -doc """
  Get interface names and addresses.
  """.
  -spec getifaddrs() -> {ok, [{Ifname :: string(), Ifopts :: getifaddrs_ifopts()}]} | {error, posix()}.

  -doc """
  Get interface names and addresses, in a specific namespace.
  """.
  -spec getifaddrs([Option :: inet_backend() | {netns, Namespace :: file:filename_all()}] | socket()) -> {ok, [{Ifname :: string(), Ifopts :: getifaddrs_ifopts()}]} | {error, posix()}.

  -doc """
  Get one or more options for a socket.
  Types: `Socket :: socket(), Options :: [socket_getopt()], OptionValues :: [socket_optval()]`.
  """.
  -spec getopts(Socket, Options) -> {ok, OptionValues} | {error, posix()}.

  -doc """
  Equivalent to getstat/2.
  Types: `Socket :: socket(), OptionValues :: [{stat_option(), integer()}]`.
  """.
  -spec getstat(Socket) -> {ok, OptionValues} | {error, posix()}.

  -doc """
  Get one or more statistics options for a socket.
  Types: `Socket :: socket(), Options :: [stat_option()], OptionValues :: [{stat_option(), integer()}]`.
  """.
  -spec getstat(Socket, Options) -> {ok, OptionValues} | {error, posix()}.

  -doc """
  Equivalent to i/1 for the protocols tcp, udp, and sctp
  """.
  -spec i() -> ok.

  -doc """
  List network sockets.
  """.
  -spec i(show_ports | socket_protocol() | [i_option()]) -> ok.

  -doc """
  List network sockets.
  """.
  -spec i(socket_protocol(), show_ports | (Options :: [i_option()])) -> ok.

  -doc """
  Get information about a socket.
  Types: `Socket :: socket(), Info :: term()`.
  """.
  -spec info(Socket) -> Info.

  -doc """
  Convert between an IPv4 address and an IPv4-mapped IPv6 address.
  """.
  -spec ipv4_mapped_ipv6_address(ip_address()) -> ip_address().

  -doc """
  Test for an IP address.
  Types: `IPAddress :: ip_address() | term()`.
  """.
  -spec is_ip_address(IPAddress) -> boolean().

  -doc """
  Test for an IPv4 address.
  Types: `IPv4Address :: ip4_address() | term()`.
  """.
  -spec is_ipv4_address(IPv4Address) -> boolean().

  -doc """
  Test for an IPv6 address.
  Types: `IPv6Address :: ip6_address() | term()`.
  """.
  -spec is_ipv6_address(IPv6Address) -> boolean().

  -doc """
  Start a socket monitor.
  Types: `Socket :: socket()`.
  """.
  -spec monitor(Socket) -> reference().

  -doc """
  Parse an ip_address/0 to an IPv4 or IPv6 address string.
  Types: `Address :: string(), IpAddress :: ip_address()`.
  """.
  -spec ntoa(IpAddress) -> Address | {error, einval}.

  -doc """
  Parse an IP address string to an ip_address/0.
  Types: `Address :: string(), IPAddress :: ip_address()`.
  """.
  -spec parse_address(Address) -> {ok, IPAddress} | {error, einval}.

  -doc """
  Parse (relaxed) an IPv4 address string to an ip4_address/0.
  Types: `Address :: string(), IPv4Address :: ip4_address()`.
  """.
  -spec parse_ipv4_address(Address) -> {ok, IPv4Address} | {error, einval}.

  -doc """
  Parse an IPv4 address string to an ip4_address/0.
  Types: `Address :: string(), IPv4Address :: ip4_address()`.
  """.
  -spec parse_ipv4strict_address(Address) -> {ok, IPv4Address} | {error, einval}.

  -doc """
  Parse (relaxed) an IPv6 address string to an ip6_address/0.
  Types: `Address :: string(), IPv6Address :: ip6_address()`.
  """.
  -spec parse_ipv6_address(Address) -> {ok, IPv6Address} | {error, einval}.

  -doc """
  Parse an IPv6 address string to an ip6_address/0.
  Types: `Address :: string(), IPv6Address :: ip6_address()`.
  """.
  -spec parse_ipv6strict_address(Address) -> {ok, IPv6Address} | {error, einval}.

  -doc """
  Parse an IP address string to an ip_address/0.
  Types: `Address :: string(), IPAddress :: ip_address()`.
  """.
  -spec parse_strict_address(Address) -> {ok, IPAddress} | {error, einval}.

  -doc """
  Return the address of the socket's remote end.
  """.
  -spec peername(Socket :: socket()) -> {ok, {ip_address(), port_number()} | returned_non_ip_address()} | {error, posix()}.

  -doc """
  Equivalent to peernames(Socket, 0).
  """.
  -spec peernames(Socket :: socket()) -> {ok, [{ip_address(), port_number()} | returned_non_ip_address()]} | {error, posix()}.

  -doc """
  Return the addresses of all remote ends of a socket.
  Types: `Socket :: socket(), Assoc :: #sctp_assoc_change{state :: term(), error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()} | gen_sctp:assoc_id(), Address :: ip_address(), Port :: non_neg_integer()`.
  """.
  -spec peernames(Socket, Assoc) -> {ok, [{Address, Port}]} | {error, posix()}.

  -doc """
  Return the local port number for a socket.
  Types: `Socket :: socket(), Port :: port_number()`.
  """.
  -spec port(Socket) -> {ok, Port} | {error, any()}.

  -doc """
  Set one or more options for a socket.
  Types: `Socket :: socket(), Options :: [socket_setopt()]`.
  """.
  -spec setopts(Socket, Options) -> ok | {error, posix()}.

  -doc """
  Return the local address and port number for a socket.
  """.
  -spec sockname(Socket :: socket()) -> {ok, {ip_address(), port_number()} | returned_non_ip_address()} | {error, posix()}.

  -doc """
  Equivalent to socknames(Socket, 0).
  """.
  -spec socknames(Socket :: socket()) -> {ok, [{ip_address(), port_number()} | returned_non_ip_address()]} | {error, posix()}.

  -doc """
  Return all localaddresses for a socket.
  Types: `Socket :: socket(), Assoc :: #sctp_assoc_change{state :: term(), error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()} | gen_sctp:assoc_id(), Address :: ip_address(), Port :: non_neg_integer()`.
  """.
  -spec socknames(Socket, Assoc) -> {ok, [{Address, Port}]} | {error, posix()}.
