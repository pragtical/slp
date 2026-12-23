-doc """
Erlang/OTP kernel module. Call its exports as `erl_debugger:Function(Args)`.
""".
-module(erl_debugger).

  -doc """
  Sets or clear a breakpoint on the given Module/Line.
  Types: `Module :: module(), Line :: pos_integer(), Flag :: boolean(), Reason :: {unsupported, Module | Line} | {badkey, Module | Line}`.
  """.
  -spec breakpoint(Module, Line, Flag) -> ok | {error, Reason}.

  -doc """
  Returns information on available breakpoints for a module.
  Types: `Module :: module(), Result :: #{Fun => #{Line => boolean()}}, Fun :: {atom(), arity()}, Line :: pos_integer(), Reason :: badkey`.
  """.
  -spec breakpoints(Module) -> {ok, Result} | {error, Reason}.

  -doc """
  Returns information on available breakpoints for a given function. .
  Types: `Module :: module(), FunName :: atom(), Arity :: arity(), Result :: #{Line => boolean()}, Line :: pos_integer(), Reason :: {badkey, module() | {FunName, Arity}}`.
  """.
  -spec breakpoints(Module, FunName, Arity) -> {ok, Result} | {error, Reason}.

  -doc """
  Returns the instrumentations that will be applied on module loading.
  """.
  -spec instrumentations() -> #{instrumentation() => boolean()}.

  -doc """
  Gets the value of a slot in a suspended process stack-frame.
  Types: `Pid :: pid(), FrameNo :: pos_integer(), Slot :: non_neg_integer(), MaxSize :: non_neg_integer()`.
  """.
  -spec peek_stack_frame_slot(Pid, FrameNo, Slot, MaxSize) -> running | undefined | stack_frame_slot().

  -doc """
  Get the value of an X register for a suspended process.
  Types: `Pid :: pid(), Reg :: non_neg_integer(), MaxSize :: non_neg_integer()`.
  """.
  -spec peek_xreg(Pid, Reg, MaxSize) -> running | undefined | reg_val().

  -doc """
  Register the given process as the debugger.
  Types: `Pid :: pid()`.
  """.
  -spec register(Pid) -> {ok, session()} | {error, already_exists}.

  -doc """
  Get the all the stack-frames for a suspended process.
  Types: `Pid :: pid(), MaxTermSize :: non_neg_integer()`.
  """.
  -spec stack_frames(Pid, MaxTermSize) -> running | [stack_frame()].

  -doc """
  Returns true if the emulator supports debugging.
  """.
  -spec supported() -> boolean().

  -doc """
  Updates the instrumentations that will be applied on module loading.
  Types: `Toggle :: #{instrumentation() => boolean()}`.
  """.
  -spec toggle_instrumentations(Toggle) -> ok.

  -doc """
  Unregisters the given process.
  Types: `Pid :: pid(), Session :: session()`.
  """.
  -spec unregister(Pid, Session) -> ok.

  -doc """
  Returns the pid of the registered debugger.
  """.
  -spec whereis() -> undefined | pid().

  -doc """
  Get the number of X registers currently in use by a suspended process.
  Types: `Pid :: pid()`.
  """.
  -spec xregs_count(Pid) -> running | non_neg_integer().
