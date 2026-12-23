"""
Generate cryptographically strong pseudo-random numbers suitable for managing secrets such as account authentication, tokens, and similar.
"""

DEFAULT_ENTROPY: int
"""
Default number of bytes of randomness used by the `token_*` functions.
"""

def randbelow(exclusive_upper_bound: int) -> int:
  """
  Return a random int in the range [0, n).
  """
  ...

def randbits(k: int) -> int:
  """
  Return a non-negative int with *k* random bits.
  """
  ...

def choice(seq: SupportsLenAndGetItem[_T]) -> _T:
  """
  Choose a random element from a non-empty sequence.
  """
  ...

def token_bytes(nbytes: int | None=None) -> bytes:
  """
  Return a random byte string containing *nbytes* bytes.
  """
  ...

def token_hex(nbytes: int | None=None) -> str:
  """
  Return a random text string, in hexadecimal.
  """
  ...

def token_urlsafe(nbytes: int | None=None) -> str:
  """
  Return a random URL-safe text string, in Base64 encoding.
  """
  ...

def compare_digest(a: ReadableBuffer, b: ReadableBuffer, /) -> bool:
  """
  Return `True` if strings or
  """
  ...

def compare_digest(a: AnyStr, b: AnyStr, /) -> bool:
  """
  Return `True` if strings or
  """
  ...

class SystemRandom(Random):
  """
  A class for generating random numbers using the highest-quality sources provided by the operating system.  See
  """

  def getrandbits(self, k: int) -> int:
    """
    Call `obj.getrandbits(k)` on a `SystemRandom` instance. The annotated result is `int`.
    """
    ...

  def getstate(self, *args: Any, **kwds: Any) -> NoReturn:
    """
    Call `obj.getstate()` on a `SystemRandom` instance. The annotated result is `NoReturn`.
    """
    ...

  def setstate(self, *args: Any, **kwds: Any) -> NoReturn:
    """
    Call `obj.setstate()` on a `SystemRandom` instance. The annotated result is `NoReturn`.
    """
    ...
