-doc """
Erlang/OTP kernel module. Call its exports as `net_adm:Function(Args)`.
""".
-module(net_adm).

  -doc """
  Returns the official name of Host, or {error, Host} if no such name is found. See also inet.
  Types: `Host :: atom() | string(), Name :: string()`.
  """.
  -spec dns_hostname(Host) -> {ok, Name} | {error, Host}.

  -doc """
  Reads file .hosts.erlang, see section Files. Returns the hosts in this file as a list. Returns {error, Reason} if the file cannot be read or the Erlang terms on the file cannot be interpreted.
  Types: `Hosts :: [Host :: atom()], Reason :: file:posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec host_file() -> Hosts | {error, Reason}.

  -doc """
  Returns the name of the local host. If Erlang was started with command-line flag -name, Name is the fully qualified name.
  Types: `Name :: string()`.
  """.
  -spec localhost() -> Name.

  -doc """
  Equivalent to names(net_adm:localhost()).
  Types: `Name :: string(), Port :: non_neg_integer(), Reason :: address | file:posix()`.
  """.
  -spec names() -> {ok, [{Name, Port}]} | {error, Reason}.

  -doc """
  Returns the names and associated port numbers of the Erlang nodes that epmd registered at the specified host.
  Types: `Host :: atom() | string() | inet:ip_address(), Name :: string(), Port :: non_neg_integer(), Reason :: address | file:posix()`.
  """.
  -spec names(Host) -> {ok, [{Name, Port}]} | {error, Reason}.

  -doc """
  Sets up a connection to Node. Returns pong if it is successful, otherwise pang.
  Types: `Node :: atom()`.
  """.
  -spec ping(Node) -> pong | pang.

  -doc """
  Equivalent to world(silent).
  """.
  -spec world() -> [node()].

  -doc """
  Calls names(Host) for all hosts that are specified in the Erlang host file .hosts.erlang, collects the replies, and then evaluates ping(Node) on all those nodes. Returns the list of all nodes that are successfully pinged.
  Types: `Arg :: verbosity()`.
  """.
  -spec world(Arg) -> [node()].

  -doc """
  Equivalent to world_list(Hosts, silent).
  Types: `Hosts :: [atom()]`.
  """.
  -spec world_list(Hosts) -> [node()].

  -doc """
  Same as world/0,1, but the hosts are specified as argument instead of being read from .hosts.erlang.
  Types: `Hosts :: [atom()], Arg :: verbosity()`.
  """.
  -spec world_list(Hosts, Arg) -> [node()].
