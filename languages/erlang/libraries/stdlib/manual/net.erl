-doc """
Erlang/OTP kernel module. Call its exports as `net:Function(Args)`.
""".
-module(net).

  -doc """
  Equivalent to getaddrinfo(Host, undefined).
  Types: `Host :: string(), Info :: [address_info()], Reason :: term()`.
  """.
  -spec getaddrinfo(Host) -> {ok, Info} | {error, Reason}.

  -doc """
  Network address and service translation.
  Types: `Host :: string(), Info :: [address_info()], Reason :: term(); (undefined, Service) -> {ok, Info} | {error, Reason} when Service :: string(), Info :: [address_info()], Reason :: term(); (Host, Service) -> {ok, Info} | {error, Reason} when Host :: string(), Service :: string(), Info :: [address_info()], Reason :: term()`.
  """.
  -spec getaddrinfo(Host, undefined) -> {ok, Info} | {error, Reason}.

  -doc """
  Return the name of the current host.
  Types: `HostName :: string(), Reason :: term()`.
  """.
  -spec gethostname() -> {ok, HostName} | {error, Reason}.

  -doc """
  Equivalent to getifaddrs(default).
  Types: `IfAddrs :: [ifaddrs()], Reason :: term()`.
  """.
  -spec getifaddrs() -> {ok, IfAddrs} | {error, Reason}.

  -doc """
  Get interface addresses.
  Types: `Filter :: ifaddrs_filter(), IfAddrs :: [ifaddrs()], Reason :: term(); (Namespace) -> {ok, IfAddrs} | {error, Reason} when Namespace :: file:filename_all(), IfAddrs :: [ifaddrs()], Reason :: term()`.
  """.
  -spec getifaddrs(Filter) -> {ok, IfAddrs} | {error, Reason}.

  -doc """
  Get interface addresses in a namespace.
  Types: `Filter :: ifaddrs_filter(), Namespace :: file:filename_all(), IfAddrs :: [ifaddrs()], Reason :: term()`.
  """.
  -spec getifaddrs(Filter, Namespace) -> {ok, IfAddrs} | {error, Reason}.

  -doc """
  Equivalent to getnameinfo(SockAddr, undefined).
  Types: `SockAddr :: socket:sockaddr(), Info :: name_info(), Reason :: term()`.
  """.
  -spec getnameinfo(SockAddr) -> {ok, Info} | {error, Reason}.

  -doc """
  Address-to-name translation in a protocol-independant manner.
  Types: `SockAddr :: socket:sockaddr(), Flags :: name_info_flags() | undefined, Info :: name_info(), Reason :: term()`.
  """.
  -spec getnameinfo(SockAddr, Flags) -> {ok, Info} | {error, Reason}.

  -doc """
  Equivalent to getservbyname(Name, any).
  Types: `Name :: atom() | string(), PortNumber :: socket:port_number(), Reason :: term()`.
  """.
  -spec getservbyname(Name) -> {ok, PortNumber} | {error, Reason}.

  -doc """
  Get service by name.
  Types: `Name :: atom() | string(), PortNumber :: socket:port_number(), Protocol :: any | socket:protocol(), Reason :: term()`.
  """.
  -spec getservbyname(Name, Protocol) -> {ok, PortNumber} | {error, Reason}.

  -doc """
  Equivalent to getservbyport(PortNumber, any).
  Types: `PortNumber :: socket:port_number(), Name :: atom() | string(), Reason :: term()`.
  """.
  -spec getservbyport(PortNumber) -> {ok, Name} | {error, Reason}.

  -doc """
  Get service by name.
  Types: `PortNumber :: socket:port_number(), Protocol :: any | socket:protocol(), Name :: atom() | string(), Reason :: term()`.
  """.
  -spec getservbyport(PortNumber, Protocol) -> {ok, Name} | {error, Reason}.

  -doc """
  Mappings between network interface index and names.
  Types: `Idx :: network_interface_index(), Name :: network_interface_name(), Reason :: term()`.
  """.
  -spec if_index2name(Idx) -> {ok, Name} | {error, Reason}.

  -doc """
  Mappings between network interface names and indexes.
  Types: `Name :: network_interface_name(), Idx :: network_interface_index(), Reason :: term()`.
  """.
  -spec if_name2index(Name) -> {ok, Idx} | {error, Reason}.

  -doc """
  Get network interface names and indexes.
  Types: `Names :: [{Idx, If}], Idx :: network_interface_index(), If :: network_interface_name(), Reason :: term()`.
  """.
  -spec if_names() -> {ok, Names} | {error, Reason}.
