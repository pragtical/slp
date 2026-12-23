-doc """
Erlang/OTP os_mon module. Call its exports as `nteventlog:Function(Args)`.
""".
-module(nteventlog).

  -doc """
  Equivalent to start_link(Identifier, MFA) except that no link is created between nteventlog and the calling process.
  Types: `Identifier :: string() | atom(), MFA :: {Mod, Func, Args}, Mod :: atom(), Func :: atom(), Args :: [term()], Result :: {ok, Pid} | {error, {already_started, Pid}}, Pid :: pid()`.
  """.
  -spec start(Identifier, MFA) -> Result.

  -doc """
  This function starts the standalone nteventlog process and, if start_link/2 is used, links to it.
  Types: `Identifier :: string() | atom(), MFA :: {Mod, Func, Args}, Mod :: atom(), Func :: atom(), Args :: [term()], Result :: {ok, Pid} | {error, {already_started, Pid}}, Pid :: pid()`.
  """.
  -spec start_link(Identifier, MFA) -> Result.

  -doc """
  Stops nteventlog. Usually only used during development. The server does not have to be shut down gracefully to maintain its state.
  """.
  -spec stop() -> stopped.
