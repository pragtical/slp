-doc """
Erlang/OTP kernel module. Call its exports as `seq_trace:Function(Args)`.
""".
-module(seq_trace).

  -doc """
  Returns the pid, port identifier or tracer module of the current system tracer or false if no system tracer is activated.
  Types: `Tracer :: tracer()`.
  """.
  -spec get_system_tracer() -> Tracer.

  -doc """
  Returns the value of the trace token for the calling process. If [] is returned, it means that tracing is not active. Any other value returned is the value of an active trace token. The value returned can be used as input to the set_token/1 function.
  """.
  -spec get_token() -> [] | token().

  -doc """
  Returns the value of the trace token component Component. See set_token/2 for possible values of Component and Val.
  Types: `Component :: component(), Val :: value()`.
  """.
  -spec get_token(Component) -> [] | {Component, Val}.

  -doc """
  Puts the Erlang term TraceInfo into the sequential trace output if the calling process currently is executing within a sequential trace and the print flag of the trace token is set.
  Types: `TraceInfo :: term()`.
  """.
  -spec print(TraceInfo) -> ok.

  -doc """
  Same as print/1 with the additional condition that TraceInfo is output only if Label is equal to the label component of the trace token.
  Types: `Label :: integer(), TraceInfo :: term()`.
  """.
  -spec print(Label, TraceInfo) -> ok.

  -doc """
  Sets the trace token to empty for all processes on the local node. The process internal counters used to create the serial of the trace token is set to 0. The trace token is set to empty for all messages in message queues. Together this will effectively stop all ongoing sequential tracing in the local node.
  """.
  -spec reset_trace() -> true.

  -doc """
  Sets the system tracer. The system tracer can be either a process, port or tracer module denoted by Tracer. Returns the previous value (which can be false if no system tracer is active).
  Types: `Tracer :: tracer(), OldTracer :: tracer()`.
  """.
  -spec set_system_tracer(Tracer) -> OldTracer.

  -doc """
  Sets the trace token for the calling process to Token. If Token == [] then tracing is disabled, otherwise Token should be an Erlang term returned from get_token/0 or set_token/1. set_token/1 can be used to temporarily exclude message passing from the trace by setting the trace token to empty like this:
  Types: `Token :: [] | token(), PreviousToken :: [] | token()`.
  """.
  -spec set_token(Token) -> PreviousToken | ok.

  -doc """
  Sets the individual Component of the trace token to Val. Returns the previous value of the component.
  Types: `Component :: component(), Val :: value(), OldVal :: value()`.
  """.
  -spec set_token(Component, Val) -> OldVal.
