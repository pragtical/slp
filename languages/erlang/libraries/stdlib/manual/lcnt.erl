-doc """
Erlang/OTP tools module. Call its exports as `lcnt:Function(Args)`.
""".
-module(lcnt).

  -doc """
  Equivalent to apply(Fun, []).
  Types: `Fun :: fun()`.
  """.
  -spec apply(Fun) -> term().

  -doc """
  Sets up lock counters, applies Fun with Args, and cleans up.
  Types: `Fun :: fun(), Args :: [term()]`.
  """.
  -spec apply(Fun, Args) -> term().

  -doc """
  Equivalent to apply(fun() -> apply(Module, Function, Args) end).
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec apply(Module, Function, Args) -> term().

  -doc """
  Equivalent to clear(node()).
  """.
  -spec clear() -> ok.

  -doc """
  Clears the internal lock statistics from the runtime system.
  Types: `Node :: node()`.
  """.
  -spec clear(Node) -> ok.

  -doc """
  Equivalent to collect(node()).
  """.
  -spec collect() -> ok.

  -doc """
  Collects lock statistics from the runtime system.
  Types: `Node :: node()`.
  """.
  -spec collect(Node) -> ok.

  -doc """
  Equivalent to conflicts([]).
  """.
  -spec conflicts() -> ok.

  -doc """
  Prints a list of internal locks and its statistics.
  Types: `Options :: [option()]`.
  """.
  -spec conflicts(Options) -> ok.

  -doc """
  Prints lcnt server state and generic information about collected lock statistics.
  """.
  -spec information() -> ok.

  -doc """
  Equivalent to inspect(Lock, []).
  Types: `Lock :: Name | {Name, Id | [Id]}, Name :: atom() | pid() | port(), Id :: atom() | integer() | pid() | port()`.
  """.
  -spec inspect(Lock) -> ok.

  -doc """
  Prints a list of internal lock counters for a specific lock.
  Types: `Lock :: Name | {Name, Id | [Id]}, Name :: atom() | pid() | port(), Id :: atom() | integer() | pid() | port(), Options :: [option()]`.
  """.
  -spec inspect(Lock, Options) -> ok.

  -doc """
  Restores previously saved data to the server.
  Types: `Filename :: file:filename()`.
  """.
  -spec load(Filename) -> ok.

  -doc """
  Equivalent to locations([]).
  """.
  -spec locations() -> ok.

  -doc """
  Prints a list of internal lock counters by source code locations.
  Types: `Options :: [option()]`.
  """.
  -spec locations(Options) -> ok.

  -doc """
  Equivalent to pid(node(), Id, Serial).
  Types: `Id :: integer(), Serial :: integer()`.
  """.
  -spec pid(Id, Serial) -> pid().

  -doc """
  Creates a process id with creation 0.
  Types: `Node :: node(), Id :: integer(), Serial :: integer()`.
  """.
  -spec pid(Node, Id, Serial) -> pid().

  -doc """
  Equivalent to port(node(), Id).
  Types: `Id :: integer()`.
  """.
  -spec port(Id) -> port().

  -doc """
  Creates a port id with creation 0.
  Types: `Node :: node(), Id :: integer()`.
  """.
  -spec port(Node, Id) -> port().

  -doc """
  Equivalent to rt_clear(node()).
  """.
  -spec rt_clear() -> ok.

  -doc """
  Clear the internal counters.
  Types: `Node :: node()`.
  """.
  -spec rt_clear(Node) -> ok.

  -doc """
  Equivalent to rt_collect(node()).
  """.
  -spec rt_collect() -> [lock_counter_data()].

  -doc """
  Returns a list of raw lock counter data.
  Types: `Node :: node()`.
  """.
  -spec rt_collect(Node) -> [lock_counter_data()].

  -doc """
  Return the current category mask for the current node.
  """.
  -spec rt_mask() -> [category_atom()].

  -doc """
  Sets the current lock category mask for the current node or retrieves the current mask for a remote node.
  Types: `Node :: node(); (Categories) -> ok | {error, copy_save_enabled} when Categories :: [category_atom()]`.
  """.
  -spec rt_mask(Node) -> [category_atom()].

  -doc """
  Sets the lock category mask according to Categories on node Node.
  Types: `Node :: node(), Categories :: [category_atom()]`.
  """.
  -spec rt_mask(Node, Categories) -> ok | {error, copy_save_enabled}.

  -doc """
  Equivalent to rt_opt(node(), {Type, Value}).
  Types: `Option :: {Type, Value :: boolean()}, Type :: copy_save | process_locks`.
  """.
  -spec rt_opt(Option) -> boolean().

  -doc """
  Sets a single option on node Node.
  Types: `Node :: node(), Option :: {Type, Value :: boolean()}, Type :: copy_save | process_locks`.
  """.
  -spec rt_opt(Node, Option) -> boolean().

  -doc """
  Saves the collected data to file.
  Types: `Filename :: file:filename()`.
  """.
  -spec save(Filename) -> ok.

  -doc """
  Starts the lock profiler server.
  Types: `Pid :: pid()`.
  """.
  -spec start() -> {ok, Pid} | {error, {already_started, Pid}}.

  -doc """
  Stops the lock profiler server.
  """.
  -spec stop() -> ok.

  -doc """
  Swaps places on Name and Id space for ports and processes.
  """.
  -spec swap_pid_keys() -> ok.
