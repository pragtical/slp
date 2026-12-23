// Use `import crypto.rand` for rand support. The module provides `bytes`, `int_big`, `int_u64` and `prime`.
module rand

  // bytes returns an array of `bytes_needed` random bytes.
  // Note: this call can block your program for a long period of time,
  // if your system does not have access to enough entropy.
  // See also rand.bytes(), if you do not need really random bytes,
  // but instead pseudo random ones, from a pseudo random generator
  // that can be seeded, and that is usually faster.
  pub fn bytes(bytes_needed int) ![]u8

  // int_big creates a random `big.Integer` with range [0, n)
  // returns an error if `n` is 0 or negative.
  pub fn int_big(n big.Integer) !big.Integer

  // int_u64 returns a random unsigned 64-bit integer `u64` read from a real OS source of entropy.
  pub fn int_u64(max u64) !u64

  // prime returns a random prime of exactly `bits` bits, drawn from the operating
  // system's source of entropy.
  //
  // The two highest bits and the lowest bit are set. The lowest makes the
  // candidate odd; the second highest means the product of two `bits`-sized
  // primes has exactly `2 * bits` bits, as RSA key generation expects.
  //
  // Primality comes from `big.Integer.is_probably_prime`, whose error probability
  // is negligible but not zero.
  pub fn prime(bits int) !big.Integer

  // read fills `buffer` with random bytes from the OS.
  // On Android, reads require the getrandom syscall (Linux 3.17 or a kernel backport).
  // They may block until the kernel's entropy pool is initialized. If the syscall
  // is unavailable or denied, an error is returned; no weaker random source is used.
  pub fn read(mut buffer []u8) !

  // safe_prime returns a random prime `p` of exactly `bits` bits for which
  // `(p - 1) / 2` is also prime. Safe primes are used as Diffie-Hellman moduli,
  // where they rule out small subgroup attacks. They are far rarer than ordinary
  // primes, so this is much slower than `prime`.
  pub fn safe_prime(bits int) !big.Integer
