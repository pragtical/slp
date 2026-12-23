-doc """
Erlang/OTP stdlib module. Call its exports as `rand:Function(Args)`.
""".
-module(rand).

  -doc """
  Generate random bytes as a t:binary(), using the state in the process dictionary.
  """.
  -spec bytes(N :: non_neg_integer()) -> Bytes :: binary().

  -doc """
  Generate random bytes as a t:binary().
  """.
  -spec bytes_s(N :: non_neg_integer(), State :: state()) -> {Bytes :: binary(), NewState :: state()}.

  -doc """
  Export the seed value.
  """.
  -spec export_seed() -> undefined | export_state().

  -doc """
  Export the seed value.
  """.
  -spec export_seed_s(State :: state()) -> export_state().

  -doc """
  Jump the generator state forward.
  """.
  -spec exsp_jump(AlgState :: exsplus_state()) -> NewAlgState :: exsplus_state().

  -doc """
  Generate an Xorshift116+ random integer and new algorithm state.
  """.
  -spec exsp_next(AlgState :: exsplus_state()) -> {X :: uint58(), NewAlgState :: exsplus_state()}.

  -doc """
  Jump the generator state forward.
  """.
  -spec jump() -> NewState :: state().

  -doc """
  Jump the generator state forward.
  """.
  -spec jump(State :: state()) -> NewState :: state().

  -doc """
  Generate a new MWC59 state.
  """.
  -spec mwc59(CX0 :: mwc59_state()) -> CX1 :: mwc59_state().

  -doc """
  Calculate a scrambled float/0 from a MWC59 state.
  """.
  -spec mwc59_float(CX :: mwc59_state()) -> V :: float().

  -doc """
  Create a MWC59 generator state.
  """.
  -spec mwc59_seed() -> CX :: mwc59_state().

  -doc """
  Create a MWC59 generator state.
  """.
  -spec mwc59_seed(S :: 0..1 bsl 58 - 1) -> CX :: mwc59_state().

  -doc """
  Calculate a 59-bit scrambled value from a MWC59 state.
  """.
  -spec mwc59_value(CX :: mwc59_state()) -> V :: 0..1 bsl 59 - 1.

  -doc """
  Calculate a 32-bit scrambled value from a MWC59 state.
  """.
  -spec mwc59_value32(CX :: mwc59_state()) -> V :: 0..1 bsl 32 - 1.

  -doc """
  Generate a random number with standard normal distribution.
  """.
  -spec normal() -> X :: float().

  -doc """
  Generate a random number with specified normal distribution 𝒩 (μ, σ²).
  """.
  -spec normal(Mean :: number(), Variance :: number()) -> X :: float().

  -doc """
  Generate a random number with standard normal distribution.
  """.
  -spec normal_s(State :: state()) -> {X :: float(), NewState :: state()}.

  -doc """
  Generate a random number with specified normal distribution 𝒩 (μ, σ²).
  Types: `Mean :: number(), Variance :: number(), State :: state()`.
  """.
  -spec normal_s(Mean, Variance, State) -> {X :: float(), NewState :: state()}.

  -doc """
  Seed the random number generator and select algorithm.
  Types: `Alg :: builtin_alg() | default, State :: state() | export_state()`.
  """.
  -spec seed(Alg | State) -> state().

  -doc """
  Seed the random number generator and select algorithm.
  Types: `Alg :: builtin_alg() | default, Seed :: seed()`.
  """.
  -spec seed(Alg, Seed) -> state().

  -doc """
  Seed the random number generator and select algorithm.
  Types: `Alg :: builtin_alg() | default, State :: state() | export_state()`.
  """.
  -spec seed_s(Alg | State) -> state().

  -doc """
  Seed the random number generator and select algorithm.
  Types: `Alg :: builtin_alg() | default, Seed :: seed()`.
  """.
  -spec seed_s(Alg, Seed) -> state().

  -doc """
  Shuffle a list.
  """.
  -spec shuffle(List :: list()) -> ShuffledList :: list().

  -doc """
  Shuffle a list.
  Types: `List :: list(), State :: state()`.
  """.
  -spec shuffle_s(List, State) -> {ShuffledList :: list(), NewState :: state()}.

  -doc """
  Generate a SplitMix64 random 64-bit integer and new algorithm state.
  """.
  -spec splitmix64_next(AlgState :: integer()) -> {X :: uint64(), NewAlgState :: splitmix64_state()}.

  -doc """
  Generate a uniformly distributed random number 0.0 =< X < 1.0, using the state in the process dictionary.
  """.
  -spec uniform() -> X :: float().

  -doc """
  Generate a uniformly distributed random integer 1 =< X =< N, using the state in the process dictionary.
  """.
  -spec uniform(N :: pos_integer()) -> X :: pos_integer().

  -doc """
  Generate a uniformly distributed random number 0.0 < X < 1.0, using the state in the process dictionary.
  """.
  -spec uniform_real() -> X :: float().

  -doc """
  Generate a uniformly distributed random number 0.0 < X < 1.0.
  """.
  -spec uniform_real_s(State :: state()) -> {X :: float(), NewState :: state()}.

  -doc """
  Generate a uniformly distributed random number 0.0 =< X < 1.0.
  """.
  -spec uniform_s(State :: state()) -> {X :: float(), NewState :: state()}.

  -doc """
  Generate a uniformly distributed random integer 1 =< X =< N.
  """.
  -spec uniform_s(N :: pos_integer(), State :: state()) -> {X :: pos_integer(), NewState :: state()}.
