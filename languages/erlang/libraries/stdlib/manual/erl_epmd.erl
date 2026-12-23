-doc """
Erlang/OTP kernel module. Call its exports as `erl_epmd:Function(Args)`.
""".
-module(erl_epmd).

  -doc """
  Called by the distribution module to resolves the Host to an IP address of a remote node.
  Types: `Name :: string(), Host :: string() | inet:ip_address(), AddressFamily :: inet | inet6, Port :: non_neg_integer(), Version :: non_neg_integer(), Success :: {ok, inet:ip_address()} | {ok, inet:ip_address(), Port, Version}`.
  """.
  -spec address_please(Name, Host, AddressFamily) -> Success | {error, term()}.

  -doc """
  Called by the distribution module to get which port the local node should listen to when accepting new distribution requests.
  Types: `Name :: atom() | string(), Host :: atom() | string() | inet:ip_address(), Port :: non_neg_integer()`.
  """.
  -spec listen_port_please(Name, Host) -> {ok, Port}.

  -doc """
  Called by net_adm:names/0. Host defaults to the localhost. Returns the names and associated port numbers of the Erlang nodes that epmd registered at the specified host. Returns {error, address} if epmd is not operational.
  Types: `Host :: atom() | string() | inet:ip_address(), Name :: string(), Port :: non_neg_integer(), Reason :: address | file:posix()`.
  """.
  -spec names(Host) -> {ok, [{Name, Port}]} | {error, Reason}.

  -doc """
  Equivalent to port_please(Name, Host, infinity).
  Types: `Name :: atom() | string(), Host :: atom() | string() | inet:ip_address(), Port :: non_neg_integer(), Version :: non_neg_integer()`.
  """.
  -spec port_please(Name, Host) -> {port, Port, Version} | noport | closed | {error, term()}.

  -doc """
  Requests the distribution port for the given node of an EPMD instance. Together with the port it returns a distribution protocol version which has been 5 since Erlang/OTP R6.
  Types: `Name :: atom() | string(), Host :: atom() | string() | inet:ip_address(), Timeout :: non_neg_integer() | infinity, Port :: non_neg_integer(), Version :: non_neg_integer()`.
  """.
  -spec port_please(Name, Host, Timeout) -> {port, Port, Version} | noport | closed | {error, term()}.

  -doc """
  Equivalent to register_node(Name, Port, inet).
  Types: `Name :: string(), Port :: non_neg_integer(), Creation :: non_neg_integer(), Result :: {ok, Creation} | {error, already_registered} | term()`.
  """.
  -spec register_node(Name, Port) -> Result.

  -doc """
  Registers the node with epmd and tells epmd what port will be used for the current node. It returns a creation number. This number is incremented on each register to help differentiate a new node instance connecting to epmd with the same name.
  Types: `Name :: string(), Port :: non_neg_integer(), Driver :: inet_tcp | inet6_tcp | inet | inet6, Creation :: non_neg_integer() | -1, Result :: {ok, Creation} | {error, already_registered} | term()`.
  """.
  -spec register_node(Name, Port, Driver) -> Result.

  -doc """
  This function is invoked as this module is added as a child of the erl_distribution supervisor.
  """.
  -spec start_link() -> {ok, pid()} | ignore | {error, term()}.
