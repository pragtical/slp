"""
Manage shelves of pickled objects.
"""

class ShelveError(Exception):
  """
  Reports shelve error conditions in `shelve`. Catch it as `Exception` to handle related failures together.
  """

class Shelf:
  """
  Base class for shelf implementations.
  """

  def get(self, key: str, default: None=None) -> _VT | None:
    """
    Retrieve the current value from `Shelf`.
    """
    ...

  def get(self, key: str, default: _VT) -> _VT:
    """
    Retrieve the current value from `Shelf`.
    """
    ...

  def get(self, key: str, default: _T) -> _VT | _T:
    """
    Retrieve the current value from `Shelf`.
    """
    ...

  def close(self) -> None:
    """
    Synchronize and close the persistent *dict* object.  Operations on a closed shelf will fail with a `ValueError`.
    """
    ...

  def sync(self) -> None:
    """
    Write back all entries in the cache if the shelf was opened with *writeback* set to `True`.  Also empty the cache and synchronize the persistent dictionary on disk, if feasible.  This is called automatically when the shelf is closed with `close`.
    """
    ...

  def reorganize(self) -> None:
    """
    Reorganize using `Shelf`. Use `shelve.Shelf.reorganize` from `shelve`.
    """
    ...

class BsdDbShelf:
  """
  Shelf implementation using the "BSD" db interface.
  """

  def set_location(self, key: str) -> tuple[str, _VT]:
    """
    Set location for `BsdDbShelf`.
    """
    ...

  def next(self) -> tuple[str, _VT]:
    """
    Next using `BsdDbShelf`. The result is returned as `tuple[str, _VT]`.
    """
    ...

  def previous(self) -> tuple[str, _VT]:
    """
    Previous using `BsdDbShelf`. The result is returned as `tuple[str, _VT]`.
    """
    ...

  def first(self) -> tuple[str, _VT]:
    """
    First using `BsdDbShelf`. The result is returned as `tuple[str, _VT]`.
    """
    ...

  def last(self) -> tuple[str, _VT]:
    """
    Last using `BsdDbShelf`. The result is returned as `tuple[str, _VT]`.
    """
    ...

class DbfilenameShelf:
  """
  Shelf implementation using the "dbm" generic dbm interface.
  """

def open(filename: StrOrBytesPath, flag: _TFlags='c', protocol: int | None=None, writeback: bool=False, *, serializer: Callable[[Any], bytes] | None=None, deserializer: Callable[[bytes], Any] | None=None) -> Shelf[Any]:
  """
  Open a persistent dictionary for reading and writing.
  """
  ...

def open(filename: StrOrBytesPath, flag: _TFlags='c', protocol: int | None=None, writeback: bool=False) -> Shelf[Any]:
  """
  Open a persistent dictionary for reading and writing.
  """
  ...

def open(filename: str, flag: _TFlags='c', protocol: int | None=None, writeback: bool=False) -> Shelf[Any]:
  """
  Open a persistent dictionary for reading and writing.
  """
  ...
