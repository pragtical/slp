"""
Fraction, infinite-precision, rational numbers.
"""

class Fraction(Rational):
  """
  This class implements rational numbers.
  """

  def from_float(self, f: float) -> Fraction:
    """
    Converts a finite float to a rational number, exactly.
    """
    ...

  def from_decimal(self, dec: Decimal) -> Fraction:
    """
    Converts a finite Decimal instance to a rational number, exactly.
    """
    ...

  def limit_denominator(self, max_denominator: int=1000000) -> Fraction:
    """
    Closest Fraction to self with denominator at most max_denominator.
    """
    ...

  def as_integer_ratio(self) -> tuple[int, int]:
    """
    Return a pair of integers, whose ratio is equal to the original Fraction.
    """
    ...

  def is_integer(self) -> bool:
    """
    Return True if the Fraction is an integer.
    """
    ...

  numerator: int
  """
  Numerator of the Fraction in lowest term.
  """

  denominator: int
  """
  Denominator of the Fraction in lowest terms. Guaranteed to be positive.
  """

  real: Fraction
  """
  Real exposed by `Fraction`. Read it from the instance as `obj.real`.
  """

  imag: Literal[0]
  """
  Imag exposed by `Fraction`. Read it from the instance as `obj.imag`.
  """

  def conjugate(self) -> Fraction:
    """
    Conjugate is a no-op for Reals.
    """
    ...

  def from_number(self, number: float | Rational | _ConvertibleToIntegerRatio) -> Fraction:
    """
    Converts a finite real number to a rational number, exactly.
    """
    ...
