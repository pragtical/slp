use math::complex;

// Import `math::complex` to use these exported functions.
export namespace complex {

  // Converts a `c64` to a `c128`.
  export fn c64to128(z: c64) c128;

  // Truncates a `c128` to a `c64`. Precision may be lost.
  export fn c128to64(z: c128) c64;

  // Adds two complex numbers.
  export fn addc64(a: c64, b: c64) c64;

  // Adds two complex numbers.
  export fn addc128(a: c128, b: c128) c128;

  // Subtracts two complex numbers.
  export fn subc64(a: c64, b: c64) c64;

  // Subtracts two complex numbers.
  export fn subc128(a: c128, b: c128) c128;

  // Multiplies two complex numbers.
  export fn mulc64(a: c64, b: c64) c64;

  // Multiplies two complex numbers.
  export fn mulc128(a: c128, b: c128) c128;

  // Divides two complex numbers.
  export fn divc64(a: c64, b: c64) c64;

  // Divides two complex numbers.
  export fn divc128(a: c128, b: c128) c128;

  // Takes the conjugate of a complex number by negating the imaginary component.
  export fn conjc64(z: c64) c64;

  // Takes the conjugate of a complex number by negating the imaginary component.
  export fn conjc128(z: c128) c128;

  // Takes the absolute value of a complex number.
  export fn absc128(z: c128) f64;

  // Gets the argument, or phase, of a complex number.
  export fn argc128(z: c128) f64;

  // Checks if two complex numbers are equal. Be sure to take floating point
  // round-off errors into account.
  export fn equalc64(a: c64, b: c64) bool;

  // Checks if two complex numbers are equal. Be sure to take floating point
  // round-off errors into account.
  export fn equalc128(a: c128, b: c128) bool;

  // Checks if two complex numbers are equal. Be sure to take floating point
  // round-off errors into account.
  export fn equal(a: complex, b: complex) bool;

  // Returns `math::E` raised to the power of z.
  export fn expc128(z: c128) c128;

  // Returns true if the given complex number is infinite.
  export fn isinf(z: c128) bool;

  // Returns true if the given complex number is NaN -- that is -- either
  // component is NaN and neither component is an infinity.
  export fn isnan(z: c128) bool;

  // Returns the natural logarithm of z.
  export fn logc128(z: c128) c128;

  // Negates z.
  export fn negc64(z: c64) c64;

  // Negates z.
  export fn negc128(z: c128) c128;

  // Creates a new `c128` from the polar coordinates (r, theta).
  export fn rectc128(r: f64, theta: f64) c128;

  // Returns the polar coordinates of z.
  export fn polarc128(z: c128) (f64, f64);

  // Returns a raised to the power of b.
  export fn powc128(a: c128, b: c128) c128;

  // Projects z onto the surface of a Riemann Sphere. If z is finite, it projects
  // to itself. If z is infinite, it projects to positive infinity on the real
  // axis.
  export fn projc64(z: c64) c64;

  // Projects z onto the surface of a Riemann Sphere. If z is finite, it projects
  // to itself. If z is infinite, it projects to positive infinity on the real
  // axis.
  export fn projc128(z: c128) c128;

  // Returns the square root of z.
  export fn sqrtc128(z: c128) c128;

  // Returns the sine of z, in radians.
  export fn sinc128(z: c128) c128;

  // Returns the hyperbolic sine of z.
  export fn sinhc128(z: c128) c128;

  // Returns the arcsine, in radians, of z.
  export fn asinc128(z: c128) c128;

  // Returns the inverse hyperbolic sine of z.
  export fn asinhc128(z: c128) c128;

  // Returns the cosine of z, in radians.
  export fn cosc128(z: c128) c128;

  // Returns the hyperbolic cosine of z.
  export fn coshc128(z: c128) c128;

  // Returns the arccosine, in radians, of z.
  export fn acosc128(z: c128) c128;

  // Returns the inverse hyperbolic cosine of z.
  export fn acoshc128(z: c128) c128;

  // Returns the tangent of x.
  export fn tanc128(x: c128) c128;

  // Returns the hyperbolic tangent of x.
  export fn tanhc128(x: c128) c128;

  // Returns the inverse tangent of x.
  export fn atanc128(x: c128) c128;

  // Returns the inverse hyperbolic tangent of x.
  export fn atanhc128(x: c128) c128;

}
