use crypto::curve25519;

// Import `crypto::curve25519` to use these exported functions.
export namespace curve25519 {

  // Compute the result of the scalar multiplication (scalar * point) and put the
  // result in out.
  export fn x25519(out: []u8, scalar: const []u8, point: const []u8) void;

  // Compute the result of the scalar multiplication (scalar * point) where point
  // is BASEPOINT.
  export fn scalarmult_base(out: []u8, scalar: const []u8) void;

  // Prepares the scalar to avoid particular attacks. See the "clamping" section
  // in Kleppmann's paper.
  export fn clamp(scalar: []u8) void;

  // Set out to the product (scalar * point)
  export fn scalarmult(out: []u8, scalar: const []u8, point: const []u8) void;

}
