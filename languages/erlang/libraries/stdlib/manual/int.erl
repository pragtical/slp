-doc """
Erlang/OTP debugger module. Call its exports as `int:Function(Args)`.
""".
-module(int).

  -doc """
  Sets the trigger action of the breakpoint at Line in Module to Action.
  Types: `Module :: module(), Line :: integer(), Action :: enable | disable | delete`.
  """.
  -spec action_at_break(Module, Line, Action) -> ok.

  -doc """
  Gets all breakpoints.
  Types: `Break :: {Point, Options}, Point :: {Module, Line}, Module :: module(), Line :: integer(), Options :: [Status | Trigger | null | Cond], Status :: active | inactive, Trigger :: enable | disable | delete, Cond :: null | Function, Function :: {Module, Name}, Name :: atom()`.
  """.
  -spec all_breaks() -> [Break].

  -doc """
  Gets all breakpoints in module Module.
  Types: `Break :: {Point, Options}, Point :: {Module, Line}, Module :: module(), Line :: integer(), Options :: [Status | Trigger | null | Cond], Status :: active | inactive, Trigger :: enable | disable | delete, Cond :: null | Function, Function :: {Module, Name}, Name :: atom()`.
  """.
  -spec all_breaks(Module) -> [Break].

  -doc """
  Gets how to attach automatically to a process executing code in interpreted modules.
  Types: `Flags :: [init | break | exit], Function :: {Module, Name, Args}, Module :: module(), Name :: atom(), Args :: [term()]`.
  """.
  -spec auto_attach() -> false | {Flags, Function}.

  -doc """
  Disables auto attach.
  """.
  -spec auto_attach(false) -> term().

  -doc """
  Sets when and how to attach automatically to a process executing code in interpreted modules.
  Types: `Flags :: [init | break | exit], Function :: {Module, Name, Args}, Module :: module(), Name :: atom(), Args :: [term()]`.
  """.
  -spec auto_attach(Flags, Function) -> term().

  -doc """
  Creates a breakpoint at Line in Module.
  Types: `Module :: module(), Line :: integer()`.
  """.
  -spec break(Module, Line) -> ok | {error, break_exists}.

  -doc """
  Creates a breakpoint at the first line of every clause of function Module:Name/Arity.
  Types: `Module :: module(), Name :: atom(), Arity :: integer()`.
  """.
  -spec break_in(Module, Name, Arity) -> ok | {error, function_not_found}.

  -doc """
  Clears information about processes executing interpreted code by removing all information about terminated processes.
  """.
  -spec clear() -> ok.

  -doc """
  Resumes process execution for Pid.
  """.
  -spec continue(Pid :: pid()) -> ok | {error, not_interpreted}.

  -doc """
  Resumes process execution for c:pid(X, Y, Z).
  Types: `X :: integer(), Y :: integer(), Z :: integer()`.
  """.
  -spec continue(X, Y, Z) -> ok | {error, not_interpreted}.

  -doc """
  Deletes the breakpoints at the first line of every clause of function Module:Name/Arity.
  Types: `Module :: module(), Name :: atom(), Arity :: integer()`.
  """.
  -spec del_break_in(Module, Name, Arity) -> ok | {error, function_not_found}.

  -doc """
  Deletes the breakpoint at Line in Module.
  Types: `Module :: module(), Line :: integer()`.
  """.
  -spec delete_break(Module, Line) -> ok.

  -doc """
  Makes the breakpoint at Line in Module inactive.
  Types: `Module :: module(), Line :: integer()`.
  """.
  -spec disable_break(Module, Line) -> ok.

  -doc """
  Makes the breakpoint at Line in Module active.
  Types: `Module :: module(), Line :: integer()`.
  """.
  -spec enable_break(Module, Line) -> ok.

  -doc """
  Returns the source code filename File for an interpreted module Module.
  Types: `Module :: module(), File :: file:filename_all()`.
  """.
  -spec file(Module) -> File | {error, not_loaded}.

  -doc """
  Retrieves the binding of Var from Bindings.
  Types: `Var :: atom(), Bindings :: term(), Value :: term()`.
  """.
  -spec get_binding(Var, Bindings) -> {value, Value} | unbound.

  -doc """
  Interprets the specified module(s) on the local node.
  Types: `AbsModules :: [AbsModule, ...], AbsModule :: Module | File, Module :: module(), File :: file:name_all(), Result :: AbsModuleResult | AbsModulesResult, AbsModuleResult :: {module, Module} | error, AbsModulesResult :: ok`.
  """.
  -spec i(AbsModules | AbsModule) -> Result.

  -doc """
  Checks if a module can be interpreted.
  Types: `AbsModule :: Module | File, Module :: module(), File :: file:name_all(), Reason :: no_src | no_beam | no_debug_info | badarg | {app, App}, App :: atom()`.
  """.
  -spec interpretable(AbsModule) -> true | {error, Reason}.

  -doc """
  Returns a list with all interpreted modules.
  Types: `Module :: module()`.
  """.
  -spec interpreted() -> [Module].

  -doc """
  Stops interpreting the specified module on the local node.
  Types: `AbsModule :: Module | File | [Module | File], Module :: module(), File :: file:name_all()`.
  """.
  -spec n(AbsModule) -> ok.

  -doc """
  Interprets the specified module(s) on all known nodes.
  Types: `AbsModules :: [AbsModule], AbsModule :: Module | File, Module :: module(), File :: file:name_all(), Result :: AbsModuleResult | AbsModulesResult, AbsModuleResult :: {module, Module} | error, AbsModulesResult :: ok`.
  """.
  -spec ni(AbsModules | AbsModule) -> Result.

  -doc """
  Stops interpreting the specified module on all known nodes.
  Types: `AbsModule :: Module | File | [Module | File], Module :: module(), File :: file:name_all()`.
  """.
  -spec nn(AbsModule) -> ok.

  -doc """
  Deletes all breakpoints.
  """.
  -spec no_break() -> ok.

  -doc """
  Deletes all breakpoints in Module.
  """.
  -spec no_break(Module :: term()) -> ok.

  -doc """
  Gets information about all processes executing interpreted code.
  Types: `Snapshot :: {Pid, Function, Status, Info}, Pid :: pid(), Function :: {Module, Name, Args}, Module :: module(), Name :: atom(), Args :: [term()], Status :: idle | running | waiting | break | exit | no_conn, Info :: {} | {Module, Line} | ExitReason, Line :: integer(), ExitReason :: term()`.
  """.
  -spec snapshot() -> [Snapshot].

  -doc """
  Gets how to save call frames in the stack.
  Types: `Flag :: all | no_tail | false`.
  """.
  -spec stack_trace() -> Flag.

  -doc """
  Sets how to save call frames in the stack.
  Types: `Flag :: all | no_tail | false`.
  """.
  -spec stack_trace(Flag) -> term().

  -doc """
  Sets the conditional test of the breakpoint at Line in Module to Function.
  Types: `Module :: module(), Line :: integer(), Function :: {Module, Name}, Name :: atom()`.
  """.
  -spec test_at_break(Module, Line, Function) -> ok.
