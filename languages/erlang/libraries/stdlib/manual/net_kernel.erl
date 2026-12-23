-doc """
Erlang/OTP kernel module. Call its exports as `net_kernel:Function(Args)`.
""".
-module(net_kernel).

  -doc """
  Permits access to the specified set of nodes.
  Types: `Nodes :: [node()]`.
  """.
  -spec allow(Nodes) -> ok | error | ignored.

  -doc """
  Returns a list of nodes that are explicitly allowed to connect to the node by calling allow/1. If empty list is returned, it means that any node using the same cookie will be able to connect.
  Types: `Nodes :: [node()]`.
  """.
  -spec allowed() -> {ok, Nodes} | ignored.

  -doc """
  Establishes a connection to Node.
  Types: `Node :: node()`.
  """.
  -spec connect_node(Node) -> boolean() | ignored.

  -doc """
  Returns currently used net tick time in seconds.
  Types: `Res :: NetTicktime | {ongoing_change_to, NetTicktime} | ignored, NetTicktime :: pos_integer()`.
  """.
  -spec get_net_ticktime() -> Res.

  -doc """
  Get the current state of the distribution for the local node.
  """.
  -spec get_state() -> #{started => no | static | dynamic, name => atom(), name_type => static | dynamic, name_domain => shortnames | longnames}.

  -doc """
  Get one or more options for the distribution socket connected to Node.
  Types: `Node :: node(), Options :: [inet:socket_getopt()], OptionValues :: [inet:socket_setopt()], Reason :: inet:posix() | noconnection`.
  """.
  -spec getopts(Node, Options) -> {ok, OptionValues} | {error, Reason} | ignored.

  -doc """
  Equivalent to monitor_nodes(Flag, []).
  Types: `Flag :: boolean(), Error :: error | {error, term()}`.
  """.
  -spec monitor_nodes(Flag) -> ok | Error.

  -doc """
  The calling process subscribes or unsubscribes to node status change messages. A nodeup message is delivered to all subscribing processes when a new node is connected, and a nodedown message is delivered when a node is disconnected.
  Types: `Flag :: boolean(), Options :: OptionsList | OptionsMap, OptionsList :: [ListOption], ListOption :: connection_id | {node_type, NodeType} | nodedown_reason, OptionsMap :: #{connection_id => boolean(), node_type => NodeType, nodedown_reason => boolean()}, NodeType :: visible | hidden | all, Error :: error | {error, term()}`.
  """.
  -spec monitor_nodes(Flag, Options) -> ok | Error.

  -doc """
  Equivalent to set_net_ticktime(NetTicktime, 60).
  Types: `NetTicktime :: pos_integer(), Res :: unchanged | change_initiated | {ongoing_change_to, NewNetTicktime}, NewNetTicktime :: pos_integer()`.
  """.
  -spec set_net_ticktime(NetTicktime) -> Res.

  -doc """
  Sets net_ticktime (see kernel(6)) to NetTicktime seconds. TransitionPeriod defaults to 60.
  Types: `NetTicktime :: pos_integer(), TransitionPeriod :: non_neg_integer(), Res :: unchanged | change_initiated | {ongoing_change_to, NewNetTicktime}, NewNetTicktime :: pos_integer()`.
  """.
  -spec set_net_ticktime(NetTicktime, TransitionPeriod) -> Res.

  -doc """
  Set one or more options for distribution sockets. Argument Node can be either one node name or the atom new to affect the distribution sockets of all future connected nodes.
  Types: `Node :: node() | new, Options :: [inet:socket_setopt()], Reason :: inet:posix() | noconnection`.
  """.
  -spec setopts(Node, Options) -> ok | {error, Reason} | ignored.

  -doc """
  Turns a non-distributed node into a distributed node by starting net_kernel and other necessary processes.
  Types: `Options :: [Name | NameDomain | TickTime, ...], Name :: atom(), NameDomain :: shortnames | longnames, TickTime :: pos_integer(), Reason :: {already_started, pid()} | term()`.
  """.
  -spec start(Options) -> {ok, pid()} | {error, Reason}.

  -doc """
  Turns a non-distributed node into a distributed node by starting net_kernel and other necessary processes.
  Types: `Options :: #{name_domain => NameDomain, net_ticktime => NetTickTime, net_tickintensity => NetTickIntensity, dist_listen => boolean(), hidden => boolean()}, Name :: atom(), NameDomain :: shortnames | longnames, NetTickTime :: pos_integer(), NetTickIntensity :: 4..1000, Reason :: {already_started, pid()} | term()`.
  """.
  -spec start(Name, Options) -> {ok, pid()} | {error, Reason}.

  -doc """
  Turns a distributed node into a non-distributed node.
  Types: `Reason :: not_allowed | not_found`.
  """.
  -spec stop() -> ok | {error, Reason}.
