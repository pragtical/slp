-doc """
Erlang/OTP kernel module. Call its exports as `global:Function(Args)`.
""".
-module(global).

  -doc """
  Equivalent to del_lock(Id, [node() | nodes()]).
  Types: `Id :: id()`.
  """.
  -spec del_lock(Id) -> true.

  -doc """
  Deletes the lock Id synchronously.
  Types: `Id :: id(), Nodes :: [node()]`.
  """.
  -spec del_lock(Id, Nodes) -> true.

  -doc """
  Disconnect from all other nodes known to global.
  """.
  -spec disconnect() -> [node()].

  -doc """
  The function unregisters both pids and sends the message {global_name_conflict, Name, OtherPid} to both processes.
  Types: `Name :: term(), Pid1 :: pid(), Pid2 :: pid()`.
  """.
  -spec notify_all_name(Name, Pid1, Pid2) -> none.

  -doc """
  The function randomly selects one of the pids for registration and kills the other one.
  Types: `Name :: term(), Pid1 :: pid(), Pid2 :: pid()`.
  """.
  -spec random_exit_name(Name, Pid1, Pid2) -> pid().

  -doc """
  The function randomly selects one of the pids for registration, and sends the message {global_name_conflict, Name} to the other pid.
  Types: `Name :: term(), Pid1 :: pid(), Pid2 :: pid()`.
  """.
  -spec random_notify_name(Name, Pid1, Pid2) -> pid().

  -doc """
  Equivalent to re_register_name(Name, Pid, fun random_exit_name/3).
  Types: `Name :: term(), Pid :: pid()`.
  """.
  -spec re_register_name(Name, Pid) -> yes.

  -doc """
  Atomically changes the registered name Name on all nodes to refer to Pid.
  Types: `Name :: term(), Pid :: pid(), Resolve :: method()`.
  """.
  -spec re_register_name(Name, Pid, Resolve) -> yes.

  -doc """
  Equivalent to register_name(Name, Pid, fun random_exit_name/3).
  Types: `Name :: term(), Pid :: pid()`.
  """.
  -spec register_name(Name, Pid) -> yes | no.

  -doc """
  Globally associates name Name with a pid, that is, globally notifies all nodes of a new global name in a network of Erlang nodes.
  Types: `Name :: term(), Pid :: pid(), Resolve :: method()`.
  """.
  -spec register_name(Name, Pid, Resolve) -> yes | no.

  -doc """
  Returns a list of all globally registered names.
  Types: `Name :: term()`.
  """.
  -spec registered_names() -> [Name].

  -doc """
  Sends message Msg to the pid globally registered as Name.
  Types: `Name :: term(), Msg :: term(), Pid :: pid()`.
  """.
  -spec send(Name, Msg) -> Pid.

  -doc """
  Equivalent to set_lock(Id, [node() | nodes()], infinity).
  Types: `Id :: id()`.
  """.
  -spec set_lock(Id) -> boolean().

  -doc """
  Equivalent to set_lock(Id, Nodes, infinity).
  Types: `Id :: id(), Nodes :: [node()]`.
  """.
  -spec set_lock(Id, Nodes) -> boolean().

  -doc """
  Sets a lock on the specified nodes on using id/0.
  Types: `Id :: id(), Nodes :: [node()], Retries :: retries()`.
  """.
  -spec set_lock(Id, Nodes, Retries) -> boolean().

  -doc """
  Synchronizes the global name server with all nodes known to this node.
  """.
  -spec sync() -> ok | {error, Reason :: term()}.

  -doc """
  Equivalent to trans(Id, Fun, [node() | nodes()], infinity).
  Types: `Id :: id(), Fun :: trans_fun(Res), Res :: term()`.
  """.
  -spec trans(Id, Fun) -> Res | aborted.

  -doc """
  Equivalent to trans(Id, Fun, Nodes, infinity).
  Types: `Id :: id(), Fun :: trans_fun(Res), Nodes :: [node()], Res :: term()`.
  """.
  -spec trans(Id, Fun, Nodes) -> Res | aborted.

  -doc """
  Sets a lock on Id (using set_lock/3).
  Types: `Id :: id(), Fun :: trans_fun(Res), Nodes :: [node()], Retries :: retries(), Res :: term()`.
  """.
  -spec trans(Id, Fun, Nodes, Retries) -> Res | aborted.

  -doc """
  Removes the globally registered name Name from the network of Erlang nodes.
  Types: `Name :: term()`.
  """.
  -spec unregister_name(Name) -> _.

  -doc """
  Returns the pid with the globally registered name Name. Returns undefined if the name is not globally registered.
  Types: `Name :: term()`.
  """.
  -spec whereis_name(Name) -> pid() | undefined.
