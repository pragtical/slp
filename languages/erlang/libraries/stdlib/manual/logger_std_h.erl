-doc """
Erlang/OTP kernel module. Call its exports as `logger_std_h:Function(Args)`.
""".
-module(logger_std_h).

  -doc """
  Write buffered data to disk.
  Types: `Name :: atom(), Reason :: handler_busy | {badarg, term()}`.
  """.
  -spec filesync(Name) -> ok | {error, Reason}.
