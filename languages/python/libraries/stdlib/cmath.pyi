"""
This module provides access to mathematical functions for complex numbers.
"""

e: float
"""
The mathematical constant *e*, as a float.
"""

pi: float
"""
The mathematical constant *π*, as a float.
"""

inf: float
"""
Floating-point positive infinity. Equivalent to `float('inf')`.
"""

infj: complex
"""
Complex number with zero real part and positive infinity imaginary part. Equivalent to `complex(0.0, float('inf'))`.
"""

nan: float
"""
A floating-point "not a number" (NaN) value.  Equivalent to `float('nan')`. See also `math.nan`.
"""

nanj: complex
"""
Complex number with zero real part and NaN imaginary part. Equivalent to `complex(0.0, float('nan'))`.
"""

tau: float
"""
The mathematical constant *τ*, as a float.
"""

def acos(z: _C, /) -> complex:
  """
  Return the arc cosine of z.
  """
  ...

def acosh(z: _C, /) -> complex:
  """
  Return the inverse hyperbolic cosine of z.
  """
  ...

def asin(z: _C, /) -> complex:
  """
  Return the arc sine of z.
  """
  ...

def asinh(z: _C, /) -> complex:
  """
  Return the inverse hyperbolic sine of z.
  """
  ...

def atan(z: _C, /) -> complex:
  """
  Return the arc tangent of z.
  """
  ...

def atanh(z: _C, /) -> complex:
  """
  Return the inverse hyperbolic tangent of z.
  """
  ...

def cos(z: _C, /) -> complex:
  """
  Return the cosine of z.
  """
  ...

def cosh(z: _C, /) -> complex:
  """
  Return the hyperbolic cosine of z.
  """
  ...

def exp(z: _C, /) -> complex:
  """
  Return the exponential value e**z.
  """
  ...

def isclose(a: _C, b: _C, *, rel_tol: SupportsFloat=1e-09, abs_tol: SupportsFloat=0.0) -> bool:
  """
  Determine whether two complex numbers are close in value.
  """
  ...

def isinf(z: _C, /) -> bool:
  """
  Checks if the real or imaginary part of z is infinite.
  """
  ...

def isnan(z: _C, /) -> bool:
  """
  Checks if the real or imaginary part of z not a number (NaN).
  """
  ...

def log(z: _C, base: _C=..., /) -> complex:
  """
  If the base is not specified, returns the natural logarithm (base e) of z.
  """
  ...

def log10(z: _C, /) -> complex:
  """
  Return the base-10 logarithm of z.
  """
  ...

def phase(z: _C, /) -> float:
  """
  Return argument, also known as the phase angle, of a complex.
  """
  ...

def polar(z: _C, /) -> tuple[float, float]:
  """
  Convert a complex from rectangular coordinates to polar coordinates.
  """
  ...

def rect(r: _F, phi: _F, /) -> complex:
  """
  Convert from polar coordinates to rectangular coordinates.
  """
  ...

def sin(z: _C, /) -> complex:
  """
  Return the sine of z.
  """
  ...

def sinh(z: _C, /) -> complex:
  """
  Return the hyperbolic sine of z.
  """
  ...

def sqrt(z: _C, /) -> complex:
  """
  Return the square root of z.
  """
  ...

def tan(z: _C, /) -> complex:
  """
  Return the tangent of z.
  """
  ...

def tanh(z: _C, /) -> complex:
  """
  Return the hyperbolic tangent of z.
  """
  ...

def isfinite(z: _C, /) -> bool:
  """
  Return True if both the real and imaginary parts of z are finite, else False.
  """
  ...
