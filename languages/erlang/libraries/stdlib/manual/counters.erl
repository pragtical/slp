-doc """
Erlang/OTP erts module. Call its exports as `counters:Function(Args)`.
""".
-module(counters).

  -doc """
  Add Incr to counter at index Ix.
  Types: `Ref :: counters_ref(), Ix :: pos_integer(), Incr :: integer()`.
  """.
  -spec add(Ref, Ix, Incr) -> ok.

  -doc """
  Read counter value.
  Types: `Ref :: counters_ref(), Ix :: pos_integer()`.
  """.
  -spec get(Ref, Ix) -> integer().

  -doc """
  Return information about a counter array in a map.
  Types: `Ref :: counters_ref(), Info :: #{size := Size, memory := Memory}, Size :: non_neg_integer(), Memory :: non_neg_integer()`.
  """.
  -spec info(Ref) -> Info.

  -doc """
  Create a new counter array of Size counters. All counters in the array are initially set to zero.
  Types: `Size :: pos_integer(), Opts :: [Opt], Opt :: atomics | write_concurrency`.
  """.
  -spec new(Size, Opts) -> counters_ref().

  -doc """
  Write Value to counter at index Ix.
  Types: `Ref :: counters_ref(), Ix :: pos_integer(), Value :: integer()`.
  """.
  -spec put(Ref, Ix, Value) -> ok.

  -doc """
  Subtract Decr from counter at index Ix.
  Types: `Ref :: counters_ref(), Ix :: pos_integer(), Decr :: integer()`.
  """.
  -spec sub(Ref, Ix, Decr) -> ok.
