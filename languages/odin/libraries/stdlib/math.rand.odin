import "core:math/rand"

// Use `import "core:math/rand"` for rand support. The module provides `choice`, `choice_bit_set`, `choice_enum` and `create_bytes`.
package rand

  // Returns a random element from the provided slice. If no generator is provided the global random number generator will be used.
  choice :: proc(array: $T/[]$E, gen := context.random_generator) -> (res: E)

  // Returns a random *set* bit from the provided `bit_set`.
  choice_bit_set :: proc(set: $T/bit_set[$E], gen := context.random_generator) -> (res: E, ok: bool)
  // Choice enum for `math.rand`. Usage: `rand.choice_enum(T, gen)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/rand/rand.odin#L1155)
  choice_enum :: proc($T: typeid, gen := context.random_generator) -> T where intrinsics.type_is_enum(T)
  // Create bytes for `math.rand`. Usage: `rand.create_bytes(seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/rand/rand.odin#L47)
  create_bytes :: proc(seed: []byte) -> (state: Default_Random_State)
  // Create u64 for `math.rand`. Usage: `rand.create_u64(seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/rand/rand.odin#L40)
  create_u64 :: proc(seed: u64) -> (state: Default_Random_State)

  // exp_float64 returns a exponential distribution in the range (0, max(f64)], with an exponential distribution who rate parameter is 1 (lambda) and whose mean is 1 (1/lambda).
  exp_float64 :: proc(gen := context.random_generator) -> f64

  // Beta Distribution
  float32_beta :: proc(alpha, beta: f32, gen := context.random_generator) -> f32

  // Cauchy-Lorentz Distribution `x_0` is the location, `gamma` is the scale where `gamma` > 0
  float32_cauchy_lorentz :: proc(x_0, gamma: f32, gen := context.random_generator) -> f32

  // Exponential Distribution `lambda` is 1.0/(desired mean). It should be non-zero. Return values range from 0 to positive infinity if lambda > 0 negative infinity to 0 if lambda <= 0
  float32_exponential :: proc(lambda: f32, gen := context.random_generator) -> f32

  // Gamma Distribution (NOT THE GAMMA FUNCTION)
  float32_gamma :: proc(alpha, beta: f32, gen := context.random_generator) -> f32

  // Gompertz Distribution `eta` is the shape, `b` is the scale Both `eta` and `b` must be > 0
  float32_gompertz :: proc(eta, b: f32, gen := context.random_generator) -> f32

  // Laplace Distribution `b` is the scale where `b` > 0
  float32_laplace :: proc(mean, b: f32, gen := context.random_generator) -> f32

  // Log Cauchy-Lorentz Distribution `x_0` is the location, `gamma` is the scale where `gamma` > 0
  float32_log_cauchy_lorentz :: proc(x_0, gamma: f32, gen := context.random_generator) -> f32

  // Log Normal Distribution
  float32_log_normal :: proc(mean, stddev: f32, gen := context.random_generator) -> f32

  // Normal/Gaussian Distribution
  float32_normal :: proc(mean, stddev: f32, gen := context.random_generator) -> f32

  // Pareto distribution, `alpha` is the shape parameter. https://wikipedia.org/wiki/Pareto_distribution
  float32_pareto :: proc(alpha: f32, gen := context.random_generator) -> f32

  // Triangular Distribution See: http://wikipedia.org/wiki/Triangular_distribution
  float32_triangular :: proc(lo, hi: f32, mode: Maybe(f32), gen := context.random_generator) -> f32

  // Circular Data (von Mises) Distribution `mean_angle` is the in mean angle between 0 and 2pi radians `kappa` is the concentration parameter which must be >= 0 When `kappa` is zero, the Distribution is a uniform Distribution over the range 0 to 2pi
  float32_von_mises :: proc(mean_angle, kappa: f32, gen := context.random_generator) -> f32

  // Weibull distribution, `alpha` is the scale parameter, `beta` is the shape parameter.
  float32_weibull :: proc(alpha, beta: f32, gen := context.random_generator) -> f32

  // Beta Distribution
  float64_beta :: proc(alpha, beta: f64, gen := context.random_generator) -> f64

  // Cauchy-Lorentz Distribution `x_0` is the location, `gamma` is the scale where `gamma` > 0
  float64_cauchy_lorentz :: proc(x_0, gamma: f64, gen := context.random_generator) -> f64

  // Exponential Distribution `lambda` is 1.0/(desired mean). It should be non-zero. Return values range from 0 to positive infinity if lambda > 0 negative infinity to 0 if lambda <= 0
  float64_exponential :: proc(lambda: f64, gen := context.random_generator) -> f64

  // Gamma Distribution (NOT THE GAMMA FUNCTION)
  float64_gamma :: proc(alpha, beta: f64, gen := context.random_generator) -> f64

  // Gompertz Distribution `eta` is the shape, `b` is the scale Both `eta` and `b` must be > 0
  float64_gompertz :: proc(eta, b: f64, gen := context.random_generator) -> f64

  // Laplace Distribution `b` is the scale where `b` > 0
  float64_laplace :: proc(mean, b: f64, gen := context.random_generator) -> f64

  // Log Cauchy-Lorentz Distribution `x_0` is the location, `gamma` is the scale where `gamma` > 0
  float64_log_cauchy_lorentz :: proc(x_0, gamma: f64, gen := context.random_generator) -> f64

  // Log Normal Distribution
  float64_log_normal :: proc(mean, stddev: f64, gen := context.random_generator) -> f64

  // Normal/Gaussian Distribution
  float64_normal :: proc(mean, stddev: f64, gen := context.random_generator) -> f64

  // Pareto distribution, `alpha` is the shape parameter. https://wikipedia.org/wiki/Pareto_distribution
  float64_pareto :: proc(alpha: f64, gen := context.random_generator) -> f64

  // Triangular Distribution See: http://wikipedia.org/wiki/Triangular_distribution
  float64_triangular :: proc(lo, hi: f64, mode: Maybe(f64), gen := context.random_generator) -> f64

  // Circular Data (von Mises) Distribution `mean_angle` is the in mean angle between 0 and 2pi radians `kappa` is the concentration parameter which must be >= 0 When `kappa` is zero, the Distribution is a uniform Distribution over the range 0 to 2pi
  float64_von_mises :: proc(mean_angle, kappa: f64, gen := context.random_generator) -> f64

  // Weibull distribution, `alpha` is the scale parameter, `beta` is the shape parameter.
  float64_weibull :: proc(alpha, beta: f64, gen := context.random_generator) -> f64

  // Generates a random 127 bit value in the range `[0, n)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  int127_max :: proc(n: i128, gen := context.random_generator) -> (val: i128)

  // Generates a random signed 128 bit value in the range `[lo, hi)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  int128_range :: proc(lo, hi: i128, gen := context.random_generator) -> (val: i128)

  // Generates a random 31 bit value in the range `[0, n)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  int31_max :: proc(n: i32, gen := context.random_generator) -> (val: i32)

  // Generates a random signed 32 bit value in the range `[lo, hi)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  int32_range :: proc(lo, hi: i32, gen := context.random_generator) -> (val: i32)

  // Generates a random 63 bit value in the range `[0, n)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  int63_max :: proc(n: i64, gen := context.random_generator) -> (val: i64)

  // Generates a random signed 64 bit value in the range `[lo, hi)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  int64_range :: proc(lo, hi: i64, gen := context.random_generator) -> (val: i64)

  // Generates a random integer value in the range `[0, n)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  int_max :: proc(n: int, gen := context.random_generator) -> (val: int)

  // Generates a random signed integer value in the range `[lo, hi)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  int_range :: proc(lo, hi: int, gen := context.random_generator) -> (val: int)

  // norm_float64 returns a normally distributed f64 in the range -max(f64) through +max(f64) inclusive, with a standard normal distribution with a mean of 0 and standard deviation of 1.
  norm_float64 :: proc(gen := context.random_generator) -> f64

  // Returns an instance of the PGC64 RXS-M-XS pseudorandom generator. If no initial state is provided, the PRNG will be lazily initialized with the system timestamp counter on first-use.
  pcg_random_generator :: proc(state: ^PCG_Random_State = nil) -> Generator
  // Pcg random generator proc for `math.rand`. Updates `r.inc` and `r.state`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/rand/rand_pcg.odin#L14)
  pcg_random_generator_proc :: proc(data: rawptr, mode: runtime.Random_Generator_Mode, p: []byte)

  // Creates a slice of `int` filled with random values using the provided random number generator. If no generator is provided the global random number generator will be used.
  perm :: proc(n: int, allocator := context.allocator, gen := context.random_generator) -> (res: []int, err: runtime.Allocator_Error)
  // Returns `runtime.random_generator_query_info(gen)`.
  query_info :: proc(gen := context.random_generator) -> Generator_Query_Info

  // Fills a byte slice with random values using the provided random number generator. If no generator is provided the global random number generator will be used. Due to floating point precision there is no guarantee if the upper and lower bounds are inclusive/exclusive with the exact floating point value.
  read :: proc(p: []byte, gen := context.random_generator) -> (n: int)
  // Reset bytes for `math.rand`. Delegates to `runtime.random_generator_reset_bytes(gen, bytes)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/rand/rand.odin#L85)
  reset_bytes :: proc(bytes: []byte, gen := context.random_generator)
  // Reset u64 for `math.rand`. Delegates to `runtime.random_generator_reset_u64(gen, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/rand/rand.odin#L81)
  reset_u64 :: proc(seed: u64, gen := context.random_generator)

  // Randomizes the ordering of elements for the provided slice. If no generator is provided the global random number generator will be used.
  shuffle :: proc(array: $T/[]$E, gen := context.random_generator)

  // Generates a random 128 bit value using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint128 :: proc(gen := context.random_generator) -> (val: u128)

  // Generates a random 128 bit value in the range `[0, n)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint128_max :: proc(n: u128, gen := context.random_generator) -> (val: u128)

  // Generates a random unsigned 128 bit value in the range `[lo, hi)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint128_range :: proc(lo, hi: u128, gen := context.random_generator) -> (val: u128)

  // Generates a random 32 bit value using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint32 :: proc(gen := context.random_generator) -> (val: u32)

  // Generates a random 32 bit value in the range `[0, n)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint32_max :: proc(n: u32, gen := context.random_generator) -> (val: u32)

  // Generates a random unsigned 32 bit value in the range `[lo, hi)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint32_range :: proc(lo, hi: u32, gen := context.random_generator) -> (val: u32)

  // Generates a random 64 bit value using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint64 :: proc(gen := context.random_generator) -> (val: u64)

  // Generates a random 64 bit value in the range `[0, n)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint64_max :: proc(n: u64, gen := context.random_generator) -> (val: u64)

  // Generates a random unsigned 64 bit value in the range `[lo, hi)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint64_range :: proc(lo, hi: u64, gen := context.random_generator) -> (val: u64)

  // Generates a random integer value in the range `[0, n)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint_max :: proc(n: uint, gen := context.random_generator) -> (val: uint)

  // Generates a random unsigned integer value in the range `[lo, hi)` using the provided random number generator. If no generator is provided the global random number generator will be used.
  uint_range :: proc(lo, hi: uint, gen := context.random_generator) -> (val: uint)

  // Returns an instance of the xoshiro256** pseudorandom generator. If no initial state is provided, the PRNG will be lazily initialized with the system timestamp counter on first-use.
  xoshiro256_random_generator :: proc(state: ^Xoshiro256_Random_State = nil) -> Generator
  // Xoshiro256 random generator proc for `math.rand`. Usage: `rand.xoshiro256_random_generator_proc(data, mode, p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/rand/rand_xoshiro256.odin#L26)
  xoshiro256_random_generator_proc :: proc(data: rawptr, mode: runtime.Random_Generator_Mode, p: []byte)

  // Creates a Zipf variate generator. The generator produces values k ∈ [0, imax] such that P(k) is proportional to (v + k) ** (-s). The parameters must be: s > 1 and v >= 1
  zipf_create :: proc(s, v: f64, imax: u64, gen := context.random_generator) -> (z: Zipf, ok: bool)
  // Returns `math.exp(z.oneminus_Q * math.ln(z.v + x)) * z.oneminus_Qinv`.
  zipf_h :: proc(z: Zipf, x: f64) -> f64
  // Returns `math.exp(z.oneminus_Qinv * math.ln(z.oneminus_Q * x)) - z.v`.
  zipf_hinv :: proc(z: Zipf, x: f64) -> f64

  // Returns a value drawn from the zipf distribution described by the `Zipf` contextual structure.
  zipf_uint64 :: proc(z: Zipf) -> u64
