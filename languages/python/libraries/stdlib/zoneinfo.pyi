"""
IANA time zone support.
"""

class ZoneInfo(tzinfo):
  """
  Extends `tzinfo` for zone info. Use `key`, `no_cache`, `from_file` and `clear_cache` to work with an instance.
  """

  key: str
  """
  This is a read-only `attribute` that returns the value of `key` passed to the constructor, which should be a lookup key in the IANA time zone database (e.g. `America/New_York`, `Europe/Paris` or `Asia/Tokyo`).
  """

  def no_cache(self, key: str) -> ZoneInfo:
    """
    An alternate constructor that bypasses the constructor's cache. It is identical to the primary constructor, but returns a new object on each call. This is most likely to be useful for testing or demonstration purposes, but it can also be used to create a system with a different cache invalidation strategy.
    """
    ...

  def from_file(self, file_obj: _IOBytes, /, key: str | None=None) -> ZoneInfo:
    """
    Constructs a `ZoneInfo` object from a file-like object returning bytes (e.g. a file opened in binary mode or an `io.BytesIO` object). Unlike the primary constructor, this always constructs a new object.
    """
    ...

  def from_file(self, fobj: _IOBytes, /, key: str | None=None) -> ZoneInfo:
    """
    Constructs a `ZoneInfo` object from a file-like object returning bytes (e.g. a file opened in binary mode or an `io.BytesIO` object). Unlike the primary constructor, this always constructs a new object.
    """
    ...

  def clear_cache(self, *, only_keys: Iterable[str] | None=None) -> None:
    """
    A method for invalidating the cache on the `ZoneInfo` class. If no arguments are passed, all caches are invalidated and the next call to the primary constructor for each key will return a new instance.
    """
    ...

  def tzname(self, dt: datetime | None, /) -> str | None:
    """
    Tzname using `ZoneInfo`. The result is returned as `str | None`.
    """
    ...

  def utcoffset(self, dt: datetime | None, /) -> timedelta | None:
    """
    Utcoffset using `ZoneInfo`. The result is returned as `timedelta | None`.
    """
    ...

  def dst(self, dt: datetime | None, /) -> timedelta | None:
    """
    Destination using `ZoneInfo`. The result is returned as `timedelta | None`.
    """
    ...

class ZoneInfoNotFoundError(KeyError):
  """
  Raised when construction of a `ZoneInfo` object fails because the specified key could not be found on the system. This is a subclass of
  """

TZPATH: tuple[str, ...]
"""
A read-only sequence representing the time zone search path -- when constructing a `ZoneInfo` from a key, the key is joined to each entry in the `TZPATH`, and the first file found is used.
"""

class InvalidTZPathWarning(RuntimeWarning):
  """
  Raised when `PYTHONTZPATH` contains an invalid component that will be filtered out, such as a relative path.
  """

def available_timezones() -> set[str]:
  """
  Get a set containing all the valid keys for IANA time zones available anywhere on the time zone path. This is recalculated on every call to the function.
  """
  ...

def reset_tzpath(to: Sequence[StrPath] | None=None) -> None:
  """
  Sets or resets the time zone search path (`TZPATH`) for the module. When called with no arguments, `TZPATH` is set to the default value.
  """
  ...
