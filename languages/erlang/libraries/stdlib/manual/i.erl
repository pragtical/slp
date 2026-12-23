-doc """
Erlang/OTP debugger module. Call its exports as `i:Function(Args)`.
""".
-module(i).

  -doc """
  Prints help for using the functions in this module.
  """.
  -spec help() -> ok.

  -doc """
  Attaches to the debugged process Pid.
  Types: `Pid :: pid()`.
  """.
  -spec ia(Pid) -> ok | no_proc.

  -doc """
  Attaches to the debugged process Pid.
  Types: `Pid :: pid(), Function :: {Module, Name}, Module :: module(), Name :: atom()`.
  """.
  -spec ia(Pid, Function) -> ok | no_proc.

  -doc """
  Equivalent to ia(Pid), where Pid is the result of calling the shell function pid(X, Y, Z).
  Types: `X :: integer(), Y :: integer(), Z :: integer()`.
  """.
  -spec ia(X, Y, Z) -> ok | no_proc.

  -doc """
  Equivalent to ia(Pid, Function), where Pid is the result of calling the shell function pid(X, Y, Z).
  Types: `X :: integer(), Y :: integer(), Z :: integer(), Function :: {Module, Name}, Module :: module(), Name :: atom()`.
  """.
  -spec ia(X, Y, Z, Function) -> ok | no_proc.

  -doc """
  Sets when to attach to a debugged process automatically.
  Types: `Flags :: [init | break | exit]`.
  """.
  -spec iaa(Flags) -> true.

  -doc """
  Sets when and how to attach to a debugged process automatically.
  Types: `Flags :: [init | break | exit], Function :: {Module, Name, Args}, Module :: module(), Name :: atom(), Args :: [term()]`.
  """.
  -spec iaa(Flags, Function) -> true.

  -doc """
  Creates a breakpoint at Line in Module.
  Types: `Module :: module(), Line :: integer()`.
  """.
  -spec ib(Module, Line) -> ok | {error, break_exists}.

  -doc """
  Creates breakpoints at the first line of every clause of function Module:Name/Arity.
  Types: `Module :: module(), Name :: atom(), Arity :: integer()`.
  """.
  -spec ib(Module, Name, Arity) -> ok | {error, function_not_found}.

  -doc """
  Sets the trigger action of the breakpoint at Line in Module to Action.
  Types: `Module :: module(), Line :: integer(), Action :: enable | disable | delete`.
  """.
  -spec iba(Module, Line, Action) -> ok.

  -doc """
  Sets the conditional test of the breakpoint at Line in Module to Function.
  Types: `Module :: module(), Line :: integer(), Function :: {Module, Name}, Name :: atom()`.
  """.
  -spec ibc(Module, Line, Function) -> ok.

  -doc """
  Makes the breakpoint at Line in Module inactive.
  Types: `Module :: module(), Line :: integer()`.
  """.
  -spec ibd(Module, Line) -> ok.

  -doc """
  Makes the breakpoint at Line in Module active.
  Types: `Module :: module(), Line :: integer()`.
  """.
  -spec ibe(Module, Line) -> ok.

  -doc """
  Clears information about processes executing interpreted code by removing all information about terminated processes.
  """.
  -spec ic() -> ok.

  -doc """
  Interprets the specified module(s) on the local node.
  Types: `AbsModules :: [AbsModule, ...], AbsModule :: Module | File, Module :: module(), File :: file:name_all(), Result :: AbsModuleResult | AbsModulesResult, AbsModuleResult :: {module, Module} | error, AbsModulesResult :: ok`.
  """.
  -spec ii(AbsModules | AbsModule) -> Result.

  -doc """
  Makes a printout of all interpreted modules.
  """.
  -spec il() -> ok.

  -doc """
  Starts a new graphical Monitor window.
  """.
  -spec im() -> pid().

  -doc """
  Interprets the specified module(s) on all known nodes.
  Types: `AbsModules :: [AbsModule], AbsModule :: Module | File, Module :: module(), File :: file:name_all(), Result :: AbsModuleResult | AbsModulesResult, AbsModuleResult :: {module, Module} | error, AbsModulesResult :: ok`.
  """.
  -spec ini(AbsModules | AbsModule) -> Result.

  -doc """
  Stops interpreting the specified module on all known nodes.
  Types: `AbsModule :: Module | File, Module :: module(), File :: file:name_all()`.
  """.
  -spec inq(AbsModule) -> ok.

  -doc """
  Prints the current status of all interpreted processes.
  """.
  -spec ip() -> ok.

  -doc """
  Prints all existing breakpoints.
  """.
  -spec ipb() -> ok.

  -doc """
  Prints all existing breakpoints in Module.
  Types: `Module :: module()`.
  """.
  -spec ipb(Module) -> ok.

  -doc """
  Stops interpreting the specified module on the local node.
  Types: `AbsModule :: Module | File, Module :: module(), File :: file:name_all()`.
  """.
  -spec iq(AbsModule) -> ok.

  -doc """
  Deletes all breakpoints in all interpreted modules.
  """.
  -spec ir() -> ok.

  -doc """
  Deletes all breakpoints in Module.
  Types: `Module :: module()`.
  """.
  -spec ir(Module) -> ok.

  -doc """
  Deletes the breakpoint at Line in Module.
  Types: `Module :: module(), Line :: integer()`.
  """.
  -spec ir(Module, Line) -> ok.

  -doc """
  Deletes the breakpoints at the first line of every clause of function Module:Name/Arity.
  Types: `Module :: module(), Name :: atom(), Arity :: integer()`.
  """.
  -spec ir(Module, Name, Arity) -> ok | {error, function_not_found}.

  -doc """
  Sets how to save call frames in the stack.
  Types: `Flag :: all | no_tail | false`.
  """.
  -spec ist(Flag) -> true.

  -doc """
  Returns the current version of the interpreter (Debugger).
  """.
  -spec iv() -> atom().
