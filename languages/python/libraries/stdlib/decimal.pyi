"""
Decimal fixed-point and floating-point arithmetic.
"""

class DecimalTuple(NamedTuple):
  """
  Extends `NamedTuple` for decimal tuple. Returned by `decimal.Decimal.as_tuple()`.
  """

  sign: int
  """
  Read `value.sign` on a `DecimalTuple` instance. The annotated type is `int`.
  """

  digits: tuple[int, ...]
  """
  Read `value.digits` on a `DecimalTuple` instance. The annotated type is `tuple[int, ...]`.
  """

  exponent: int | Literal['n', 'N', 'F']
  """
  Read `value.exponent` on a `DecimalTuple` instance. The annotated type is `int | Literal['n', 'N', 'F']`.
  """

class DecimalException(ArithmeticError):
  """
  Base class for arithmetic errors.
  """

class Clamped(DecimalException):
  """
  Base class for arithmetic errors.
  """

class InvalidOperation(DecimalException):
  """
  Base class for arithmetic errors.
  """

class ConversionSyntax(InvalidOperation):
  """
  Base class for arithmetic errors.
  """

class DivisionByZero(DecimalException, ZeroDivisionError):
  """
  Second argument to a division or modulo operation was zero.
  """

class DivisionImpossible(InvalidOperation):
  """
  Base class for arithmetic errors.
  """

class DivisionUndefined(InvalidOperation, ZeroDivisionError):
  """
  Second argument to a division or modulo operation was zero.
  """

class Inexact(DecimalException):
  """
  Base class for arithmetic errors.
  """

class InvalidContext(InvalidOperation):
  """
  Base class for arithmetic errors.
  """

class Rounded(DecimalException):
  """
  Base class for arithmetic errors.
  """

class Subnormal(DecimalException):
  """
  Base class for arithmetic errors.
  """

class Overflow(Inexact, Rounded):
  """
  Base class for arithmetic errors.
  """

class Underflow(Inexact, Rounded, Subnormal):
  """
  Base class for arithmetic errors.
  """

class FloatOperation(DecimalException, TypeError):
  """
  Base class for arithmetic errors.
  """

