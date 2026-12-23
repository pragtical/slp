// Package rand implements pseudo-random number generators suitable for tasks such as simulation, but it should not be used for security-sensitive work.
package rand // import "math/rand"

// A Rand is a source of random numbers.
type Rand struct{}

  // ExpFloat64 returns an exponentially distributed float64 in the range (0, +[math.MaxFloat64]] with an exponential distribution whose rate parameter (lambda) is 1 and whose mean is 1/lambda (1). To produce a distribution with a different rate parameter, callers can adjust the output using:
  func (v Rand) ExpFloat64() float64

  // NormFloat64 returns a normally distributed float64 in the range -[math.MaxFloat64] through +[math.MaxFloat64] inclusive, with standard normal distribution (mean = 0, stddev = 1). To produce a different normal distribution, callers can adjust the output using:
  func (v Rand) NormFloat64() float64

  // Seed uses the provided seed value to initialize the generator to a deterministic state. Seed should not be called concurrently with any other [Rand] method.
  func (v Rand) Seed(seed int64)

  // Int63 returns a non-negative pseudo-random 63-bit integer as an int64.
  func (v Rand) Int63() int64

  // Uint32 returns a pseudo-random 32-bit value as a uint32.
  func (v Rand) Uint32() uint32

  // Uint64 returns a pseudo-random 64-bit value as a uint64.
  func (v Rand) Uint64() uint64

  // Int31 returns a non-negative pseudo-random 31-bit integer as an int32.
  func (v Rand) Int31() int32

  // Int returns a non-negative pseudo-random int.
  func (v Rand) Int() int

  // Int63n returns, as an int64, a non-negative pseudo-random number in the half-open interval [0,n). It panics if n <= 0.
  func (v Rand) Int63n(n int64) int64

  // Int31n returns, as an int32, a non-negative pseudo-random number in the half-open interval [0,n). It panics if n <= 0.
  func (v Rand) Int31n(n int32) int32

  // Intn returns, as an int, a non-negative pseudo-random number in the half-open interval [0,n). It panics if n <= 0.
  func (v Rand) Intn(n int) int

  // Float64 returns, as a float64, a pseudo-random number in the half-open interval [0.0,1.0).
  func (v Rand) Float64() float64

  // Float32 returns, as a float32, a pseudo-random number in the half-open interval [0.0,1.0).
  func (v Rand) Float32() float32

  // Perm returns, as a slice of n ints, a pseudo-random permutation of the integers in the half-open interval [0,n).
  func (v Rand) Perm(n int) []int

  // Shuffle pseudo-randomizes the order of elements. n is the number of elements. Shuffle panics if n < 0. swap swaps the elements with indexes i and j.
  func (v Rand) Shuffle(n int, swap func(i, j int))

  // Read generates len(p) random bytes and writes them into p. It always returns len(p) and a nil error. Read should not be called concurrently with any other Rand method.
  func (v Rand) Read(p []byte) (n int, err error)

// A Source represents a source of uniformly-distributed pseudo-random int64 values in the range [0, 1<<63).
type Source struct{}

  // Int63 for `Source`. Returns `int64`.
  func (v Source) Int63() int64

  // Seed for `Source`. See [the package reference](https://pkg.go.dev/math/rand#Source.Seed).
  func (v Source) Seed(seed int64)

// A Source64 is a [Source] that can also generate uniformly-distributed pseudo-random uint64 values in the range [0, 1<<64) directly. If a [Rand] r's underlying [Source] s implements Source64, then r.Uint64 returns the result of one call to s.Uint64 instead of making two calls to s.Int63.
type Source64 struct{}

  // Uint64 for `Source64`. Returns `uint64`.
  func (v Source64) Uint64() uint64

// NewSource returns a new pseudo-random [Source] seeded with the given value. Unlike the default [Source] used by top-level functions, this source is not safe for concurrent use by multiple goroutines. The returned [Source] implements [Source64].
func NewSource(seed int64) Source

// New returns a new [Rand] that uses random values from src to generate other random values.
func New(src Source) *Rand

// Seed uses the provided seed value to initialize the default Source to a deterministic state. Seed values that have the same remainder when divided by 2³¹-1 generate the same pseudo-random sequence. Seed, unlike the [Rand.Seed] method, is safe for concurrent use.
func Seed(seed int64)

// Int63 returns a non-negative pseudo-random 63-bit integer as an int64 from the default [Source].
func Int63() int64

// Uint32 returns a pseudo-random 32-bit value as a uint32 from the default [Source].
func Uint32() uint32

// Uint64 returns a pseudo-random 64-bit value as a uint64 from the default [Source].
func Uint64() uint64

// Int31 returns a non-negative pseudo-random 31-bit integer as an int32 from the default [Source].
func Int31() int32

// Int returns a non-negative pseudo-random int from the default [Source].
func Int() int

// Int63n returns, as an int64, a non-negative pseudo-random number in the half-open interval [0,n) from the default [Source]. It panics if n <= 0.
func Int63n(n int64) int64

// Int31n returns, as an int32, a non-negative pseudo-random number in the half-open interval [0,n) from the default [Source]. It panics if n <= 0.
func Int31n(n int32) int32

// Intn returns, as an int, a non-negative pseudo-random number in the half-open interval [0,n) from the default [Source]. It panics if n <= 0.
func Intn(n int) int

// Float64 returns, as a float64, a pseudo-random number in the half-open interval [0.0,1.0) from the default [Source].
func Float64() float64

// Float32 returns, as a float32, a pseudo-random number in the half-open interval [0.0,1.0) from the default [Source].
func Float32() float32

// Perm returns, as a slice of n ints, a pseudo-random permutation of the integers in the half-open interval [0,n) from the default [Source].
func Perm(n int) []int

// Shuffle pseudo-randomizes the order of elements using the default [Source]. n is the number of elements. Shuffle panics if n < 0. swap swaps the elements with indexes i and j.
func Shuffle(n int, swap func(i, j int))

// Read generates len(p) random bytes from the default [Source] and writes them into p. It always returns len(p) and a nil error. Read, unlike the [Rand.Read] method, is safe for concurrent use.
func Read(p []byte) (n int, err error)

// NormFloat64 returns a normally distributed float64 in the range [-[math.MaxFloat64], +[math.MaxFloat64]] with standard normal distribution (mean = 0, stddev = 1) from the default [Source]. To produce a different normal distribution, callers can adjust the output using:
func NormFloat64() float64

// ExpFloat64 returns an exponentially distributed float64 in the range (0, +[math.MaxFloat64]] with an exponential distribution whose rate parameter (lambda) is 1 and whose mean is 1/lambda (1) from the default [Source]. To produce a distribution with a different rate parameter, callers can adjust the output using:
func ExpFloat64() float64

// A Zipf generates Zipf distributed variates.
type Zipf struct{}

  // Uint64 returns a value drawn from the [Zipf] distribution described by the [Zipf] object.
  func (v Zipf) Uint64() uint64

// NewZipf returns a [Zipf] variate generator. The generator generates values k ∈ [0, imax] such that P(k) is proportional to (v + k) ** (-s). Requirements: s > 1 and v >= 1.
func NewZipf(r *Rand, s float64, v float64, imax uint64) *Zipf
