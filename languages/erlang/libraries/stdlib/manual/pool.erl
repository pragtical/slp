-doc """
Erlang/OTP stdlib module. Call its exports as `pool:Function(Args)`.
""".
-module(pool).

  -doc """
  Ensures that a pool master is running and includes Node in the pool master's pool of nodes.
  Types: `Node :: node()`.
  """.
  -spec attach(Node) -> already_attached | attached.

  -doc """
  Returns the node with the expected lowest future load.
  """.
  -spec get_node() -> node().

  -doc """
  Returns a list of the current member nodes of the pool.
  """.
  -spec get_nodes() -> [node()].

  -doc """
  Spawns a process on the pool node that is expected to have the lowest future load.
  Types: `Mod :: module(), Fun :: atom(), Args :: [term()]`.
  """.
  -spec pspawn(Mod, Fun, Args) -> pid().

  -doc """
  Spawns and links to a process on the pool node that is expected to have the lowest future load.
  Types: `Mod :: module(), Fun :: atom(), Args :: [term()]`.
  """.
  -spec pspawn_link(Mod, Fun, Args) -> pid().

  -doc """
  Equivalent to start(Name, []).
  Types: `Name :: atom(), Nodes :: [node()]`.
  """.
  -spec start(Name) -> Nodes.

  -doc """
  Starts a new pool.
  Types: `Name :: atom(), Args :: string(), Nodes :: [node()]`.
  """.
  -spec start(Name, Args) -> Nodes.

  -doc """
  Stops the pool and kills all the slave nodes.
  """.
  -spec stop() -> stopped.
