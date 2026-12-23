// Use `import crypto.ed25519.internal.edwards25519` for edwards25519 support. The module provides `new_generator_point`, `new_identity_point`, `new_scalar` and `Element`.
module edwards25519
  // Sc minus one constant used by `crypto.ed25519.internal.edwards25519`. Refer to the named constant so the value follows the selected target.
  pub const sc_minus_one
  // Sc one constant used by `crypto.ed25519.internal.edwards25519`. Refer to the named constant so the value follows the selected target.
  pub const sc_one
  // Sc zero constant used by `crypto.ed25519.internal.edwards25519`. Refer to the named constant so the value follows the selected target.
  pub const sc_zero

  // absolute sets v to |u|, and returns v.
  pub fn (s Element) absolute(u Element) Element

  // add sets v = a + b, and returns v.
  pub fn (s Element) add(a Element, b Element) Element

  // bytes returns the canonical 32-byte little-endian encoding of v.
  pub fn (s Element) bytes() []u8

  // equal returns 1 if v and u are equal, and 0 otherwise.
  pub fn (s Element) equal(ue Element) int

  // invert sets v = 1/z mod p, and returns v.
  //
  // If z == 0, invert returns v = 0.
  pub fn (s Element) invert(z Element) Element

  // is_negative returns 1 if v is negative, and 0 otherwise.
  pub fn (s Element) is_negative() int

  // mult_32 sets v = x * y, and returns v.
  pub fn (s Element) mult_32(x Element, y u32) Element

  // multiply sets v = x * y, and returns v.
  pub fn (s Element) multiply(x Element, y Element) Element

  // negate sets v = -a, and returns v.
  pub fn (s Element) negate(a Element) Element

  // one sets v = 1, and returns v.
  pub fn (s Element) one() Element

  // pow_22523 set v = x^((p-5)/8), and returns v. (p-5)/8 is 2^252-3.
  pub fn (s Element) pow_22523(x Element) Element

  // reduce reduces v modulo 2^255 - 19 and returns it.
  pub fn (s Element) reduce() Element

  // selected sets v to a if cond == 1, and to b if cond == 0.
  pub fn (s Element) selected(a Element, b Element, cond int) Element

  // set sets v = a, and returns v.
  pub fn (s Element) set(a Element) Element

  // set_bytes sets v to x, where x is a 32-byte little-endian encoding. If x is
  // not of the right length, SetUniformBytes returns an error, and the
  // receiver is unchanged.
  //
  // Consistent with RFC 7748, the most significant bit (the high bit of the
  // last byte) is ignored, and non-canonical values (2^255-19 through 2^255-1)
  // are accepted. Note that this is laxer than specified by RFC 8032.
  pub fn (s Element) set_bytes(x []u8) !Element

  // sqrt_ratio sets r to the non-negative square root of the ratio of u and v.
  //
  // If u/v is square, sqrt_ratio returns r and 1. If u/v is not square, sqrt_ratio
  // sets r according to Section 4.3 of draft-irtf-cfrg-ristretto255-decaf448-00,
  // and returns r and 0.
  pub fn (s Element) sqrt_ratio(u Element, v Element) (Element, int)

  // square sets v = x * x, and returns v.
  pub fn (s Element) square(x Element) Element

  // subtract sets v = a - b, and returns v.
  pub fn (s Element) subtract(a Element, b Element) Element

  // swap swaps v and u if cond == 1 or leaves them unchanged if cond == 0, and returns v.
  pub fn (s Element) swap(mut u Element, cond int)

  // zero sets v = 0, and returns v.
  pub fn (s Element) zero() Element

  // add sets v = p + q, and returns v.
  pub fn (s Point) add(p Point, q Point) Point

  // bytes returns the canonical 32-byte encoding of v, according to RFC 8032,
  // Section 5.1.2.
  pub fn (s Point) bytes() []u8

  // bytes_montgomery converts v to a point on the birationally-equivalent
  // Curve25519 Montgomery curve, and returns its canonical 32 bytes encoding
  // according to RFC 7748.
  //
  // Note that bytes_montgomery only encodes the u-coordinate, so v and -v encode
  // to the same value. If v is the identity point, bytes_montgomery returns 32
  // zero bytes, analogously to the X25519 function.
  pub fn (s Point) bytes_montgomery() []u8

  // equal returns 1 if v is equivalent to u, and 0 otherwise.
  pub fn (s Point) equal(u Point) int

  // mult_by_cofactor sets v = 8 * p, and returns v.
  pub fn (s Point) mult_by_cofactor(p Point) Point

  // multi_scalar_mult sets v = sum(scalars[i] * points[i]), and returns v.
  //
  // Execution time depends only on the lengths of the two slices, which must match.
  pub fn (s Point) multi_scalar_mult(scalars []Scalar, points []Point) Point

  // negate sets v = -p, and returns v.
  pub fn (s Point) negate(p Point) Point

  // scalar_base_mult sets v = x * B, where B is the canonical generator, and
  // returns v.
  //
  // The scalar multiplication is done in constant time.
  pub fn (s Point) scalar_base_mult(mut x Scalar) Point

  // scalar_mult sets v = x * q, and returns v.
  //
  // The scalar multiplication is done in constant time.
  pub fn (s Point) scalar_mult(mut x Scalar, q Point) Point

  // set sets v = u, and returns v.
  pub fn (s Point) set(u Point) Point

  // set_bytes sets v = x, where x is a 32-byte encoding of v. If x does not
  // represent a valid point on the curve, set_bytes returns an error and
  // the receiver is unchanged. Otherwise, set_bytes returns v.
  //
  // Note that set_bytes accepts all non-canonical encodings of valid points.
  // That is, it follows decoding rules that match most implementations in
  // the ecosystem rather than RFC 8032.
  pub fn (s Point) set_bytes(x []u8) !Point

  // subtract sets v = p - q, and returns v.
  pub fn (s Point) subtract(p Point, q Point) Point

  // vartime_double_scalar_base_mult sets v = a * A + b * B, where B is the canonical
  // generator, and returns v.
  //
  // Execution time depends on the inputs.
  pub fn (s Point) vartime_double_scalar_base_mult(xa Scalar, aa Point, xb Scalar) Point

  // vartime_multiscalar_mult sets v = sum(scalars[i] * points[i]), and returns v.
  //
  // Execution time depends on the inputs.
  pub fn (s Point) vartime_multiscalar_mult(scalars []Scalar, points []Point) Point

  // add sets s = x + y mod l, and returns s.
  pub fn (s Scalar) add(x Scalar, y Scalar) Scalar

  // bytes returns the canonical 32-byte little-endian encoding of s.
  pub fn (s Scalar) bytes() []u8

  // equal returns 1 if s and t are equal, and 0 otherwise.
  pub fn (s Scalar) equal(t Scalar) int

  // invert sets s to the inverse of a nonzero scalar v, and returns s.
  //
  // If t is zero, invert returns zero.
  pub fn (s Scalar) invert(t Scalar) Scalar

  // multiply sets s = x * y mod l, and returns s.
  pub fn (s Scalar) multiply(x Scalar, y Scalar) Scalar

  // multiply_add sets s = x * y + z mod l, and returns s.
  pub fn (s Scalar) multiply_add(x Scalar, y Scalar, z Scalar) Scalar

  // negate sets s = -x mod l, and returns s.
  pub fn (s Scalar) negate(x Scalar) Scalar

  // non_adjacent_form computes a width-w non-adjacent form for this scalar.
  //
  // w must be between 2 and 8, or non_adjacent_form will panic.
  pub fn (s Scalar) non_adjacent_form(w u32) []i8

  // set sets s = x, and returns s.
  pub fn (s Scalar) set(x Scalar) Scalar

  // set_bytes_with_clamping applies the buffer pruning described in RFC 8032,
  // Section 5.1.5 (also known as clamping) and sets s to the result. The input
  // must be 32 bytes, and it is not modified. If x is not of the right length,
  // `set_bytes_with_clamping` returns an error, and the receiver is unchanged.
  //
  // Note that since Scalar values are always reduced modulo the prime order of
  // the curve, the resulting value will not preserve any of the cofactor-clearing
  // properties that clamping is meant to provide. It will however work as
  // expected as long as it is applied to points on the prime order subgroup, like
  // in Ed25519. In fact, it is lost to history why RFC 8032 adopted the
  // irrelevant RFC 7748 clamping, but it is now required for compatibility.
  pub fn (s Scalar) set_bytes_with_clamping(x []u8) !Scalar

  // set_canonical_bytes sets s = x, where x is a 32-byte little-endian encoding of
  // s, and returns s. If x is not a canonical encoding of s, set_canonical_bytes
  // returns an error, and the receiver is unchanged.
  pub fn (s Scalar) set_canonical_bytes(x []u8) !Scalar

  // set_uniform_bytes sets s to an uniformly distributed value given 64 uniformly
  // distributed random bytes. If x is not of the right length, set_uniform_bytes
  // returns an error, and the receiver is unchanged.
  pub fn (s Scalar) set_uniform_bytes(x []u8) !Scalar

  // subtract sets s = x - y mod l, and returns s.
  pub fn (s Scalar) subtract(x Scalar, y Scalar) Scalar

  // new_generator_point returns a new Point set to the canonical generator.
  pub fn new_generator_point() Point

  // new_identity_point returns a new Point set to the identity.
  pub fn new_identity_point() Point

  // new_scalar return new zero scalar
  pub fn new_scalar() Scalar

  // Element represents an element of the edwards25519 GF(2^255-19). Note that this
  // is not a cryptographically secure group, and should only be used to interact
  // with edwards25519.Point coordinates.
  //
  // This type works similarly to math/big.Int, and all arguments and receivers
  // are allowed to alias.
  //
  // The zero value is a valid zero element.
  pub struct Element {
  }

  // Point represents a point on the edwards25519 curve.
  //
  // This type works similarly to math/big.Int, and all arguments and receivers
  // are allowed to alias.
  //
  // The zero value is NOT valid, and it may be used only as a receiver.
  pub struct Point {
  }
