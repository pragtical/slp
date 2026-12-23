-doc """
Erlang/OTP kernel module. Call its exports as `wrap_log_reader:Function(Args)`.
""".
-module(wrap_log_reader).

  -doc """
  Equivalent to chunk(Continuation, infinity).
  Types: `Continuation :: continuation()`.
  """.
  -spec chunk(Continuation) -> chunk_ret().

  -doc """
  Enables to efficiently read the terms that are appended to a log. Minimises disk I/O by reading 64 kilobyte chunks from the file.
  Types: `Continuation :: continuation(), N :: infinity | pos_integer()`.
  """.
  -spec chunk(Continuation, N) -> chunk_ret().

  -doc """
  Closes a log file properly.
  Types: `Continuation :: continuation(), Reason :: file:posix()`.
  """.
  -spec close(Continuation) -> ok | {error, Reason}.

  -doc """
  Equivalent to open(Filename, ...) except that the whole wrap log file is read.
  Types: `Filename :: string() | atom()`.
  """.
  -spec open(Filename) -> open_ret().

  -doc """
  Filename specifies the name of the file to be read.
  Types: `Filename :: string() | atom(), N :: integer()`.
  """.
  -spec open(Filename, N) -> open_ret().
