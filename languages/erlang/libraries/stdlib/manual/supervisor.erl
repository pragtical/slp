-doc """
Erlang/OTP stdlib module. Call its exports as `supervisor:Function(Args)`.
""".
-module(supervisor).

  -doc """
  Equivalent to check_childspecs(ChildSpecs, undefined).
  Types: `ChildSpecs :: [child_spec()], Result :: ok | {error, Error :: term()}`.
  """.
  -spec check_childspecs(ChildSpecs) -> Result.

  -doc """
  Takes a list of child specification as argument and returns ok if all of them are syntactically correct, otherwise {error,Error}.
  Types: `ChildSpecs :: [child_spec()], AutoShutdown :: undefined | auto_shutdown(), Result :: ok | {error, Error :: term()}`.
  """.
  -spec check_childspecs(ChildSpecs, AutoShutdown) -> Result.

  -doc """
  Returns a property list containing the counts for each of the following elements of the supervisor's child specifications and managed processes:
  Types: `SupRef :: sup_ref(), PropListOfCounts :: [Count], Count :: {specs, ChildSpecCount :: non_neg_integer()} | {active, ActiveProcessCount :: non_neg_integer()} | {supervisors, ChildSupervisorCount :: non_neg_integer()} | {workers, ChildWorkerCount :: non_neg_integer()}`.
  """.
  -spec count_children(SupRef) -> PropListOfCounts.

  -doc """
  Tells supervisor SupRef to delete the child specification identified by Id. The corresponding child process must not be running. Use terminate_child/2 to terminate it.
  Types: `SupRef :: sup_ref(), Id :: child_id(), Result :: ok | {error, Error}, Error :: running | restarting | not_found | simple_one_for_one`.
  """.
  -spec delete_child(SupRef, Id) -> Result.

  -doc """
  Returns the child specification map for the child identified by Id under supervisor SupRef. The returned map contains all keys, both mandatory and optional.
  Types: `SupRef :: sup_ref(), Id :: pid() | child_id(), Result :: {ok, child_spec()} | {error, Error}, Error :: not_found`.
  """.
  -spec get_childspec(SupRef, Id) -> Result.

  -doc """
  Tells supervisor SupRef to restart a child process corresponding to the child specification identified by Id. The child specification must exist, and the corresponding child process must not be running.
  Types: `SupRef :: sup_ref(), Id :: child_id(), Result :: {ok, Child :: child()} | {ok, Child :: child(), Info :: term()} | {error, Error}, Error :: running | restarting | not_found | simple_one_for_one | term()`.
  """.
  -spec restart_child(SupRef, Id) -> Result.

  -doc """
  Dynamically adds a child specification to supervisor SupRef, which starts the corresponding child process.
  Types: `SupRef :: sup_ref(), ChildSpec :: child_spec(); (SupRef, ExtraArgs) -> startchild_ret() when SupRef :: sup_ref(), ExtraArgs :: [term()]`.
  """.
  -spec start_child(SupRef, ChildSpec) -> startchild_ret().

  -doc """
  Creates a nameless supervisor process as part of a supervision tree.
  Types: `Module :: module(), Args :: term()`.
  """.
  -spec start_link(Module, Args) -> startlink_ret().

  -doc """
  Creates a supervisor process as part of a supervision tree.
  Types: `SupName :: sup_name(), Module :: module(), Args :: term()`.
  """.
  -spec start_link(SupName, Module, Args) -> startlink_ret().

  -doc """
  Equivalent to stop(SupRef, normal, infinity).
  """.
  -spec stop(SupRef :: sup_ref()) -> ok.

  -doc """
  Stop a supervisor.
  """.
  -spec stop(SupRef :: sup_ref(), Reason :: term(), Timeout :: timeout()) -> ok.

  -doc """
  Tells supervisor SupRef to terminate the specified child.
  Types: `SupRef :: sup_ref(), Id :: pid() | child_id(), Result :: ok | {error, Error}, Error :: not_found | simple_one_for_one`.
  """.
  -spec terminate_child(SupRef, Id) -> Result.

  -doc """
  Returns information about the child specification and child process identified by the given Id.
  Types: `SupRef :: sup_ref(), Id :: pid() | child_id(), Result :: {ok, {Id, Child, Type, Modules}} | {error, Error}, Child :: child() | restarting, Type :: worker(), Modules :: modules(), Error :: not_found`.
  """.
  -spec which_child(SupRef, Id) -> Result.

  -doc """
  Returns a newly created list with information about all child specifications and child processes belonging to supervisor SupRef.
  Types: `SupRef :: sup_ref(), Id :: child_id() | undefined, Child :: child() | restarting, Type :: worker(), Modules :: modules()`.
  """.
  -spec which_children(SupRef) -> [{Id, Child, Type, Modules}].
