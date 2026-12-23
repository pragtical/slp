"""
HMAC (Keyed-Hashing for Message Authentication) module.
"""

trans_5C: bytes
"""
Access `hmac.trans_5C` as a `bytes` value after importing `hmac`.
"""

trans_36: bytes
"""
Access `hmac.trans_36` as a `bytes` value after importing `hmac`.
"""

digest_size: None
"""
Access `hmac.digest_size` as a `None` value after importing `hmac`.
"""

def new(key: bytes | bytearray, msg: ReadableBuffer | None, digestmod: _DigestMod) -> HMAC:
  """
  Create a new hashing object and return it.
  """
  ...

def new(key: bytes | bytearray, *, digestmod: _DigestMod) -> HMAC:
  """
  Create a new hashing object and return it.
  """
  ...

class HMAC:
  """
  RFC 2104 HMAC class. Also complies with RFC 4231.
  """

  digest_size: int
  """
  The size of the resulting HMAC digest in bytes.
  """

  block_size: int
  """
  The internal block size of the hash algorithm in bytes.
  """

  name: str
  """
  The canonical name of this HMAC, always lowercase, e.g. `hmac-md5`.
  """

  def update(self, msg: ReadableBuffer) -> None:
    """
    Feed data from msg into this hashing object.
    """
    ...

  def digest(self) -> bytes:
    """
    Return the hash value of this hashing object.
    """
    ...

  def hexdigest(self) -> str:
    """
    Like digest(), but returns a string of hexadecimal digits instead.
    """
    ...

  def copy(self) -> HMAC:
    """
    Return a separate copy of this hashing object.
    """
    ...

def digest(key: SizedBuffer, msg: ReadableBuffer, digest: _DigestMod) -> bytes:
  """
  Fast inline implementation of HMAC.
  """
  ...

def compare_digest(a: ReadableBuffer, b: ReadableBuffer, /) -> bool:
  """
  Return `a == b`.  This function uses an approach designed to prevent timing analysis by avoiding content-based short circuiting behaviour, making it appropriate for cryptography.  *a* and *b* must both be of the same type: either `str` (ASCII only, as e.g. returned by
  """
  ...

def compare_digest(a: AnyStr, b: AnyStr, /) -> bool:
  """
  Return `a == b`.  This function uses an approach designed to prevent timing analysis by avoiding content-based short circuiting behaviour, making it appropriate for cryptography.  *a* and *b* must both be of the same type: either `str` (ASCII only, as e.g. returned by
  """
  ...
