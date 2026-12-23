-doc """
Erlang/OTP stdlib module. Call its exports as `peer:Function(Args)`.
""".
-module(peer).

  -doc """
  Equivalent to call(Dest, Module, Function, Args, 5000).
  """.
  -spec call(Dest :: server_ref(), Module :: module(), Function :: atom(), Args :: [term()]) -> Result :: term().

  -doc """
  Uses the alternative connection to evaluate apply(Module, Function, Args) on the peer node and returns the corresponding value Result.
  """.
  -spec call(Dest :: server_ref(), Module :: module(), Function :: atom(), Args :: [term()], Timeout :: timeout()) -> Result :: term().

  -doc """
  Uses the alternative connection to evaluate apply(Module, Function, Args) on the peer node. No response is delivered to the calling process.
  """.
  -spec cast(Dest :: server_ref(), Module :: module(), Function :: atom(), Args :: [term()]) -> ok.

  -doc """
  Returns the peer node state.
  """.
  -spec get_state(Dest :: server_ref()) -> peer_state().

  -doc """
  Equivalent to random_name(peer).
  """.
  -spec random_name() -> string().

  -doc """
  Creates a sufficiently unique node name for the current host, combining a prefix, a unique number, and the current OS process ID.
  """.
  -spec random_name(Prefix :: string() | atom()) -> string().

  -doc """
  Uses the alternative connection to send Message to a process on the the peer node.
  """.
  -spec send(Dest :: server_ref(), To :: pid() | atom(), Message :: term()) -> ok.

  -doc """
  Starts a peer node with the specified start_options/0. Returns the controlling process and the full peer node name, unless wait_boot is not requested and the host name is not known in advance.
  Types: `Reason :: term()`.
  """.
  -spec start(start_options()) -> {ok, pid()} | {ok, pid(), node()} | {error, Reason}.

  -doc """
  The same as start_link(#{name => random_name()}).
  """.
  -spec start_link() -> {ok, pid(), node()} | {error, Reason :: term()}.

  -doc """
  Starts a peer node in the same way as start/1, except that the peer node is linked to the currently executing process. If that process terminates, the peer node also terminates.
  Types: `Reason :: term()`.
  """.
  -spec start_link(start_options()) -> {ok, pid()} | {ok, pid(), node()} | {error, Reason}.

  -doc """
  Stops a peer node. How the node is stopped depends on the shutdown option passed when starting the peer node. Currently the following shutdown options are supported:
  """.
  -spec stop(Dest :: server_ref()) -> ok.
