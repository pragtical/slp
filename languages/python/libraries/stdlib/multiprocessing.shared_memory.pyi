"""
Provides shared memory for direct access across processes.
"""

class SharedMemory:
  """
  Creates a new shared memory block or attaches to an existing shared memory block.
  """

  buf: memoryview | None
  """
  A memoryview of contents of the shared memory block.
  """

  name: str
  """
  Read-only access to the unique name of the shared memory block.
  """

  size: int
  """
  Read-only access to size in bytes of the shared memory block.
  """

  def close(self) -> None:
    """
    Closes access to the shared memory from this instance but does not destroy the shared memory block.
    """
    ...

  def unlink(self) -> None:
    """
    Requests that the underlying shared memory block be destroyed.
    """
    ...

class ShareableList:
  """
  Pattern for a mutable list-like object shareable via a shared memory block. It differs from the built-in list type in that these lists can not change their overall length (i.e. no append, insert, etc.)
  """

  shm: SharedMemory
  """
  The `SharedMemory` instance where the values are stored.
  """

  format: str
  """
  Read-only attribute containing the `struct` packing format used by all currently stored values.
  """

  def count(self, value: _SLT) -> int:
    """
    Return the number of occurrences of *value*.
    """
    ...

  def index(self, value: _SLT) -> int:
    """
    Return first index position of *value*. Raise `ValueError` if *value* is not present.
    """
    ...
