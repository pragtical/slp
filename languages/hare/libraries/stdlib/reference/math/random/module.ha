use math::random;

// Import `math::random` to use these exported functions.
export namespace random {

  // Initializes a pseudorandom number generator with a given seed. This seed will
  // yield the same sequence of pseudo-random numbers if used again.
  export fn init(seed: u64) random;

  // Returns a pseudo-random 64-bit unsigned integer.
  export fn next(r: *random) u64;

  // Returns a pseudo-random 32-bit unsigned integer in the half-open interval
  // [0,n). n must be greater than zero.
  export fn u32n(r: *random, n: u32) u32;

  // Returns a pseudo-random 64-bit unsigned integer in the half-open interval
  // [0,n). n must be greater than zero.
  export fn u64n(r: *random, n: u64) u64;

  // Returns a pseudo-random 64-bit floating-point number in the interval
  // [0.0, 1.0)
  export fn f64rand(r: *random) f64;

}
