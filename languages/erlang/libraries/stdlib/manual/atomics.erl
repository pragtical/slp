-doc """
Erlang/OTP erts module. Call its exports as `atomics:Function(Args)`.
""".
-module(atomics).

  -doc """
  Add Incr to atomic.
  Types: `Ref :: atomics_ref(), Ix :: pos_integer(), Incr :: integer()`.
  """.
  -spec add(Ref, Ix, Incr) -> ok.

  -doc """
  Atomically add Incr to atomic and return the result.
  Types: `Ref :: atomics_ref(), Ix :: pos_integer(), Incr :: integer()`.
  """.
  -spec add_get(Ref, Ix, Incr) -> integer().

  -doc """
  Atomically compare the atomic with Expected, and if those are equal, set atomic to Desired.
  Types: `Ref :: atomics_ref(), Ix :: pos_integer(), Expected :: integer(), Desired :: integer()`.
  """.
  -spec compare_exchange(Ref, Ix, Expected, Desired) -> ok | integer().

  -doc """
  Atomically replace the value of the atomic with Desired and return the previous value.
  Types: `Ref :: atomics_ref(), Ix :: pos_integer(), Desired :: integer()`.
  """.
  -spec exchange(Ref, Ix, Desired) -> integer().

  -doc """
  Read atomic value.
  Types: `Ref :: atomics_ref(), Ix :: pos_integer()`.
  """.
  -spec get(Ref, Ix) -> integer().

  -doc """
  Return information about an atomic array in a map.
  Types: `Ref :: atomics_ref(), Info :: #{size := Size, max := Max, min := Min, memory := Memory}, Size :: non_neg_integer(), Max :: integer(), Min :: integer(), Memory :: non_neg_integer()`.
  """.
  -spec info(Ref) -> Info.

  -doc """
  Create a new array of Arity number of atomics. All atomics in the array are initially set to zero.
  Types: `Arity :: pos_integer(), Opts :: [Opt], Opt :: {signed, boolean()}`.
  """.
  -spec new(Arity, Opts) -> atomics_ref().

  -doc """
  Set atomic to Value.
  Types: `Ref :: atomics_ref(), Ix :: pos_integer(), Value :: integer()`.
  """.
  -spec put(Ref, Ix, Value) -> ok.

  -doc """
  Subtract Decr from atomic.
  Types: `Ref :: atomics_ref(), Ix :: pos_integer(), Decr :: integer()`.
  """.
  -spec sub(Ref, Ix, Decr) -> ok.

  -doc """
  Atomically subtract Decr from atomic and return the result.
  Types: `Ref :: atomics_ref(), Ix :: pos_integer(), Decr :: integer()`.
  """.
  -spec sub_get(Ref, Ix, Decr) -> integer().
