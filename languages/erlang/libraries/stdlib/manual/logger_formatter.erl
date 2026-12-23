-doc """
Erlang/OTP kernel module. Call its exports as `logger_formatter:Function(Args)`.
""".
-module(logger_formatter).

  -doc """
  The function is called by Logger when the formatter configuration for a handler is set or modified. It returns ok if the configuration is valid, and {error,term()} if it is faulty.
  Types: `Config :: config()`.
  """.
  -spec check_config(Config) -> ok | {error, term()}.

  -doc """
  This the formatter callback function to be called from handlers.
  Types: `LogEvent :: logger:log_event(), Config :: config()`.
  """.
  -spec format(LogEvent, Config) -> unicode:chardata().
