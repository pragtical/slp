-doc """
Erlang/OTP stdlib module. Call its exports as `supervisor_bridge:Function(Args)`.
""".
-module(supervisor_bridge).

  -doc """
  Creates a nameless supervisor bridge process as part of a supervision tree.
  Types: `Module :: module(), Args :: term(), Result :: {ok, Pid} | ignore | {error, Error}, Error :: {already_started, Pid} | term(), Pid :: pid()`.
  """.
  -spec start_link(Module, Args) -> Result.

  -doc """
  Creates a supervisor bridge process, linked to the calling process, which calls Module:init/1 to start the subsystem.
  Types: `SupBridgeName :: {local, Name} | {global, GlobalName} | {via, Module, ViaName}, Name :: atom(), GlobalName :: term(), ViaName :: term(), Module :: module(), Args :: term(), Result :: {ok, Pid} | ignore | {error, Error}, Error :: {already_started, Pid} | term(), Pid :: pid()`.
  """.
  -spec start_link(SupBridgeName, Module, Args) -> Result.
