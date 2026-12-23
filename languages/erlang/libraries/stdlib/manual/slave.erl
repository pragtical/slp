-doc """
Erlang/OTP stdlib module. Call its exports as `slave:Function(Args)`.
""".
-module(slave).

  -doc """
  Calls pseudo(Master, ServerList). If you want to start a node from the command line and set up a number of pseudo servers, an Erlang runtime system can be started as follows:
  """.
  -spec pseudo([Master :: node() | (ServerList :: [atom()])]) -> ok.

  -doc """
  Starts a number of pseudo servers. A pseudo server is a server with a registered name that does nothing but pass on all message to the real server that executes at a master node. A pseudo server is an intermediary that only has the same registered name as the real server.
  Types: `Master :: node(), ServerList :: [atom()]`.
  """.
  -spec pseudo(Master, ServerList) -> ok.

  -doc """
  Runs a pseudo server. This function never returns any value and the process that executes the function receives messages. All messages received are simply passed on to Pid.
  Types: `Pid :: pid()`.
  """.
  -spec relay(Pid) -> no_return().

  -doc """
  Equivalent to start(Host, Name) where Name is the same as the node that executes this call.
  Types: `Host :: inet:hostname(), Node :: node(), Reason :: timeout | no_rsh | {already_running, Node}`.
  """.
  -spec start(Host) -> {ok, Node} | {error, Reason}.

  -doc """
  Equivalent to start(Host, Name, []).
  Types: `Host :: inet:hostname(), Name :: atom() | string(), Node :: node(), Reason :: timeout | no_rsh | {already_running, Node}`.
  """.
  -spec start(Host, Name) -> {ok, Node} | {error, Reason}.

  -doc """
  Starts a slave node on host Host. Host names need not necessarily be specified as fully qualified names; short names can also be used. This is the same condition that applies to names of distributed Erlang nodes.
  Types: `Host :: inet:hostname(), Name :: atom() | string(), Args :: string(), Node :: node(), Reason :: timeout | no_rsh | {already_running, Node}`.
  """.
  -spec start(Host, Name, Args) -> {ok, Node} | {error, Reason}.

  -doc """
  Equivalent to start_link/3.
  Types: `Host :: inet:hostname(), Node :: node(), Reason :: timeout | no_rsh | {already_running, Node}`.
  """.
  -spec start_link(Host) -> {ok, Node} | {error, Reason}.

  -doc """
  Equivalent to start_link/3.
  Types: `Host :: inet:hostname(), Name :: atom() | string(), Node :: node(), Reason :: timeout | no_rsh | {already_running, Node}`.
  """.
  -spec start_link(Host, Name) -> {ok, Node} | {error, Reason}.

  -doc """
  Starts a slave node in the same way as start/1,2,3, except that the slave node is linked to the currently executing process. If that process terminates, the slave node also terminates.
  Types: `Host :: inet:hostname(), Name :: atom() | string(), Args :: string(), Node :: node(), Reason :: timeout | no_rsh | {already_running, Node}`.
  """.
  -spec start_link(Host, Name, Args) -> {ok, Node} | {error, Reason}.

  -doc """
  Stops (kills) a node.
  Types: `Node :: node()`.
  """.
  -spec stop(Node) -> ok.
