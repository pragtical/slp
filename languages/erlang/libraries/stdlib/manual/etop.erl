-doc """
Erlang/OTP observer module. Call its exports as `etop:Function(Args)`.
""".
-module(etop).

  -doc """
  Changes the configuration parameters of the tool during runtime. Allowed parameters are lines, interval, accumulate, and sort.
  Types: `Key :: lines | interval | accumulate | sort, Value :: term(), Reason :: term()`.
  """.
  -spec config(Key, Value) -> ok | {error, Reason}.

  -doc """
  Dumps the current display to a text file.
  Types: `File :: file:filename_all(), Reason :: term()`.
  """.
  -spec dump(File) -> ok | {error, Reason}.

  -doc """
  Displays the help of etop and its options.
  """.
  -spec help() -> ok.

  -doc """
  Starts etop. Notice that etop is preferably started with the etop script.
  """.
  -spec start() -> ok.

  -doc """
  Starts etop. To view the possible options, use help/0.
  Types: `Options :: [{Key, Value}], Key :: atom(), Value :: term()`.
  """.
  -spec start(Options) -> ok.

  -doc """
  Terminates etop.
  """.
  -spec stop() -> stop | not_started.
