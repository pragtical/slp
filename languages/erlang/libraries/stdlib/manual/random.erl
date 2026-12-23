-doc """
Erlang/OTP stdlib module. Call its exports as `random:Function(Args)`.
""".
-module(random).

  -doc """
  Seeds random number generation with default (fixed) values in the process dictionary and returns the old state.
  """.
  -spec seed() -> ran().

  -doc """
  seed({A1, A2, A3}) is equivalent to seed(A1, A2, A3).
  Types: `SValue :: {A1, A2, A3} | integer(), A1 :: integer(), A2 :: integer(), A3 :: integer()`.
  """.
  -spec seed(SValue) -> undefined | ran().

  -doc """
  Seeds random number generation with integer values in the process dictionary and returns the old state.
  Types: `A1 :: integer(), A2 :: integer(), A3 :: integer()`.
  """.
  -spec seed(A1, A2, A3) -> undefined | ran().

  -doc """
  Returns the default state.
  """.
  -spec seed0() -> ran().

  -doc """
  Returns a random float uniformly distributed between 0.0 and 1.0, updating the state in the process dictionary.
  """.
  -spec uniform() -> float().

  -doc """
  Returns, for a specified integer N >= 1, a random integer uniformly distributed between 1 and N, updating the state in the process dictionary.
  Types: `N :: pos_integer()`.
  """.
  -spec uniform(N) -> pos_integer().

  -doc """
  Returns, for a specified state, a random float uniformly distributed between 0.0 and 1.0, and a new state.
  Types: `State0 :: ran(), State1 :: ran()`.
  """.
  -spec uniform_s(State0) -> {float(), State1}.

  -doc """
  Returns, for a specified integer N >= 1 and a state, a random integer uniformly distributed between 1 and N, and a new state.
  Types: `N :: pos_integer(), State0 :: ran(), State1 :: ran()`.
  """.
  -spec uniform_s(N, State0) -> {integer(), State1}.
