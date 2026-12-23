-doc """
Erlang/OTP runtime_tools module. Call its exports as `msacc:Function(Args)`.
""".
-module(msacc).

  -doc """
  This function checks whether microstate accounting is available or not.
  """.
  -spec available() -> boolean().

  -doc """
  Read a file dump produced by to_file(Filename).
  Types: `Filename :: file:name_all()`.
  """.
  -spec from_file(Filename) -> msacc_data().

  -doc """
  Prints the current microstate accounting to standard out. Equivalent to msacc:print(msacc:stats(), #{}).
  """.
  -spec print() -> ok.

  -doc """
  Equivalent to print(DataOrStats, #{}).
  Types: `DataOrStats :: msacc_data() | msacc_stats()`.
  """.
  -spec print(DataOrStats) -> ok.

  -doc """
  Print the given microstate statistics values to standard out. With many states this can be verbose. See the top of this reference manual for a brief description of what the fields mean.
  Types: `DataOrStats :: msacc_data() | msacc_stats(), Options :: msacc_print_options()`.
  """.
  -spec print(DataOrStats, Options) -> ok.

  -doc """
  Print the given microstate statistics values to the given file or device. The other arguments behave the same way as for print/2.
  Types: `FileOrDevice :: file:filename() | io:device(), DataOrStats :: msacc_data() | msacc_stats(), Options :: msacc_print_options()`.
  """.
  -spec print(FileOrDevice, DataOrStats, Options) -> ok.

  -doc """
  Reset microstate accounting counters. Returns whether is was enabled or disabled.
  """.
  -spec reset() -> boolean().

  -doc """
  Start microstate accounting. Returns whether it was previously enabled or disabled.
  """.
  -spec start() -> boolean().

  -doc """
  Resets all counters and then starts microstate accounting for the given milliseconds.
  Types: `Time :: timeout()`.
  """.
  -spec start(Time) -> true.

  -doc """
  Returns a runtime system independent version of the microstate statistics data presented by erlang:statistics(microstate_accounting). All counters have been normalized to be in microsecond resolution.
  """.
  -spec stats() -> msacc_data().

  -doc """
  Returns the system time for the given microstate statistics values. System time is the accumulated time of all threads.
  Types: `Analysis :: system_realtime | system_runtime, Stats :: msacc_data(); (Analysis, Stats) -> msacc_stats() when Analysis :: realtime | runtime, Stats :: msacc_data(); (Analysis, StatsOrData) -> msacc_data() | msacc_stats() when Analysis :: type, StatsOrData :: msacc_data() | msacc_stats()`.
  """.
  -spec stats(Analysis, Stats) -> non_neg_integer().

  -doc """
  Stop microstate accounting. Returns whether is was previously enabled or disabled.
  """.
  -spec stop() -> boolean().

  -doc """
  Dumps the current microstate statistics counters to a file that can be parsed with file:consult/1.
  Types: `Filename :: file:name_all()`.
  """.
  -spec to_file(Filename) -> ok | {error, file:posix()}.
