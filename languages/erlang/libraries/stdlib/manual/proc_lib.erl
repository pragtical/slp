-doc """
Erlang/OTP stdlib module. Call its exports as `proc_lib:Function(Args)`.
""".
-module(proc_lib).

  -doc """
  Equivalent to format(CrashReport, latin1).
  Types: `CrashReport :: [term()]`.
  """.
  -spec format(CrashReport) -> string().

  -doc """
  Call `proc_lib:format(CrashReport, Encoding)` in the proc_lib module.
  Types: `CrashReport :: [term()], Encoding :: latin1 | unicode | utf8`.
  """.
  -spec format(CrashReport, Encoding) -> string().

  -doc """
  Call `proc_lib:format(CrashReport, Encoding, Depth)` in the proc_lib module.
  Types: `CrashReport :: [term()], Encoding :: latin1 | unicode | utf8, Depth :: unlimited | pos_integer()`.
  """.
  -spec format(CrashReport, Encoding, Depth) -> string().

  -doc """
  Returns either undefined or the label for the process Pid set with proc_lib:set_label/1.
  Types: `Pid :: pid()`.
  """.
  -spec get_label(Pid) -> undefined | term().

  -doc """
  This function does the same as (and does call) the hibernate/3 BIF, but ensures that exception handling and logging continues to work as expected when the process wakes up.
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec hibernate(Module, Function, Args) -> no_return().

  -doc """
  Equivalent to init_ack(Parent, Ret) where Parent is the process that called start/5.
  Types: `Ret :: term()`.
  """.
  -spec init_ack(Ret) -> ok.

  -doc """
  This function must only be used by a process that has been started by a start[_link|_monitor]/3,4,5 function. It tells Parent that the process has initialized itself and started.
  Types: `Parent :: pid(), Ret :: term()`.
  """.
  -spec init_ack(Parent, Ret) -> ok.

  -doc """
  Equivalent to init_fail(Parent, Return, Exception) where Parent is the process that called start/5.
  """.
  -spec init_fail(Return :: term(), Exception :: exception()) -> no_return().

  -doc """
  This function must only be used by a process that has been started by a start[_link|_monitor]/3,4,5 function. It tells Parent that the process has failed to initialize, and immediately raises an exception according to Exception. The start function then returns Ret.
  """.
  -spec init_fail(Parent :: pid(), Return :: term(), Exception :: exception()) -> no_return().

  -doc """
  Extracts the initial call of a process that was started using one of the spawn or start functions in this module. Process can either be a pid, an integer tuple (from which a pid can be created), or the process information of a process Pid fetched through an erlang:process_info(Pid) function call.
  Types: `Process :: dict_or_pid(), Module :: module(), Function :: atom(), Args :: [atom()]`.
  """.
  -spec initial_call(Process) -> {Module, Function, Args} | false.

  -doc """
  Set a label for the current process. The primary purpose is to aid in debugging unregistered processes. The process label can be used in tools and crash reports to identify processes but it doesn't have to be unique or an atom, as a registered name needs to be. The process label can be any term, for example {worker_process, 1..N}.
  Types: `Label :: term()`.
  """.
  -spec set_label(Label) -> ok.

  -doc """
  Equivalent to spawn(erlang, apply, [Fun, []]).
  Types: `Fun :: function()`.
  """.
  -spec spawn(Fun) -> pid().

  -doc """
  Equivalent to spawn(Node, erlang, apply, [Fun, []]).
  Types: `Node :: node(), Fun :: function()`.
  """.
  -spec spawn(Node, Fun) -> pid().

  -doc """
  Equivalent to spawn(node(), Module, Function, Args).
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn(Module, Function, Args) -> pid().

  -doc """
  Spawns a new process and initializes it as described in the beginning of this manual page. The process is spawned using the spawn BIFs.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn(Node, Module, Function, Args) -> pid().

  -doc """
  Equivalent to spawn_link(erlang, apply, [Fun, []]).
  Types: `Fun :: function()`.
  """.
  -spec spawn_link(Fun) -> pid().

  -doc """
  Equivalent to spawn_link(Node, erlang, apply, [Fun, []]).
  Types: `Node :: node(), Fun :: function()`.
  """.
  -spec spawn_link(Node, Fun) -> pid().

  -doc """
  Equivalent to spawn_link(node(), Module, Function, Args).
  Types: `Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn_link(Module, Function, Args) -> pid().

  -doc """
  Spawns a new process and initializes it as described in the beginning of this manual page. The process is spawned using the spawn_link BIFs.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()]`.
  """.
  -spec spawn_link(Node, Module, Function, Args) -> pid().

  -doc """
  Equivalent to spawn_opt(erlang, apply, [Fun, []], SpawnOpts).
  Types: `Fun :: function(), SpawnOpts :: [erlang:spawn_opt_option()]`.
  """.
  -spec spawn_opt(Fun, SpawnOpts) -> pid() | {pid(), reference()}.

  -doc """
  Equivalent to spawn_opt(Node, erlang, apply, [Fun, []], SpawnOpts).
  Types: `Node :: node(), Fun :: function(), SpawnOpts :: [erlang:spawn_opt_option()]`.
  """.
  -spec spawn_opt(Node, Fun, SpawnOpts) -> pid() | {pid(), reference()}.

  -doc """
  Equivalent to spawn_opt(node(), Module, Function, Args, SpawnOpts).
  Types: `Module :: module(), Function :: atom(), Args :: [term()], SpawnOpts :: [erlang:spawn_opt_option()]`.
  """.
  -spec spawn_opt(Module, Function, Args, SpawnOpts) -> pid() | {pid(), reference()}.

  -doc """
  Spawns a new process and initializes it as described in the beginning of this manual page. The process is spawned using the erlang:spawn_opt BIFs.
  Types: `Node :: node(), Module :: module(), Function :: atom(), Args :: [term()], SpawnOpts :: [erlang:spawn_opt_option()]`.
  """.
  -spec spawn_opt(Node, Module, Function, Args, SpawnOpts) -> pid() | {pid(), reference()}.

  -doc """
  Equivalent to start(Module, Function, Args, infinity).
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Ret :: term() | {error, Reason :: term()}`.
  """.
  -spec start(Module, Function, Args) -> Ret.

  -doc """
  Equivalent to start(Module, Function, Args, Time, []).
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Time :: timeout(), Ret :: term() | {error, Reason :: term()}`.
  """.
  -spec start(Module, Function, Args, Time) -> Ret.

  -doc """
  Starts a new process synchronously. Spawns the process and waits for it to start.
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Time :: timeout(), SpawnOpts :: [start_spawn_option()], Ret :: term() | {error, Reason :: term()}`.
  """.
  -spec start(Module, Function, Args, Time, SpawnOpts) -> Ret.

  -doc """
  Equivalent to start_link(Module, Function, Args, infinity).
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Ret :: term() | {error, Reason :: term()}`.
  """.
  -spec start_link(Module, Function, Args) -> Ret.

  -doc """
  Equivalent to start_link(Module, Function, Args, Time, []).
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Time :: timeout(), Ret :: term() | {error, Reason :: term()}`.
  """.
  -spec start_link(Module, Function, Args, Time) -> Ret.

  -doc """
  Starts a new process synchronously. Spawns the process and waits for it to start. A link is atomically set on the newly spawned process.
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Time :: timeout(), SpawnOpts :: [start_spawn_option()], Ret :: term() | {error, Reason :: term()}`.
  """.
  -spec start_link(Module, Function, Args, Time, SpawnOpts) -> Ret.

  -doc """
  Equivalent to start_monitor(Module, Function, Args, infinity).
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Mon :: reference(), Ret :: term() | {error, Reason :: term()}`.
  """.
  -spec start_monitor(Module, Function, Args) -> {Ret, Mon}.

  -doc """
  Equivalent to start_monitor(Module, Function, Args, Time, []).
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Time :: timeout(), Mon :: reference(), Ret :: term() | {error, Reason :: term()}`.
  """.
  -spec start_monitor(Module, Function, Args, Time) -> {Ret, Mon}.

  -doc """
  Starts a new process synchronously. Spawns the process and waits for it to start. A monitor is atomically set on the newly spawned process.
  Types: `Module :: module(), Function :: atom(), Args :: [term()], Time :: timeout(), SpawnOpts :: [start_spawn_option()], Mon :: reference(), Ret :: term() | {error, Reason :: term()}`.
  """.
  -spec start_monitor(Module, Function, Args, Time, SpawnOpts) -> {Ret, Mon}.

  -doc """
  Equivalent to stop(Process, normal, infinity).
  Types: `Process :: pid() | RegName | {RegName, node()}, RegName :: atom()`.
  """.
  -spec stop(Process) -> ok.

  -doc """
  Orders the process to exit with the specified Reason and waits for it to terminate.
  Types: `Process :: pid() | RegName | {RegName, node()}, RegName :: atom(), Reason :: term(), Timeout :: timeout()`.
  """.
  -spec stop(Process, Reason, Timeout) -> ok.

  -doc """
  This function is used by functions c:i/0 and c:regs/0 to present process information.
  Types: `Process :: dict_or_pid(), Module :: module(), Function :: atom(), Arity :: byte()`.
  """.
  -spec translate_initial_call(Process) -> {Module, Function, Arity}.
