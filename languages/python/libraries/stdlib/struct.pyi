"""
Functions to convert between Python values and C structs. Python bytes objects are used to hold the data representing the C struct. The format string (explained below) describes the layout of data in the C struct.
"""

class error(Exception):
  """
  Common base class for all non-exit exceptions.
  """

def pack(fmt: str | bytes, /, *v: Any) -> bytes:
  """
  Return a bytes object containing the values *v1*, *v2*, ... packed according to the format string *format*.  The arguments must match the values required by the format exactly.
  """
  ...

def pack_into(fmt: str | bytes, buffer: WriteableBuffer, offset: int, /, *v: Any) -> None:
  """
  Pack the values *v1*, *v2*, ... according to the format string *format* and write the packed bytes into the writable buffer *buffer* starting at position *offset*.  Note that *offset* is a required argument. A negative *offset* counts from the end of *buffer*.
  """
  ...

def unpack(format: str | bytes, buffer: ReadableBuffer, /) -> tuple[Any, ...]:
  """
  Unpack from the buffer *buffer* (presumably packed by `pack(format, ...)`) according to the format string *format*.  The result is a tuple even if it contains exactly one item.  The buffer's size in bytes must match the size required by the format, as reflected by `calcsize`.
  """
  ...

def unpack_from(format: str | bytes, /, buffer: ReadableBuffer, offset: int=0) -> tuple[Any, ...]:
  """
  Unpack from *buffer* starting at position *offset*, according to the format string *format*.  The result is a tuple even if it contains exactly one item.  The buffer's size in bytes, starting at position *offset*, must be at least the size required by the format, as reflected by `calcsize`. A negative *offset* counts from the end of *buffer*.
  """
  ...

def iter_unpack(format: str | bytes, buffer: ReadableBuffer, /) -> Iterator[tuple[Any, ...]]:
  """
  Iteratively unpack from the buffer *buffer* according to the format string *format*.  This function returns an iterator which will read equally sized chunks from the buffer until all its contents have been consumed.  The buffer's size in bytes must be a multiple of the size required by the format, as reflected by `calcsize`.
  """
  ...

def calcsize(format: str | bytes, /) -> int:
  """
  Return the size of the struct (and hence of the bytes object produced by `pack(format, ...)`) corresponding to the format string *format*.
  """
  ...

class Struct:
  """
  Return a new Struct object which writes and reads binary data according to the format string *format*.  Creating a `Struct` object once and calling its methods is more efficient than calling module-level functions with the same format since the format string is only compiled once.
  """

  format: str
  """
  The format string used to construct this Struct object.
  """

  size: int
  """
  The calculated size of the struct (and hence of the bytes object produced by the `pack` method) corresponding to `format`.
  """

  def pack(self, *v: Any) -> bytes:
    """
    Identical to the `pack` function, using the compiled format. (`len(result)` will equal `size`.)
    """
    ...

  def pack_into(self, buffer: WriteableBuffer, offset: int, *v: Any) -> None:
    """
    Identical to the `pack_into` function, using the compiled format.
    """
    ...

  def unpack(self, buffer: ReadableBuffer, /) -> tuple[Any, ...]:
    """
    Identical to the `unpack` function, using the compiled format. The buffer's size in bytes must equal `size`.
    """
    ...

  def unpack_from(self, buffer: ReadableBuffer, offset: int=0) -> tuple[Any, ...]:
    """
    Identical to the `unpack_from` function, using the compiled format. The buffer's size in bytes, starting at position *offset*, must be at least
    """
    ...

  def iter_unpack(self, buffer: ReadableBuffer, /) -> Iterator[tuple[Any, ...]]:
    """
    Identical to the `iter_unpack` function, using the compiled format. The buffer's size in bytes must be a multiple of `size`.
    """
    ...
