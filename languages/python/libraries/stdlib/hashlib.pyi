"""
hashlib module - A common interface to many hash functions.
"""

def new(name: str, data: ReadableBuffer=b'', *, usedforsecurity: bool=True) -> HASH:
  """
  new(name, data=b'') - Return a new hashing object using the named algorithm; optionally initialized with data (which must be a bytes-like object).
  """
  ...

algorithms_guaranteed: AbstractSet[str]
"""
A set containing the names of the hash algorithms guaranteed to be supported by this module on all platforms.  Note that 'md5' is in this list despite some upstream vendors offering an odd "FIPS compliant" Python build that excludes it.
"""

algorithms_available: AbstractSet[str]
"""
A set containing the names of the hash algorithms that are available in the running Python interpreter.  These names will be recognized when passed to
"""

def file_digest(fileobj: _BytesIOLike | _FileDigestFileObj, digest: str | Callable[[], _HashObject], /, *, _bufsize: int=262144) -> HASH:
  """
  Hash the contents of a file-like object. Returns a digest object.
  """
  ...

class blake2b:
  """
  Use `hashlib.blake2b` in annotations or in `isinstance(value, hashlib.blake2b)` for runtime classes.
  """

  MAX_DIGEST_SIZE: ClassVar[int]
  """
  Declared as `MAX_DIGEST_SIZE = 64`. Use the symbolic name because values can differ between platforms or releases.
  """

  MAX_KEY_SIZE: ClassVar[int]
  """
  Declared as `MAX_KEY_SIZE = 64`. Use the symbolic name because values can differ between platforms or releases.
  """

  PERSON_SIZE: ClassVar[int]
  """
  Declared as `PERSON_SIZE = 16`. Use the symbolic name because values can differ between platforms or releases.
  """

  SALT_SIZE: ClassVar[int]
  """
  Declared as `SALT_SIZE = 16`. Use the symbolic name because values can differ between platforms or releases.
  """

  block_size: int
  """
  Read `value.block_size` on a `blake2b` instance. The annotated type is `int`.
  """

  digest_size: int
  """
  Read `value.digest_size` on a `blake2b` instance. The annotated type is `int`.
  """

  name: str
  """
  Read `value.name` on a `blake2b` instance. The annotated type is `str`.
  """

  def copy(self) -> blake2b:
    """
    Call `obj.copy()` on a `blake2b` instance. The annotated result is `blake2b`.
    """
    ...

  def digest(self) -> bytes:
    """
    Call `obj.digest()` on a `blake2b` instance. The annotated result is `bytes`.
    """
    ...

  def hexdigest(self) -> str:
    """
    Call `obj.hexdigest()` on a `blake2b` instance. The annotated result is `str`.
    """
    ...

  def update(self, data: ReadableBuffer, /) -> None:
    """
    Call `obj.update(data)` on a `blake2b` instance. The operation returns no value.
    """
    ...

class blake2s:
  """
  Use `hashlib.blake2s` in annotations or in `isinstance(value, hashlib.blake2s)` for runtime classes.
  """

  MAX_DIGEST_SIZE: ClassVar[int]
  """
  Declared as `MAX_DIGEST_SIZE = 32`. Use the symbolic name because values can differ between platforms or releases.
  """

  MAX_KEY_SIZE: ClassVar[int]
  """
  Declared as `MAX_KEY_SIZE = 32`. Use the symbolic name because values can differ between platforms or releases.
  """

  PERSON_SIZE: ClassVar[int]
  """
  Declared as `PERSON_SIZE = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  SALT_SIZE: ClassVar[int]
  """
  Declared as `SALT_SIZE = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  block_size: int
  """
  Read `value.block_size` on a `blake2s` instance. The annotated type is `int`.
  """

  digest_size: int
  """
  Read `value.digest_size` on a `blake2s` instance. The annotated type is `int`.
  """

  name: str
  """
  Read `value.name` on a `blake2s` instance. The annotated type is `str`.
  """

  def copy(self) -> blake2s:
    """
    Call `obj.copy()` on a `blake2s` instance. The annotated result is `blake2s`.
    """
    ...

  def digest(self) -> bytes:
    """
    Call `obj.digest()` on a `blake2s` instance. The annotated result is `bytes`.
    """
    ...

  def hexdigest(self) -> str:
    """
    Call `obj.hexdigest()` on a `blake2s` instance. The annotated result is `str`.
    """
    ...

  def update(self, data: ReadableBuffer, /) -> None:
    """
    Call `obj.update(data)` on a `blake2s` instance. The operation returns no value.
    """
    ...

def pbkdf2_hmac(hash_name: str, password: ReadableBuffer, salt: ReadableBuffer, iterations: int, dklen: int | None=None) -> bytes:
  """
  The function provides PKCS#5 password-based key derivation function 2. It uses HMAC as pseudorandom function.
  """
  ...

def scrypt(password: ReadableBuffer, *, salt: ReadableBuffer, n: int, r: int, p: int, maxmem: int=0, dklen: int=64) -> bytes:
  """
  The function provides scrypt password-based key derivation function as defined in `7914`.
  """
  ...
