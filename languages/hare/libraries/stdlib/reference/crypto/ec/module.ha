use crypto::ec;

// Import `crypto::ec` to use these exported functions.
export namespace ec {

  // Generates a random private key scalar suitable for given curve 'c'.
  // 'rand' must be cryptographic random stream like the one provided by
  // `crypto::random::stream`.
  export fn keygen(c: *curve, priv: []u8, rand: io::handle) (size | io::error);

  // Returns the encoded size of any point of curve 'c'.
  export fn pointsz(c: *curve) size;

  // Returns the encoded size of any scalar of curve 'c'.
  export fn scalarsz(c: *curve) size;

  // Checks whether the point is encoded in the curves point format. Does NOT
  // check if it is a valid point on the curve. For such point validation use
  // `validate_point`.
  export fn validate_pointformat(c: *curve, p: []u8) (void | invalid);

  // Checks if given point is properly encoded and a valid point on given curve
  // 'c'. This operation is quite expensive. Note that in any case point
  // validation will be done on every mul and muladd operation.
  export fn validate_point(c: *curve, p: []u8) (void | invalid);

  // Validates if given scalar is less than the curve order and greater then zero.
  export fn validate_scalar(c: *curve, n: []u8) (void | invalid);

}
