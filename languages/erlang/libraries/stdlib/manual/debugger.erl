-doc """
Erlang/OTP debugger module. Call its exports as `debugger:Function(Args)`.
""".
-module(debugger).

  -doc """
  Debugs a single process.
  Types: `Module :: atom(), Name :: atom(), Args :: [term()]`.
  """.
  -spec quick(Module, Name, Args) -> term().

  -doc """
  Starts Debugger.
  """.
  -spec start() -> term().

  -doc """
  Starts Debugger.
  Types: `Mode :: local | global | wx; (File) -> term() when File :: string()`.
  """.
  -spec start(Mode) -> term().

  -doc """
  Starts Debugger.
  Types: `Mode :: local | global, File :: string()`.
  """.
  -spec start(Mode, File) -> term().
