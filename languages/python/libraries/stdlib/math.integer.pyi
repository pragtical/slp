"""
Import `math.integer` for integer support. Its public interface includes `comb`, `factorial`, `gcd` and `isqrt`.
"""

def comb(n: SupportsIndex, k: SupportsIndex, /) -> int:
  """
  Comb using `integer`. The result is returned as `int`.
  """
  ...

def factorial(n: SupportsIndex, /) -> int:
  """
  Factorial using `integer`. The result is returned as `int`.
  """
  ...

def gcd(*integers: SupportsIndex) -> int:
  """
  Gcd using `integer`. The result is returned as `int`.
  """
  ...

def isqrt(n: SupportsIndex, /) -> int:
  """
  Isqrt using `integer`. The result is returned as `int`.
  """
  ...

def lcm(*integers: SupportsIndex) -> int:
  """
  Lcm using `integer`. The result is returned as `int`.
  """
  ...

def perm(n: SupportsIndex, k: SupportsIndex | None=None, /) -> int:
  """
  Perm using `integer`. The result is returned as `int`.
  """
  ...
