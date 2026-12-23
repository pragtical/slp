"""
Abstract Base Classes (ABCs) for numbers, according to PEP 3141.
"""

class Number:
  """
  All numbers inherit from this class.
  """

class Complex(Number):
  """
  Subclasses of this type describe complex numbers and include the operations that work on the built-in `complex` type. These are: conversions to
  """

  real: _RealLike
  """
  Abstract. Retrieves the real component of this number.
  """

  imag: _RealLike
  """
  Abstract. Retrieves the imaginary component of this number.
  """

  def conjugate(self) -> _ComplexLike:
    """
    (x+y*i).conjugate() returns (x-y*i).
    """
    ...

class Real(Complex):
  """
  To `Complex`, `!Real` adds the operations that work on real numbers.
  """

  real: _RealLike
  """
  Real numbers are their real component.
  """

  imag: Literal[0]
  """
  Real numbers have no imaginary component.
  """

  def conjugate(self) -> _RealLike:
    """
    Conjugate is a no-op for Reals.
    """
    ...

class Rational(Real):
  """
  To Real, Rational adds numerator and denominator properties.
  """

  numerator: _IntegralLike
  """
  Abstract.  The numerator of this rational number.
  """

  denominator: _IntegralLike
  """
  Abstract.  The denominator of this rational number.
  """

class Integral(Rational):
  """
  Subtypes `Rational` and adds a conversion to `int`.  Provides defaults for `float`, `Rational.numerator`, and
  """

  numerator: _IntegralLike
  """
  Integers are their own numerators.
  """

  denominator: Literal[1]
  """
  Integers have a denominator of 1.
  """