class Decimal:
  """
  Construct a new Decimal object. 'value' can be an integer, string, tuple, or another Decimal object. If no value is given, return Decimal('0'). The context does not affect the conversion and is only passed to determine if the InvalidOperation trap is active.
  """

  def from_number(self, number: Decimal | float, /) -> Decimal:
    """
    Class method that converts a real number to a decimal number, exactly.
    """
    ...

  def from_float(self, f: float, /) -> Decimal:
    """
    Class method that converts a float to a decimal number, exactly. Since 0.1 is not exactly representable in binary floating point, Decimal.from_float(0.1) is not the same as Decimal('0.1').
    """
    ...

  def compare(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    a or b is a NaN ==> Decimal('NaN') a < b ==> Decimal('-1') a == b ==> Decimal('0') a > b ==> Decimal('1')
    """
    ...

  def as_tuple(self) -> DecimalTuple:
    """
    Return a tuple representation of the number.
    """
    ...

  def as_integer_ratio(self) -> tuple[int, int]:
    """
    Return a pair of integers, whose ratio is exactly equal to the original Decimal and with a positive denominator. The ratio is in lowest terms. Raise OverflowError on infinities and a ValueError on NaNs.
    """
    ...

  def to_eng_string(self, context: Context | None=None) -> str:
    """
    Convert to an engineering-type string. Engineering notation has an exponent which is a multiple of 3, so there are up to 3 digits left of the decimal place. For example, Decimal('123E+1') is converted to Decimal('1.23E+3').
    """
    ...

  def remainder_near(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Return the remainder from dividing self by other. This differs from self % other in that the sign of the remainder is chosen so as to minimize its absolute value. More precisely, the return value is self - n * other where n is the integer nearest to the exact value of self / other, and if two integers are equally near then the even one is chosen.
    """
    ...

  real: Decimal
  """
  Real exposed by `Decimal`. Read it from the instance as `obj.real`.
  """

  imag: Decimal
  """
  Imag exposed by `Decimal`. Read it from the instance as `obj.imag`.
  """

  def conjugate(self) -> Decimal:
    """
    Just returns self, this method is only to comply with the Decimal Specification.
    """
    ...

  def fma(self, other: _Decimal, third: _Decimal, context: Context | None=None) -> Decimal:
    """
    Fused multiply-add. Return self*other+third with no rounding of the intermediate product self*other.
    """
    ...

  def normalize(self, context: Context | None=None) -> Decimal:
    """
    Normalize the number by stripping the rightmost trailing zeros and converting any result equal to Decimal('0') to Decimal('0e0'). Used for producing canonical values for members of an equivalence class. For example, Decimal('32.100') and Decimal('0.321000e+2') both normalize to the equivalent value Decimal('32.1').
    """
    ...

  def quantize(self, exp: _Decimal, rounding: str | None=None, context: Context | None=None) -> Decimal:
    """
    Return a value equal to the first operand after rounding and having the exponent of the second operand.
    """
    ...

  def same_quantum(self, other: _Decimal, context: Context | None=None) -> bool:
    """
    Test whether self and other have the same exponent or whether both are NaN.
    """
    ...

  def to_integral_exact(self, rounding: str | None=None, context: Context | None=None) -> Decimal:
    """
    Round to the nearest integer, signaling Inexact or Rounded as appropriate if rounding occurs. The rounding mode is determined by the rounding parameter if given, else by the given context. If neither parameter is given, then the rounding mode of the current default context is used.
    """
    ...

  def to_integral_value(self, rounding: str | None=None, context: Context | None=None) -> Decimal:
    """
    Round to the nearest integer without signaling Inexact or Rounded. The rounding mode is determined by the rounding parameter if given, else by the given context. If neither parameter is given, then the rounding mode of the current default context is used.
    """
    ...

  def to_integral(self, rounding: str | None=None, context: Context | None=None) -> Decimal:
    """
    Identical to the to_integral_value() method. The to_integral() name has been kept for compatibility with older versions.
    """
    ...

  def sqrt(self, context: Context | None=None) -> Decimal:
    """
    Return the square root of the argument to full precision. The result is correctly rounded using the ROUND_HALF_EVEN rounding mode.
    """
    ...

  def max(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Maximum of self and other. If one operand is a quiet NaN and the other is numeric, the numeric operand is returned.
    """
    ...

  def min(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Minimum of self and other. If one operand is a quiet NaN and the other is numeric, the numeric operand is returned.
    """
    ...

  def adjusted(self) -> int:
    """
    Return the adjusted exponent of the number. Defined as exp + digits - 1.
    """
    ...

  def canonical(self) -> Decimal:
    """
    Return the canonical encoding of the argument. Currently, the encoding of a Decimal instance is always canonical, so this operation returns its argument unchanged.
    """
    ...

  def compare_signal(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Identical to compare, except that all NaNs signal.
    """
    ...

  def compare_total(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Quiet and signaling NaNs are also included in the total ordering. The result of this function is Decimal('0') if both operands have the same representation, Decimal('-1') if the first operand is lower in the total order than the second, and Decimal('1') if the first operand is higher in the total order than the second operand. See the specification for details of the total order.
    """
    ...

  def compare_total_mag(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Compare two operands using their abstract representation rather than their value as in compare_total(), but ignoring the sign of each operand.
    """
    ...

  def copy_abs(self) -> Decimal:
    """
    Return the absolute value of the argument. This operation is unaffected by context and is quiet: no flags are changed and no rounding is performed.
    """
    ...

  def copy_negate(self) -> Decimal:
    """
    Return the negation of the argument. This operation is unaffected by context and is quiet: no flags are changed and no rounding is performed.
    """
    ...

  def copy_sign(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    This operation is unaffected by context and is quiet: no flags are changed and no rounding is performed. As an exception, the C version may raise InvalidOperation if the second operand cannot be converted exactly.
    """
    ...

  def exp(self, context: Context | None=None) -> Decimal:
    """
    Return the value of the (natural) exponential function e**x at the given number. The function always uses the ROUND_HALF_EVEN mode and the result is correctly rounded.
    """
    ...

  def is_canonical(self) -> bool:
    """
    Return True if the argument is canonical and False otherwise. Currently, a Decimal instance is always canonical, so this operation always returns True.
    """
    ...

  def is_finite(self) -> bool:
    """
    Return True if the argument is a finite number, and False if the argument is infinite or a NaN.
    """
    ...

  def is_infinite(self) -> bool:
    """
    Return True if the argument is either positive or negative infinity and False otherwise.
    """
    ...

  def is_nan(self) -> bool:
    """
    Return True if the argument is a (quiet or signaling) NaN and False otherwise.
    """
    ...

  def is_normal(self, context: Context | None=None) -> bool:
    """
    Return True if the argument is a normal finite non-zero number with an adjusted exponent greater than or equal to Emin. Return False if the argument is zero, subnormal, infinite or a NaN.
    """
    ...

  def is_qnan(self) -> bool:
    """
    Return True if the argument is a quiet NaN, and False otherwise.
    """
    ...

  def is_signed(self) -> bool:
    """
    Return True if the argument has a negative sign and False otherwise. Note that both zeros and NaNs can carry signs.
    """
    ...

  def is_snan(self) -> bool:
    """
    Return True if the argument is a signaling NaN and False otherwise.
    """
    ...

  def is_subnormal(self, context: Context | None=None) -> bool:
    """
    Return True if the argument is subnormal, and False otherwise. A number is subnormal if it is non-zero, finite, and has an adjusted exponent less than Emin.
    """
    ...

  def is_zero(self) -> bool:
    """
    Return True if the argument is a (positive or negative) zero and False otherwise.
    """
    ...

  def ln(self, context: Context | None=None) -> Decimal:
    """
    Return the natural (base e) logarithm of the operand. The function always uses the ROUND_HALF_EVEN mode and the result is correctly rounded.
    """
    ...

  def log10(self, context: Context | None=None) -> Decimal:
    """
    Return the base ten logarithm of the operand. The function always uses the ROUND_HALF_EVEN mode and the result is correctly rounded.
    """
    ...

  def logb(self, context: Context | None=None) -> Decimal:
    """
    For a non-zero number, return the adjusted exponent of the operand as a Decimal instance. If the operand is a zero, then Decimal('-Infinity') is returned and the DivisionByZero condition is raised. If the operand is an infinity then Decimal('Infinity') is returned.
    """
    ...

  def logical_and(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Applies an 'and' operation between self and other's digits.
    """
    ...

  def logical_invert(self, context: Context | None=None) -> Decimal:
    """
    Invert all its digits.
    """
    ...

  def logical_or(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Applies an 'or' operation between self and other's digits.
    """
    ...

  def logical_xor(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Applies an 'xor' operation between self and other's digits.
    """
    ...

  def max_mag(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Similar to the max() method, but the comparison is done using the absolute values of the operands.
    """
    ...

  def min_mag(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Similar to the min() method, but the comparison is done using the absolute values of the operands.
    """
    ...

  def next_minus(self, context: Context | None=None) -> Decimal:
    """
    Return the largest number representable in the given context (or in the current default context if no context is given) that is smaller than the given operand.
    """
    ...

  def next_plus(self, context: Context | None=None) -> Decimal:
    """
    Return the smallest number representable in the given context (or in the current default context if no context is given) that is larger than the given operand.
    """
    ...

  def next_toward(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    If the two operands are unequal, return the number closest to the first operand in the direction of the second operand. If both operands are numerically equal, return a copy of the first operand with the sign set to be the same as the sign of the second operand.
    """
    ...

  def number_class(self, context: Context | None=None) -> str:
    """
    * '-Infinity', indicating that the operand is negative infinity. * '-Normal', indicating that the operand is a negative normal number. * '-Subnormal', indicating that the operand is negative and subnormal. * '-Zero', indicating that the operand is a negative zero. * '+Zero', indicating that the operand is a positive zero. * '+Subnormal', indicating that the operand is positive and subnormal.
    """
    ...

  def radix(self) -> Decimal:
    """
    Return Decimal(10), the radix (base) in which the Decimal class does all its arithmetic. Included for compatibility with the specification.
    """
    ...

  def rotate(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Return the result of rotating the digits of the first operand by an amount specified by the second operand. The second operand must be an integer in the range -precision through precision. The absolute value of the second operand gives the number of places to rotate. If the second operand is positive then rotation is to the left; otherwise rotation is to the right.
    """
    ...

  def scaleb(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Return the first operand with the exponent adjusted the second. Equivalently, return the first operand multiplied by 10**other. The second operand must be an integer.
    """
    ...

  def shift(self, other: _Decimal, context: Context | None=None) -> Decimal:
    """
    Return the result of shifting the digits of the first operand by an amount specified by the second operand. The second operand must be an integer in the range -precision through precision. The absolute value of the second operand gives the number of places to shift. If the second operand is positive, then the shift is to the left; otherwise the shift is to the right. Digits shifted into the coefficient are zeros.
    """
    ...

class Context:
  """
  Creates a new context.  If a field is not specified or is `None`, the default values are copied from the `DefaultContext`.  If the *flags* field is not specified or is `None`, all flags are cleared.
  """

  prec: int
  """
  An integer in the range [`1`, `MAX_PREC`] that sets the precision for arithmetic operations in the context.
  """

  rounding: str
  """
  One of the constants listed in the section `Rounding Modes`_.
  """

  Emin: int
  """
  Integers specifying the outer limits allowable for exponents. *Emin* must be in the range [`MIN_EMIN`, `0`], *Emax* in the range [`0`, `MAX_EMAX`].
  """

  Emax: int
  """
  Read `value.Emax` on a `Context` instance. The annotated type is `int`.
  """

  capitals: int
  """
  Either `0` or `1` (the default). If set to `1`, exponents are printed with a capital `E`; otherwise, a lowercase `e` is used: `Decimal('6.02e+23')`.
  """

  clamp: int
  """
  Either `0` (the default) or `1`.  If set to `1`, the exponent `e` of a `Decimal` instance representable in this context is strictly limited to the range `Emin - prec + 1 <= e <= Emax - prec + 1`. If *clamp* is `0` then a weaker condition holds: the adjusted exponent of the `Decimal` instance is at most `Context.Emax`.
  """

  traps: dict[_TrapType, bool]
  """
  Lists of any signals to be set. Generally, new contexts should only set traps and leave the flags clear.
  """

  flags: dict[_TrapType, bool]
  """
  Read `value.flags` on a `Context` instance. The annotated type is `dict[_TrapType, bool]`.
  """

  def clear_flags(self) -> None:
    """
    Reset all flags to False.
    """
    ...

  def clear_traps(self) -> None:
    """
    Set all traps to False.
    """
    ...

  def copy(self) -> Context:
    """
    Return a duplicate of the context.
    """
    ...

  def Etiny(self) -> int:
    """
    Return a value equal to Emin - prec + 1, which is the minimum exponent value for subnormal results. When underflow occurs, the exponent is set to Etiny.
    """
    ...

  def Etop(self) -> int:
    """
    Return a value equal to Emax - prec + 1. This is the maximum exponent if the _clamp field of the context is set to 1 (IEEE clamp mode). Etop() must not be negative.
    """
    ...

  def create_decimal(self, num: _DecimalNew='0', /) -> Decimal:
    """
    Create a new Decimal instance from num, using self as the context. Unlike the Decimal constructor, this function observes the context limits.
    """
    ...

  def create_decimal_from_float(self, f: float, /) -> Decimal:
    """
    Create a new Decimal instance from float f. Unlike the Decimal.from_float() class method, this function observes the context limits.
    """
    ...

  def abs(self, x: _Decimal, /) -> Decimal:
    """
    Return the absolute value of x.
    """
    ...

  def add(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return the sum of x and y.
    """
    ...

  def canonical(self, x: Decimal, /) -> Decimal:
    """
    Return a new instance of x.
    """
    ...

  def compare(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Compare x and y numerically.
    """
    ...

  def compare_signal(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Compare x and y numerically. All NaNs signal.
    """
    ...

  def compare_total(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Compare x and y using their abstract representation.
    """
    ...

  def compare_total_mag(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Compare x and y using their abstract representation, ignoring sign.
    """
    ...

  def copy_abs(self, x: _Decimal, /) -> Decimal:
    """
    Return a copy of x with the sign set to 0.
    """
    ...

  def copy_decimal(self, x: _Decimal, /) -> Decimal:
    """
    Return a copy of Decimal x.
    """
    ...

  def copy_negate(self, x: _Decimal, /) -> Decimal:
    """
    Return a copy of x with the sign inverted.
    """
    ...

  def copy_sign(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Copy the sign from y to x.
    """
    ...

  def divide(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return x divided by y.
    """
    ...

  def divide_int(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return x divided by y, truncated to an integer.
    """
    ...

  def divmod(self, x: _Decimal, y: _Decimal, /) -> tuple[Decimal, Decimal]:
    """
    Return quotient and remainder of the division x / y.
    """
    ...

  def exp(self, x: _Decimal, /) -> Decimal:
    """
    Return e ** x.
    """
    ...

  def fma(self, x: _Decimal, y: _Decimal, z: _Decimal, /) -> Decimal:
    """
    Return x multiplied by y, plus z.
    """
    ...

  def is_canonical(self, x: _Decimal, /) -> bool:
    """
    Return True if x is canonical, False otherwise.
    """
    ...

  def is_finite(self, x: _Decimal, /) -> bool:
    """
    Return True if x is finite, False otherwise.
    """
    ...

  def is_infinite(self, x: _Decimal, /) -> bool:
    """
    Return True if x is infinite, False otherwise.
    """
    ...

  def is_nan(self, x: _Decimal, /) -> bool:
    """
    Return True if x is a qNaN or sNaN, False otherwise.
    """
    ...

  def is_normal(self, x: _Decimal, /) -> bool:
    """
    Return True if x is a normal number, False otherwise.
    """
    ...

  def is_qnan(self, x: _Decimal, /) -> bool:
    """
    Return True if x is a quiet NaN, False otherwise.
    """
    ...

  def is_signed(self, x: _Decimal, /) -> bool:
    """
    Return True if x is negative, False otherwise.
    """
    ...

  def is_snan(self, x: _Decimal, /) -> bool:
    """
    Return True if x is a signaling NaN, False otherwise.
    """
    ...

  def is_subnormal(self, x: _Decimal, /) -> bool:
    """
    Return True if x is subnormal, False otherwise.
    """
    ...

  def is_zero(self, x: _Decimal, /) -> bool:
    """
    Return True if x is a zero, False otherwise.
    """
    ...

  def ln(self, x: _Decimal, /) -> Decimal:
    """
    Return the natural (base e) logarithm of x.
    """
    ...

  def log10(self, x: _Decimal, /) -> Decimal:
    """
    Return the base 10 logarithm of x.
    """
    ...

  def logb(self, x: _Decimal, /) -> Decimal:
    """
    Return the exponent of the magnitude of the operand's MSD.
    """
    ...

  def logical_and(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Applies the logical operation 'and' between each operand's digits.
    """
    ...

  def logical_invert(self, x: _Decimal, /) -> Decimal:
    """
    Invert all the digits in the operand.
    """
    ...

  def logical_or(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Applies the logical operation 'or' between each operand's digits.
    """
    ...

  def logical_xor(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Applies the logical operation 'xor' between each operand's digits.
    """
    ...

  def max(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Compare the values numerically and return the maximum.
    """
    ...

  def max_mag(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Compare the values numerically with their sign ignored.
    """
    ...

  def min(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Compare the values numerically and return the minimum.
    """
    ...

  def min_mag(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Compare the values numerically with their sign ignored.
    """
    ...

  def minus(self, x: _Decimal, /) -> Decimal:
    """
    Minus corresponds to the unary prefix minus operator in Python, but applies the context to the result.
    """
    ...

  def multiply(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return the product of x and y.
    """
    ...

  def next_minus(self, x: _Decimal, /) -> Decimal:
    """
    Return the largest representable number smaller than x.
    """
    ...

  def next_plus(self, x: _Decimal, /) -> Decimal:
    """
    Return the smallest representable number larger than x.
    """
    ...

  def next_toward(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return the number closest to x, in the direction towards y.
    """
    ...

  def normalize(self, x: _Decimal, /) -> Decimal:
    """
    Reduce x to its simplest form. Alias for reduce(x).
    """
    ...

  def number_class(self, x: _Decimal, /) -> str:
    """
    Return an indication of the class of x.
    """
    ...

  def plus(self, x: _Decimal, /) -> Decimal:
    """
    Plus corresponds to the unary prefix plus operator in Python, but applies the context to the result.
    """
    ...

  def power(self, a: _Decimal, b: _Decimal, modulo: _Decimal | None=None) -> Decimal:
    """
    Compute a**b. If 'a' is negative, then 'b' must be integral. The result will be inexact unless 'a' is integral and the result is finite and can be expressed exactly in 'precision' digits. In the Python version the result is always correctly rounded, in the C version the result is almost always correctly rounded.
    """
    ...

  def quantize(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return a value equal to x (rounded), having the exponent of y.
    """
    ...

  def radix(self) -> Decimal:
    """
    Just returns 10, as this is Decimal, :)
    """
    ...

  def remainder(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return the remainder from integer division. The sign of the result, if non-zero, is the same as that of the original dividend.
    """
    ...

  def remainder_near(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return x - y * n, where n is the integer nearest the exact value of x / y (if the result is 0 then its sign will be the sign of x).
    """
    ...

  def rotate(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return a copy of x, rotated by y places.
    """
    ...

  def same_quantum(self, x: _Decimal, y: _Decimal, /) -> bool:
    """
    Return True if the two operands have the same exponent.
    """
    ...

  def scaleb(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return the first operand after adding the second value to its exp.
    """
    ...

  def shift(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return a copy of x, shifted by y places.
    """
    ...

  def sqrt(self, x: _Decimal, /) -> Decimal:
    """
    Square root of a non-negative number to context precision.
    """
    ...

  def subtract(self, x: _Decimal, y: _Decimal, /) -> Decimal:
    """
    Return the difference between x and y.
    """
    ...

  def to_eng_string(self, x: _Decimal, /) -> str:
    """
    Convert a number to a string, using engineering notation.
    """
    ...

  def to_sci_string(self, x: _Decimal, /) -> str:
    """
    Convert a number to a string using scientific notation.
    """
    ...

  def to_integral_exact(self, x: _Decimal, /) -> Decimal:
    """
    Round to an integer. Signal if the result is rounded or inexact.
    """
    ...

  def to_integral_value(self, x: _Decimal, /) -> Decimal:
    """
    Round to an integer.
    """
    ...

  def to_integral(self, x: _Decimal, /) -> Decimal:
    """
    Identical to to_integral_value(x).
    """
    ...

HAVE_CONTEXTVAR: bool
"""
The default value is `True`. If Python is configured using the --without-decimal-contextvar option, the C version uses a thread-local rather than a coroutine-local context and the value is `False`.  This is slightly faster in some nested context scenarios.
"""

HAVE_THREADS: bool
"""
The value is `True`.  Deprecated, because Python now always has threads.
"""

MAX_EMAX: int
"""
Reference `decimal.MAX_EMAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(decimal, 'MAX_EMAX')` on other platforms.
"""

MAX_PREC: int
"""
Reference `decimal.MAX_PREC` by name instead of assuming a particular numeric value. Check availability with `hasattr(decimal, 'MAX_PREC')` on other platforms.
"""

MIN_EMIN: int
"""
Reference `decimal.MIN_EMIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(decimal, 'MIN_EMIN')` on other platforms.
"""

MIN_ETINY: int
"""
Reference `decimal.MIN_ETINY` by name instead of assuming a particular numeric value. Check availability with `hasattr(decimal, 'MIN_ETINY')` on other platforms.
"""

ROUND_05UP: str
"""
Declared as `ROUND_05UP = 'ROUND_05UP'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROUND_CEILING: str
"""
Declared as `ROUND_CEILING = 'ROUND_CEILING'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROUND_DOWN: str
"""
Declared as `ROUND_DOWN = 'ROUND_DOWN'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROUND_FLOOR: str
"""
Declared as `ROUND_FLOOR = 'ROUND_FLOOR'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROUND_HALF_DOWN: str
"""
Declared as `ROUND_HALF_DOWN = 'ROUND_HALF_DOWN'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROUND_HALF_EVEN: str
"""
Declared as `ROUND_HALF_EVEN = 'ROUND_HALF_EVEN'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROUND_HALF_UP: str
"""
Declared as `ROUND_HALF_UP = 'ROUND_HALF_UP'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROUND_UP: str
"""
Declared as `ROUND_UP = 'ROUND_UP'`. Use the symbolic name because values can differ between platforms or releases.
"""

BasicContext: Context
"""
This is a standard context defined by the General Decimal Arithmetic Specification.  Precision is set to nine.  Rounding is set to
"""

DefaultContext: Context
"""
This context is used by the `Context` constructor as a prototype for new contexts.  Changing a field (such a precision) has the effect of changing the default for new contexts created by the `Context` constructor.
"""

ExtendedContext: Context
"""
This is a standard context defined by the General Decimal Arithmetic Specification.  Precision is set to nine.  Rounding is set to
"""

def getcontext() -> Context:
  """
  Return the current context for the active thread.
  """
  ...

def localcontext(ctx: Context | None=None, *, prec: int | None=None, rounding: str | None=None, Emin: int | None=None, Emax: int | None=None, capitals: int | None=None, clamp: int | None=None, traps: dict[_TrapType, bool] | None=None, flags: dict[_TrapType, bool] | None=None) -> _ContextManager:
  """
  Return a context manager that will set the current context for the active thread to a copy of *ctx* on entry to the with-statement and restore the previous context when exiting the with-statement. If no context is specified, a copy of the current context is used.  The *kwargs* argument is used to set the attributes of the new context.
  """
  ...

def localcontext(ctx: Context | None=None) -> _ContextManager:
  """
  Return a context manager that will set the current context for the active thread to a copy of *ctx* on entry to the with-statement and restore the previous context when exiting the with-statement. If no context is specified, a copy of the current context is used.  The *kwargs* argument is used to set the attributes of the new context.
  """
  ...

def setcontext(context: Context, /) -> None:
  """
  Set the current context for the active thread to *c*.
  """
  ...

IEEE_CONTEXT_MAX_BITS: int
"""
Reference `decimal.IEEE_CONTEXT_MAX_BITS` by name instead of assuming a particular numeric value. Check availability with `hasattr(decimal, 'IEEE_CONTEXT_MAX_BITS')` on other platforms.
"""

def IEEEContext(bits: int, /) -> Context:
  """
  Return a context object initialized to the proper values for one of the IEEE interchange formats.  The argument must be a multiple of 32 and less than `IEEE_CONTEXT_MAX_BITS`.
  """
  ...

SPEC_VERSION: str
"""
Reference `decimal.SPEC_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(decimal, 'SPEC_VERSION')` on other platforms.
"""
