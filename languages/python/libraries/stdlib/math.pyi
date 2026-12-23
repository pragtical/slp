"""
This module provides access to the mathematical functions defined by the C standard.
"""

e: float
"""
The mathematical constant *e* = 2.718281..., to available precision.
"""

pi: float
"""
The mathematical constant *π* = 3.141592..., to available precision.
"""

inf: float
"""
A floating-point positive infinity.  (For negative infinity, use `-math.inf`.)  Equivalent to the output of `float('inf')`.
"""

nan: float
"""
Access `math.nan` as a `float` value after importing `math`.
"""

tau: float
"""
Access `math.tau` as a `float` value after importing `math`.
"""

def acos(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the arc cosine (measured in radians) of x.
  """
  ...

def acosh(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the inverse hyperbolic cosine of x.
  """
  ...

def asin(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the arc sine (measured in radians) of x.
  """
  ...

def asinh(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the inverse hyperbolic sine of x.
  """
  ...

def atan(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the arc tangent (measured in radians) of x.
  """
  ...

def atan2(y: _SupportsFloatOrIndex, x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the arc tangent (measured in radians) of y/x.
  """
  ...

def atanh(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the inverse hyperbolic tangent of x.
  """
  ...

def cbrt(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the cube root of x.
  """
  ...

def ceil(x: _SupportsCeil[_T], /) -> _T:
  """
  Return the ceiling of x as an Integral.
  """
  ...

def ceil(x: _SupportsFloatOrIndex, /) -> int:
  """
  Return the ceiling of x as an Integral.
  """
  ...

def comb(n: SupportsIndex, k: SupportsIndex, /) -> int:
  """
  Number of ways to choose k items from n items without repetition and without order.
  """
  ...

def copysign(x: _SupportsFloatOrIndex, y: _SupportsFloatOrIndex, /) -> float:
  """
  Return a float with the magnitude (absolute value) of x but the sign of y.
  """
  ...

def cos(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the cosine of x (measured in radians).
  """
  ...

def cosh(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the hyperbolic cosine of x.
  """
  ...

def degrees(x: _SupportsFloatOrIndex, /) -> float:
  """
  Convert angle x from radians to degrees.
  """
  ...

def dist(p: Iterable[_SupportsFloatOrIndex], q: Iterable[_SupportsFloatOrIndex], /) -> float:
  """
  Return the Euclidean distance between two points p and q.
  """
  ...

def erf(x: _SupportsFloatOrIndex, /) -> float:
  """
  Error function at x.
  """
  ...

def erfc(x: _SupportsFloatOrIndex, /) -> float:
  """
  Complementary error function at x.
  """
  ...

def exp(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return e raised to the power of x.
  """
  ...

def exp2(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return 2 raised to the power of x.
  """
  ...

def expm1(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return exp(x)-1.
  """
  ...

def fabs(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the absolute value of the float x.
  """
  ...

def factorial(x: SupportsIndex, /) -> int:
  """
  Return factorial of the nonnegative integer *n*.
  """
  ...

def floor(x: _SupportsFloor[_T], /) -> _T:
  """
  Return the floor of x as an Integral.
  """
  ...

def floor(x: _SupportsFloatOrIndex, /) -> int:
  """
  Return the floor of x as an Integral.
  """
  ...

def fmod(x: _SupportsFloatOrIndex, y: _SupportsFloatOrIndex, /) -> float:
  """
  Return fmod(x, y), according to platform C.
  """
  ...

def fmax(x: _SupportsFloatOrIndex, y: _SupportsFloatOrIndex, /) -> float:
  """
  Fmax using `math`. The result is returned as `float`.
  """
  ...

def fmin(x: _SupportsFloatOrIndex, y: _SupportsFloatOrIndex, /) -> float:
  """
  Fmin using `math`. The result is returned as `float`.
  """
  ...

def frexp(x: _SupportsFloatOrIndex, /) -> tuple[float, int]:
  """
  Return the mantissa and exponent of x, as pair (m, e).
  """
  ...

def fsum(seq: Iterable[_SupportsFloatOrIndex], /) -> float:
  """
  Return an accurate floating-point sum of values in the iterable seq.
  """
  ...

def gamma(x: _SupportsFloatOrIndex, /) -> float:
  """
  Gamma function at x.
  """
  ...

def gcd(*integers: SupportsIndex) -> int:
  """
  Greatest Common Divisor.
  """
  ...

def hypot(*coordinates: _SupportsFloatOrIndex) -> float:
  """
  Multidimensional Euclidean distance from the origin to a point.
  """
  ...

def isclose(a: _SupportsFloatOrIndex, b: _SupportsFloatOrIndex, *, rel_tol: _SupportsFloatOrIndex=1e-09, abs_tol: _SupportsFloatOrIndex=0.0) -> bool:
  """
  Determine whether two floating-point numbers are close in value.
  """
  ...

def isinf(x: _SupportsFloatOrIndex, /) -> bool:
  """
  Return True if x is a positive or negative infinity, and False otherwise.
  """
  ...

def isfinite(x: _SupportsFloatOrIndex, /) -> bool:
  """
  Return True if x is neither an infinity nor a NaN, and False otherwise.
  """
  ...

def isnan(x: _SupportsFloatOrIndex, /) -> bool:
  """
  Return True if x is a NaN (not a number), and False otherwise.
  """
  ...

def isnormal(x: _SupportsFloatOrIndex, /) -> bool:
  """
  Isnormal using `math`. The result is returned as `bool`.
  """
  ...

def issubnormal(x: _SupportsFloatOrIndex, /) -> bool:
  """
  Test for a nonzero floating-point number whose magnitude is below the smallest positive normal value.
  """
  ...

def isqrt(n: SupportsIndex, /) -> int:
  """
  Return the integer part of the square root of the input.
  """
  ...

def lcm(*integers: SupportsIndex) -> int:
  """
  Least Common Multiple.
  """
  ...

def ldexp(x: _SupportsFloatOrIndex, i: int, /) -> float:
  """
  Return x * (2**i).
  """
  ...

def lgamma(x: _SupportsFloatOrIndex, /) -> float:
  """
  Natural logarithm of absolute value of Gamma function at x.
  """
  ...

def log(x: _SupportsFloatOrIndex, base: _SupportsFloatOrIndex=...) -> float:
  """
  log(x, [base=math.e]) Return the logarithm of x to the given base.
  """
  ...

def log10(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the base 10 logarithm of x.
  """
  ...

def log1p(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the natural logarithm of 1+x (base e).
  """
  ...

def log2(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the base 2 logarithm of x.
  """
  ...

def modf(x: _SupportsFloatOrIndex, /) -> tuple[float, float]:
  """
  Return the fractional and integer parts of x.
  """
  ...

def nextafter(x: _SupportsFloatOrIndex, y: _SupportsFloatOrIndex, /, *, steps: SupportsIndex | None=None) -> float:
  """
  Return the floating-point value the given number of steps after x towards y.
  """
  ...

def nextafter(x: _SupportsFloatOrIndex, y: _SupportsFloatOrIndex, /) -> float:
  """
  Return the floating-point value the given number of steps after x towards y.
  """
  ...

def perm(n: SupportsIndex, k: SupportsIndex | None=None, /) -> int:
  """
  Number of ways to choose k items from n items without repetition and with order.
  """
  ...

def pow(x: _SupportsFloatOrIndex, y: _SupportsFloatOrIndex, /) -> float:
  """
  Return x**y (x to the power of y).
  """
  ...

def prod(iterable: Iterable[bool | _LiteralInteger], /, *, start: int=1) -> int:
  """
  Calculate the product of all the elements in the input iterable.
  """
  ...

def prod(iterable: Iterable[_SupportsProdNoDefaultT], /) -> _SupportsProdNoDefaultT | Literal[1]:
  """
  Calculate the product of all the elements in the input iterable.
  """
  ...

def prod(iterable: Iterable[_MultiplicableT1], /, *, start: _MultiplicableT2) -> _MultiplicableT1 | _MultiplicableT2:
  """
  Calculate the product of all the elements in the input iterable.
  """
  ...

def radians(x: _SupportsFloatOrIndex, /) -> float:
  """
  Convert angle x from degrees to radians.
  """
  ...

def remainder(x: _SupportsFloatOrIndex, y: _SupportsFloatOrIndex, /) -> float:
  """
  Difference between x and the closest integer multiple of y.
  """
  ...

def sin(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the sine of x (measured in radians).
  """
  ...

def signbit(x: _SupportsFloatOrIndex, /) -> bool:
  """
  Signbit using `math`. The result is returned as `bool`.
  """
  ...

def sinh(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the hyperbolic sine of x.
  """
  ...

def sumprod(p: Iterable[float], q: Iterable[float], /) -> float:
  """
  Return the sum of products of values from two iterables p and q.
  """
  ...

def sqrt(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the square root of x.
  """
  ...

def tan(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the tangent of x (measured in radians).
  """
  ...

def tanh(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the hyperbolic tangent of x.
  """
  ...

def trunc(x: _SupportsTrunc[_T], /) -> _T:
  """
  Truncates the Real x to the nearest Integral toward 0.
  """
  ...

def ulp(x: _SupportsFloatOrIndex, /) -> float:
  """
  Return the value of the least significant bit of the float x.
  """
  ...

def fma(x: _SupportsFloatOrIndex, y: _SupportsFloatOrIndex, z: _SupportsFloatOrIndex, /) -> float:
  """
  Fused multiply-add operation.
  """
  ...
