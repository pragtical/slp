// Use `import rand.cuid2` for cuid2 support. The module provides `is_cuid`, `new`, `Cuid2Generator` and `Cuid2Param`.
module cuid2

  // cuid2 generates a random (cuid2) UUID.
  // Secure, collision-resistant ids optimized for horizontal
  // scaling and performance. Next generation UUIDs.
  // Ported from https://github.com/paralleldrive/cuid2
  pub fn (s Cuid2Generator) cuid2() string

  // generate Generate a new cuid2 UUID.
  // It is an alias to function `cuid2()`
  pub fn (s Cuid2Generator) generate() string

  // next generates a new cuid2 UUID.
  // It is an alias to function `cuid2()`
  pub fn (s Cuid2Generator) next() ?string

  // is_cuid checks whether a given `cuid` has a valid form and length.
  pub fn is_cuid(cuid string) bool

  // new Create a cuid2 UUID generator.
  pub fn new(param Cuid2Param) Cuid2Generator

  // Cuid2Generator can be used to get secure, collision-resistant ids optimized for horizontal scaling and performance. Next generation UUIDs.
  pub struct Cuid2Generator {
  pub:

    // Length of the generated Cuid, min = 2, max = 32, default = 24
    length int

    // A PRNG that has a PRNG interface
    prng &rand.PRNG
  }
  // Represents cuid2 param in `rand.cuid2`. Pass to `cuid2.new()`.
  pub struct Cuid2Param {
  pub:

    // Length of the generated Cuid, min = 2, max = 32, default = 24
    length int

    // A PRNG that has a PRNG interface
    prng &rand.PRNG
  }
