import std/complex

## This module implements complex numbers and basic mathematical operations on them.
module complex

  ## Returns a `Complex[T]` with real part `re` and imaginary part `im`.
  func complex*(re: T; im: T = 0.0): Complex[T]

  ## Returns a `Complex32` with real part `re` and imaginary part `im`.
  func complex32*(re: float32; im: float32 = 0.0): Complex32

  ## Returns a `Complex64` with real part `re` and imaginary part `im`.
  func complex64*(re: float64; im: float64 = 0.0): Complex64

  ## Returns the imaginary unit (`complex32(0, 1)`).
  template im*(arg: typedesc[float32]): Complex32

  ## Returns the imaginary unit (`complex64(0, 1)`).
  template im*(arg: typedesc[float64]): Complex64

  ## Returns `arg` as an imaginary number (`complex32(0, arg)`).
  template im*(arg: float32): Complex32

  ## Returns `arg` as an imaginary number (`complex64(0, arg)`).
  template im*(arg: float64): Complex64

  ## Returns the absolute value of `z`, that is the distance from (0, 0) to `z`.
  func abs*(z: Complex[T]): T

  ## Returns the squared absolute value of `z`, that is the squared distance from (0, 0) to `z`. This is more efficient than `abs(z) ^ 2`.
  func abs2*(z: Complex[T]): T

  ## Returns the phase of `z` as a unit complex number, or 0 if `z` is 0.
  func sgn*(z: Complex[T]): Complex[T]

  ## Returns the complex conjugate of `z` (`complex(z.re, -z.im)`).
  func conjugate*(z: Complex[T]): Complex[T]

  ## Returns the multiplicative inverse of `z` (`1/z`).
  func inv*(z: Complex[T]): Complex[T]

  ## Computes the ([principal](https://en.wikipedia.org/wiki/Square_root#Principal_square_root_of_a_complex_number)) square root of a complex number `z`.
  func sqrt*(z: Complex[T]): Complex[T]

  ## Computes the exponential function (`e^z`).
  func exp*(z: Complex[T]): Complex[T]

  ## Returns the ([principal value](https://en.wikipedia.org/wiki/Complex_logarithm#Principal_value) of the) natural logarithm of `z`.
  func ln*(z: Complex[T]): Complex[T]

  ## Returns the logarithm base 10 of `z`.
  func log10*(z: Complex[T]): Complex[T]

  ## Returns the logarithm base 2 of `z`.
  func log2*(z: Complex[T]): Complex[T]

  ## `x` raised to the power of `y`.
  func pow*(x, y: Complex[T]): Complex[T]

  ## The complex number `x` raised to the power of the real number `y`.
  func pow*(x: Complex[T]; y: T): Complex[T]

  ## Returns the sine of `z`.
  func sin*(z: Complex[T]): Complex[T]

  ## Returns the inverse sine of `z`.
  func arcsin*(z: Complex[T]): Complex[T]

  ## Returns the cosine of `z`.
  func cos*(z: Complex[T]): Complex[T]

  ## Returns the inverse cosine of `z`.
  func arccos*(z: Complex[T]): Complex[T]

  ## Returns the tangent of `z`.
  func tan*(z: Complex[T]): Complex[T]

  ## Returns the inverse tangent of `z`.
  func arctan*(z: Complex[T]): Complex[T]

  ## Returns the cotangent of `z`.
  func cot*(z: Complex[T]): Complex[T]

  ## Returns the inverse cotangent of `z`.
  func arccot*(z: Complex[T]): Complex[T]

  ## Returns the secant of `z`.
  func sec*(z: Complex[T]): Complex[T]

  ## Returns the inverse secant of `z`.
  func arcsec*(z: Complex[T]): Complex[T]

  ## Returns the cosecant of `z`.
  func csc*(z: Complex[T]): Complex[T]

  ## Returns the inverse cosecant of `z`.
  func arccsc*(z: Complex[T]): Complex[T]

  ## Returns the hyperbolic sine of `z`.
  func sinh*(z: Complex[T]): Complex[T]

  ## Returns the inverse hyperbolic sine of `z`.
  func arcsinh*(z: Complex[T]): Complex[T]

  ## Returns the hyperbolic cosine of `z`.
  func cosh*(z: Complex[T]): Complex[T]

  ## Returns the inverse hyperbolic cosine of `z`.
  func arccosh*(z: Complex[T]): Complex[T]

  ## Returns the hyperbolic tangent of `z`.
  func tanh*(z: Complex[T]): Complex[T]

  ## Returns the inverse hyperbolic tangent of `z`.
  func arctanh*(z: Complex[T]): Complex[T]

  ## Returns the hyperbolic cotangent of `z`.
  func coth*(z: Complex[T]): Complex[T]

  ## Returns the inverse hyperbolic cotangent of `z`.
  func arccoth*(z: Complex[T]): Complex[T]

  ## Returns the hyperbolic secant of `z`.
  func sech*(z: Complex[T]): Complex[T]

  ## Returns the inverse hyperbolic secant of `z`.
  func arcsech*(z: Complex[T]): Complex[T]

  ## Returns the hyperbolic cosecant of `z`.
  func csch*(z: Complex[T]): Complex[T]

  ## Returns the inverse hyperbolic cosecant of `z`.
  func arccsch*(z: Complex[T]): Complex[T]

  ## Returns the phase (or argument) of `z`, that is the angle in polar representation.
  func phase*(z: Complex[T]): T

  ## Returns `z` in polar coordinates.
  func polar*(z: Complex[T]): tuple[r, phi: T]

  ## Returns the complex number with polar coordinates `r` and `phi`.
  func rect*(r, phi: T): Complex[T]

  ## Checks if two complex values are almost equal, using the [machine epsilon](https://en.wikipedia.org/wiki/Machine_epsilon).
  func almostEqual*(x, y: Complex[T]; unitsInLastPlace: Natural = 4): bool

  ## Standard format implementation for `Complex`. It makes little sense to call this directly, but it is required to exist by the `&` macro. For complex numbers, we add a specific 'j' specifier, which formats the value as (A+Bj) like in mathematics.
  proc formatValue*(result: var string; value: Complex; specifier: string)
