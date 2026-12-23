// Use `import math.complex` for complex support. The module provides `complex` and `Complex`.
module complex

  // Complex Modulus value
  // mod() and abs() return the same
  pub fn (s Complex) abs() f64

  // Complex Arc Consine / Consine Inverse
  // Based on
  // http://www.milefoot.com/math/complex/summaryops.htm
  pub fn (s Complex) acos() Complex

  // Complex Hyperbolic Arc Consine / Consine Inverse
  // Based on
  // http://www.suitcaseofdreams.net/Inverse__Hyperbolic_Functions.htm
  pub fn (s Complex) acosh() Complex

  // Complex Arc Cotangent / Cotangent Inverse
  // Based on
  // http://www.suitcaseofdreams.net/Inverse_Functions.htm
  pub fn (s Complex) acot() Complex

  // Complex Hyperbolic Arc Cotangent / Cotangent Inverse
  // Based on
  // http://www.suitcaseofdreams.net/Inverse__Hyperbolic_Functions.htm
  pub fn (s Complex) acoth() Complex

  // Complex Arc Cosecant / Cosecant Inverse
  // Based on
  // http://www.suitcaseofdreams.net/Inverse_Functions.htm
  pub fn (s Complex) acsc() Complex

  // Complex Hyperbolic Arc Cosecant / Cosecant Inverse
  // Based on
  // http://www.suitcaseofdreams.net/Inverse__Hyperbolic_Functions.htm
  pub fn (s Complex) acsch() Complex

  // Complex Addition c1.add(c2)
  pub fn (s Complex) add(c2 Complex) Complex

  // Complex Additive Inverse
  // Based on
  // http://tutorial.math.lamar.edu/Extras/ComplexPrimer/Arithmetic.aspx
  pub fn (s Complex) addinv() Complex

  // Complex Angle
  pub fn (s Complex) angle() f64

  // Complex Argument
  // Based on
  // http://mathworld.wolfram.com/ComplexArgument.html
  pub fn (s Complex) arg() f64

  // Complex Arc Secant / Secant Inverse
  // Based on
  // http://www.suitcaseofdreams.net/Inverse_Functions.htm
  pub fn (s Complex) asec() Complex

  // Complex Arc Sin / Sin Inverse
  // Based on
  // http://www.milefoot.com/math/complex/summaryops.htm
  pub fn (s Complex) asin() Complex

  // Complex Hyperbolic Arc Sin / Sin Inverse
  // Based on
  // http://www.suitcaseofdreams.net/Inverse__Hyperbolic_Functions.htm
  pub fn (s Complex) asinh() Complex

  // Complex Arc Tangent / Tangent Inverse
  // Based on
  // http://www.milefoot.com/math/complex/summaryops.htm
  pub fn (s Complex) atan() Complex

  // Complex Hyperbolic Arc Tangent / Tangent Inverse
  // Based on
  // http://www.suitcaseofdreams.net/Inverse__Hyperbolic_Functions.htm
  pub fn (s Complex) atanh() Complex

  // Complex Conjugate
  pub fn (s Complex) conjugate() Complex

  // Complex Cosine
  // Based on
  // http://www.milefoot.com/math/complex/functionsofi.htm
  pub fn (s Complex) cos() Complex

  // Complex Hyperbolic Cosine
  // Based on
  // http://www.milefoot.com/math/complex/functionsofi.htm
  pub fn (s Complex) cosh() Complex

  // Complex Cotangent
  // Based on
  // http://www.suitcaseofdreams.net/Trigonometric_Functions.htm
  pub fn (s Complex) cot() Complex

  // Complex Hyperbolic Cotangent
  // Based on
  // http://www.suitcaseofdreams.net/Hyperbolic_Functions.htm
  pub fn (s Complex) coth() Complex

  // Complex raised to Complex Power
  // Based on
  // http://mathworld.wolfram.com/ComplexExponentiation.html
  pub fn (s Complex) cpow(p Complex) Complex

  // Complex Cosecant
  // Based on
  // http://www.suitcaseofdreams.net/Trigonometric_Functions.htm
  pub fn (s Complex) csc() Complex

  // Complex Hyperbolic Cosecant
  // Based on
  // http://www.suitcaseofdreams.net/Hyperbolic_Functions.htm
  pub fn (s Complex) csch() Complex

  // Complex Division c1.divide(c2)
  pub fn (s Complex) divide(c2 Complex) Complex

  // Complex Equals
  pub fn (s Complex) equals(c2 Complex) bool

  // Complex Exponential
  // Using Euler's Identity
  // Based on
  // https://www.math.wisc.edu/~angenent/Free-Lecture-Notes/freecomplexnumbers.pdf
  pub fn (s Complex) exp() Complex

  // Complex Natural Logarithm
  // Based on
  // http://www.chemistrylearning.com/logarithm-of-complex-number/
  pub fn (s Complex) ln() Complex

  // Complex Log Base Complex
  // Based on
  // http://www.milefoot.com/math/complex/summaryops.htm
  pub fn (s Complex) log(base Complex) Complex

  // mod returns the modulus value of `c`
  pub fn (s Complex) mod() f64

  // Complex Multiplicative Inverse
  // Based on
  // http://tutorial.math.lamar.edu/Extras/ComplexPrimer/Arithmetic.aspx
  pub fn (s Complex) mulinv() Complex

  // Complex Multiplication c1.multiply(c2)
  pub fn (s Complex) multiply(c2 Complex) Complex

  // Complex Power
  // Based on
  // https://www.khanacademy.org/math/precalculus/imaginary-and-complex-numbers/multiplying-and-dividing-complex-numbers-in-polar-form/a/complex-number-polar-form-review
  pub fn (s Complex) pow(n f64) Complex

  // Complex nth root
  pub fn (s Complex) root(n f64) Complex

  // Complex Secant
  // Based on
  // http://www.suitcaseofdreams.net/Trigonometric_Functions.htm
  pub fn (s Complex) sec() Complex

  // Complex Hyperbolic Secant
  // Based on
  // http://www.suitcaseofdreams.net/Hyperbolic_Functions.htm
  pub fn (s Complex) sech() Complex

  // Complex Sin
  // Based on
  // http://www.milefoot.com/math/complex/functionsofi.htm
  pub fn (s Complex) sin() Complex

  // Complex Hyperbolic Sin
  // Based on
  // http://www.milefoot.com/math/complex/functionsofi.htm
  pub fn (s Complex) sinh() Complex

  // To String method
  pub fn (s Complex) str() string

  // Complex Subtraction c1.subtract(c2)
  pub fn (s Complex) subtract(c2 Complex) Complex

  // Complex Tangent
  // Based on
  // http://www.milefoot.com/math/complex/functionsofi.htm
  pub fn (s Complex) tan() Complex

  // Complex Hyperbolic Tangent
  // Based on
  // http://www.milefoot.com/math/complex/functionsofi.htm
  pub fn (s Complex) tanh() Complex

  // complex returns a complex struct with the given `real` and `imaginary` values
  pub fn complex(real f64, imaginary f64) Complex
  // Represents complex in `math.complex`. Returned by `complex.complex()`.
  pub struct Complex {
  pub:
    // Im of `Complex`. Used by `str()` and `abs()`.
    im f64
    // Re of `Complex`. Used by `str()` and `abs()`.
    re f64
  }
