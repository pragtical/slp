// Use `import rand` for rand support. The module provides `ascii`, `bernoulli`, `binomial` and `bytes`.
module rand

  // ascii returns a random string of the printable ASCII characters with length `len`.
  pub fn (s PRNG) ascii(len int) string

  // bernoulli returns true with a probability p. Note that 0 <= p <= 1.
  pub fn (s PRNG) bernoulli(p f64) !bool

  // binomial returns the number of successful trials out of n when the probability of success for each trial is p.
  pub fn (s PRNG) binomial(n int, p f64) !int

  // bytes returns a buffer of `bytes_needed` random bytes
  pub fn (s PRNG) bytes(bytes_needed int) ![]u8

  // choose samples k elements from the array without replacement.
  // This means the indices cannot repeat and it restricts the sample size to be less than or equal to the size of the given array.
  // Note that if the array has repeating elements, then the sample may have repeats as well.
  pub fn (s PRNG) choose(array []T, k int) ![]T

  // element returns a random element from the given array.
  // Note that all the positions in the array have an equal chance of being selected. This means that if the array has repeating elements, then the probability of selecting a particular element is not uniform.
  pub fn (s PRNG) element(array []T) !T

  // exponential returns an exponentially distributed random number with the rate parameter lambda.
  // It is expected that lambda is positive.
  pub fn (s PRNG) exponential(lambda f64) f64

  // f32 returns a pseudorandom `f32` value in range `[0, 1)`
  // using rng.u32() multiplied by an f64 constant.
  pub fn (s PRNG) f32() f32

  // f32_in_range returns a pseudorandom `f32` in range `[min, max]`.
  pub fn (s PRNG) f32_in_range(min f32, max f32) !f32

  // f32cp returns a pseudorandom `f32` value in range `[0, 1)`
  // with full precision (mantissa random between 0 and 1
  // and the exponent varies as well.)
  // See https://allendowney.com/research/rand/ for background on the method.
  pub fn (s PRNG) f32cp() f32

  // f32n returns a pseudorandom `f32` value in range `[0, max]`.
  pub fn (s PRNG) f32n(max f32) !f32

  // f64 returns a pseudorandom `f64` value in range `[0, 1)`
  // using rng.u64() multiplied by a constant.
  pub fn (s PRNG) f64() f64

  // i64_in_range returns a pseudorandom `i64` in range `[min, max]`.
  pub fn (s PRNG) f64_in_range(min f64, max f64) !f64

  // f64cp returns a pseudorandom `f64` value in range `[0, 1)`
  // with full precision (mantissa random between 0 and 1
  // and the exponent varies as well.)
  // See https://allendowney.com/research/rand/ for background on the method.
  pub fn (s PRNG) f64cp() f64

  // f64n returns a pseudorandom `f64` value in range `[0, max]`.
  pub fn (s PRNG) f64n(max f64) !f64

  // fill_buffer_from_set fills the mutable `buf` with random characters from the given `charset`
  pub fn (s PRNG) fill_buffer_from_set(charset string, mut buf []u8)

  // hex returns a hexadecimal number of length `len` containing random characters in range `[a-f0-9]`.
  pub fn (s PRNG) hex(len int) string

  // i16 returns a (possibly negative) pseudorandom 16-bit `i16`.
  pub fn (s PRNG) i16() i16

  // i32 returns a (possibly negative) pseudorandom 32-bit `i32`.
  pub fn (s PRNG) i32() i32

  // int_in_range returns a pseudorandom `int` in range `[min, max)`.
  pub fn (s PRNG) i32_in_range(min i32, max i32) !i32

  // i32n returns a uniformly distributed pseudorandom 32-bit signed positive `i32` in range `[0, max)`.
  pub fn (s PRNG) i32n(max i32) !i32

  // i64 returns a (possibly negative) pseudorandom 64-bit `i64`.
  pub fn (s PRNG) i64() i64

  // i64_in_range returns a pseudorandom `i64` in range `[min, max)`.
  pub fn (s PRNG) i64_in_range(min i64, max i64) !i64

  // i64n returns a pseudorandom int that lies in `[0, max)`.
  pub fn (s PRNG) i64n(max i64) !i64

  // i8 returns a (possibly negative) pseudorandom 8-bit `i8`.
  pub fn (s PRNG) i8() i8

  // int returns a (possibly negative) pseudorandom 32-bit `int`.
  pub fn (s PRNG) int() int

  // int31 returns a positive pseudorandom 31-bit `int`.
  pub fn (s PRNG) int31() int

  // int63 returns a positive pseudorandom 63-bit `i64`.
  pub fn (s PRNG) int63() i64

  // int_in_range returns a pseudorandom `int` in range `[min, max)`.
  pub fn (s PRNG) int_in_range(min int, max int) !int

  // intn returns a pseudorandom `int` in range `[0, max)`.
  pub fn (s PRNG) intn(max int) !int

  // new_zipf builds a generator for the given configuration. Invalid configs
  // (nonfinite s/v, s <= 0, v < 1, n < 1) are errors. Deterministic under the PRNG, so
  // reseeding reproduces sequences.
  pub fn (s PRNG) new_zipf(conf ZipfConfig) !Zipf

  // normal returns a normally distributed pseudorandom f64 with mean `mu` and standard deviation `sigma`.
  // By default, `mu` is 0.0 and `sigma` is 1.0.
  // NOTE: Use normal_pair() instead if you're generating a lot of normal variates.
  pub fn (s PRNG) normal(conf config.NormalConfigStruct) !f64

  // normal_pair returns a pair of normally distributed pseudorandom f64 with mean `mu` and standard deviation `sigma`.
  // By default, `mu` is 0.0 and `sigma` is 1.0.
  pub fn (s PRNG) normal_pair(conf config.NormalConfigStruct) !(f64, f64)

  // read fills in `buf` with a maximum of `buf.len` random bytes.
  pub fn (s PRNG) read(mut buf []u8)

  // sample samples k elements from the array with replacement.
  // This means the elements can repeat and the size of the sample may exceed the size of the array.
  pub fn (s PRNG) sample(array []T, k int) []T

  // shuffle randomly permutates the elements in `a`. The range for shuffling is
  // optional and the entire array is shuffled by default. Leave the end as 0 to
  // shuffle all elements until the end.
  pub fn (s PRNG) shuffle(mut a []T, config_ config.ShuffleConfigStruct) !

  // shuffle_clone returns a random permutation of the elements in `a`.
  // The permutation is done on a fresh clone of `a`, so `a` remains unchanged.
  pub fn (s PRNG) shuffle_clone(a []T, config_ config.ShuffleConfigStruct) ![]T

  // string returns a string of length `len` containing random characters in range `[a-zA-Z]`.
  pub fn (s PRNG) string(len int) string

  // string_from_set returns a string of length `len` containing random characters sampled from the given `charset`.
  pub fn (s PRNG) string_from_set(charset string, len int) string

  // u32_in_range returns a uniformly distributed pseudorandom 32-bit unsigned `u32` in range `[min, max)`.
  pub fn (s PRNG) u32_in_range(min u32, max u32) !u32

  // u32n returns a uniformly distributed pseudorandom 32-bit unsigned positive `u32` in range `[0, max)`.
  pub fn (s PRNG) u32n(max u32) !u32

  // u64_in_range returns a uniformly distributed pseudorandom 64-bit unsigned `u64` in range `[min, max)`.
  pub fn (s PRNG) u64_in_range(min u64, max u64) !u64

  // u64n returns a uniformly distributed pseudorandom 64-bit signed positive `u64` in range `[0, max)`.
  pub fn (s PRNG) u64n(max u64) !u64

  // ulid generates an unique lexicographically sortable identifier.
  // See https://github.com/ulid/spec .
  // Note: ULIDs can leak timing information, if you make them public, because
  // you can infer the rate at which some resource is being created, like
  // users or business transactions.
  // (https://news.ycombinator.com/item?id=14526173)
  pub fn (s PRNG) ulid() string

  // ulid_at_millisecond does the same as `ulid` but takes a custom Unix millisecond timestamp via `unix_milli`.
  pub fn (s PRNG) ulid_at_millisecond(unix_time_milli u64) string

  // zipf draws one Zipf-distributed rank in 0..n-1 using the given RNG.
  pub fn (s PRNG) zipf(conf ZipfConfig) !int

  // next get a new uuid_v7 from current session.
  pub fn (s UUIDSession) next() string

  // next returns one Zipf-distributed rank in 0..n-1.
  pub fn (s Zipf) next() int

  // ascii returns a random string of the printable ASCII characters with length `len`.
  pub fn ascii(len int) string

  // bernoulli returns true with a probability p. Note that 0 <= p <= 1.
  pub fn bernoulli(p f64) !bool

  // binomial returns the number of successful trials out of n when the probability of success for each trial is p.
  pub fn binomial(n int, p f64) !int

  // bytes returns a buffer of `bytes_needed` random bytes.
  pub fn bytes(bytes_needed int) ![]u8

  // choose samples k elements from the array without replacement.
  // This means the indices cannot repeat and it restricts the sample size to be less than or equal to the size of the given array.
  // Note that if the array has repeating elements, then the sample may have repeats as well.
  pub fn choose(array []T, k int) ![]T

  // element returns a random element from the given array.
  // Note that all the positions in the array have an equal chance of being selected. This means that if the array has repeating elements, then the probability of selecting a particular element is not uniform.
  pub fn element(array []T) !T

  // exponential returns an exponentially distributed random number with the rate parameter `lambda`.
  // It is expected that lambda is positive.
  pub fn exponential(lambda f64) f64

  // f32 returns a uniformly distributed 32-bit floating point in range `[0, 1)`.
  pub fn f32() f32

  // f32_in_range returns a uniformly distributed 32-bit floating point in range `[min, max)`.
  pub fn f32_in_range(min f32, max f32) !f32

  // f32cp returns a uniformly distributed 32-bit floating point in range `[0, 1)` with full precision mantissa.
  pub fn f32cp() f32

  // f32n returns a uniformly distributed 32-bit floating point in range `[0, max)`.
  pub fn f32n(max f32) !f32

  // f64 returns a uniformly distributed 64-bit floating point in range `[0, 1)`.
  pub fn f64() f64

  // f64_in_range returns a uniformly distributed 64-bit floating point in range `[min, max)`.
  pub fn f64_in_range(min f64, max f64) !f64

  // f64 returns a uniformly distributed 64-bit floating point in range `[0, 1)` with full precision mantissa.
  pub fn f64cp() f64

  // f64n returns a uniformly distributed 64-bit floating point in range `[0, max)`.
  pub fn f64n(max f64) !f64

  // fill_buffer_from_set fills the array `buf` with random characters sampled from the given `charset`
  pub fn fill_buffer_from_set(charset string, mut buf []u8)

  // get_current_rng returns the PRNG instance currently in use. If it is not changed, it will be an instance of wyrand.WyRandRNG.
  pub fn get_current_rng() &PRNG

  // hex returns a hexadecimal number of length `len` containing random characters in range `[a-f0-9]`.
  pub fn hex(len int) string

  // i16 returns a uniformly distributed pseudorandom 16-bit signed (possibly negative) `i16`.
  pub fn i16() i16

  // i32 returns a uniformly distributed pseudorandom 32-bit signed (possibly negative) `i32`.
  pub fn i32() i32

  // int_in_range returns a uniformly distributed pseudorandom  32-bit signed int in range `[min, max)`.
  // Both `min` and `max` can be negative, but we must have `min < max`.
  pub fn i32_in_range(min i32, max i32) !i32

  // i32n returns a uniformly distributed pseudorandom 32-bit signed positive `i32` in range `[0, max)`.
  pub fn i32n(max i32) !i32

  // i64 returns a uniformly distributed pseudorandom 64-bit signed (possibly negative) `i64`.
  pub fn i64() i64

  // i64_in_range returns a uniformly distributed pseudorandom 64-bit signed `i64` in range `[min, max)`.
  pub fn i64_in_range(min i64, max i64) !i64

  // i64n returns a uniformly distributed pseudorandom 64-bit signed positive `i64` in range `[0, max)`.
  pub fn i64n(max i64) !i64

  // i8 returns a uniformly distributed pseudorandom 8-bit signed (possibly negative) `i8`.
  pub fn i8() i8

  // int returns a uniformly distributed pseudorandom 32-bit signed (possibly negative) `int`.
  pub fn int() int

  // int31 returns a uniformly distributed pseudorandom 31-bit signed positive `int`.
  pub fn int31() int

  // int63 returns a uniformly distributed pseudorandom 63-bit signed positive `i64`.
  pub fn int63() i64

  // int_in_range returns a uniformly distributed pseudorandom  32-bit signed int in range `[min, max)`.
  // Both `min` and `max` can be negative, but we must have `min < max`.
  pub fn int_in_range(min int, max int) !int

  // intn returns a uniformly distributed pseudorandom 32-bit signed positive `int` in range `[0, max)`.
  pub fn intn(max int) !int

  // new_default returns a new instance of the default RNG.
  // An omitted or empty seed uses the current time. Explicit seeds are borrowed: the caller
  // retains ownership and may reuse, modify or free the seed after this function returns.
  pub fn new_default(config_ config.PRNGConfigStruct) &PRNG

  // new_uuid_v7_session create a new session for generating uuid_v7.
  // The 12 bits `rand_a` in the RFC 9562, is replaced by 6 bits
  // sub-millisecond timestamp + 6 bits session counter.
  // See https://git.postgresql.org/gitweb/?p=postgresql.git;a=commitdiff;h=78c5e141e9c139fc2ff36a220334e4aa25e1b0eb
  pub fn new_uuid_v7_session() UUIDSession

  // normal returns a normally distributed pseudorandom f64 with mean `mu` and standard deviation `sigma`.
  // By default, `mu` is 0.0 and `sigma` is 1.0.
  // NOTE: Use normal_pair() instead if you're generating a lot of normal variates.
  pub fn normal(config_ config.NormalConfigStruct) !f64

  // normal_pair returns a pair of normally distributed pseudorandom f64 with mean `mu` and standard deviation `sigma`.
  // By default, `mu` is 0.0 and `sigma` is 1.0.
  pub fn normal_pair(config_ config.NormalConfigStruct) !(f64, f64)

  // read fills in `buf` a maximum of `buf.len` random bytes.
  pub fn read(mut buf []u8)

  // sample samples k elements from the array with replacement.
  // This means the elements can repeat and the size of the sample may exceed the size of the array.
  pub fn sample(array []T, k int) []T

  // seed sets the given array of `u32` values as the seed for the `default_rng`.
  // Note: the default_rng is already seeded with a *time dependent value*,
  // so if you just need some randomness, for a game/simulation, and you do not need
  // reproducibility, just use it, without calling rand.seed() to do explicit seeding.
  // The default_rng is an instance of WyRandRNG which takes 2 u32 values.
  // When using a custom RNG, make sure to use the correct number of u32s.
  pub fn seed(seed []u32)

  // set_rng changes the default RNG from wyrand.WyRandRNG (or whatever the last RNG was).
  // Note that this new RNG must be seeded manually with a constant seed or the
  // `seed.time_seed_array()` method. Also, it is recommended to store the old RNG in a variable and
  // should be restored if work with the custom RNG is complete. It is not necessary to restore if the
  // program terminates soon afterwards.
  pub fn set_rng(rng &PRNG)

  // shuffle randomly permutates the elements in `a`.
  // The range for shuffling is optional and the entire array is shuffled by default.
  // Leave the end as 0 to shuffle all elements until the end.
  pub fn shuffle(mut a []T, config_ config.ShuffleConfigStruct) !

  // shuffle_clone returns a random permutation of the elements in `a`.
  // The permutation is done on a fresh clone of `a`, so `a` remains unchanged.
  pub fn shuffle_clone(a []T, config_ config.ShuffleConfigStruct) ![]T

  // string returns a string of length `len` containing random characters in range `[a-zA-Z]`.
  pub fn string(len int) string

  // string_from_set returns a string of length `len` containing random characters sampled from the given `charset`.
  pub fn string_from_set(charset string, len int) string

  // u16 returns a uniformly distributed pseudorandom 16-bit unsigned positive `u16`.
  pub fn u16() u16

  // u32 returns a uniformly distributed `u32` in range `[0, 2³²)`.
  pub fn u32() u32

  // u32_in_range returns a uniformly distributed pseudorandom 32-bit unsigned `u32` in range `[min, max)`.
  pub fn u32_in_range(min u32, max u32) !u32

  // u32n returns a uniformly distributed pseudorandom 32-bit signed positive `u32` in range `[0, max)`.
  pub fn u32n(max u32) !u32

  // u64 returns a uniformly distributed `u64` in range `[0, 2⁶⁴)`.
  pub fn u64() u64

  // u64_in_range returns a uniformly distributed pseudorandom 64-bit unsigned `u64` in range `[min, max)`.
  pub fn u64_in_range(min u64, max u64) !u64

  // u64n returns a uniformly distributed pseudorandom 64-bit signed positive `u64` in range `[0, max)`.
  pub fn u64n(max u64) !u64

  // u8 returns a uniformly distributed pseudorandom 8-bit unsigned positive `u8`.
  pub fn u8() u8

  // ulid generates an unique lexicographically sortable identifier.
  // See https://github.com/ulid/spec .
  // Note: ULIDs can leak timing information, if you make them public, because
  // you can infer the rate at which some resource is being created, like
  // users or business transactions.
  // (https://news.ycombinator.com/item?id=14526173)
  pub fn ulid() string

  // ulid_at_millisecond does the same as `ulid` but takes a custom Unix millisecond timestamp via `unix_milli`.
  pub fn ulid_at_millisecond(unix_time_milli u64) string

  // uuid_v4 generates a random (v4) UUID.
  // See https://en.wikipedia.org/wiki/Universally_unique_identifier#Version_4_(random)
  // See https://datatracker.ietf.org/doc/html/rfc9562#name-uuid-version-4
  pub fn uuid_v4() string

  // uuid_v7 generates a time-ordered (v7) UUID.
  // See https://datatracker.ietf.org/doc/html/rfc9562#name-uuid-version-7
  pub fn uuid_v7() string

  // zipf draws one Zipf-distributed rank in 0..n-1 using the default PRNG.
  pub fn zipf(conf ZipfConfig) !int

  // PRNG is a common interface for all PRNGs that can be used seamlessly with the rand modules's API.
  // It defines all the methods that a PRNG (in the vlib or custom made) must
  // implement in order to ensure that _all_ functions can be used with the generator.
  pub interface PRNG
  // Represents UUID session in `rand`. Returned by `rand.new_uuid_v7_session()`.
  pub struct UUIDSession {
  }

  // Zipf is a Zipf-distributed variate generator. It builds the exact cumulative
  // distribution once (O(n)) and draws by binary search (O(log n)), which keeps
  // the match to the analytic probabilities easy to verify — Go's O(1)
  // rejection-inversion trick is left as a future optimization.
  pub struct Zipf {
  }

  // ZipfConfig configures the Zipf distribution: rank k (0-based) has
  // probability proportional to (v + k)^(-s), for k in 0..n-1.
  pub struct ZipfConfig {
  pub:

    // n is the number of ranks (must be >= 1)
    n int

    // s is the exponent (must be finite and > 0)
    s f64

    // v is the offset (must be finite and >= 1)
    v f64
  }
