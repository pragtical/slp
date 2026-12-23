"""
Removed in Python 3.13. Simple class to read IFF chunks.
"""

class Chunk:
  """
  Class which represents a chunk. The *file* argument is expected to be a file-like object. An instance of this class is specifically allowed. The only method that is needed is `io.IOBase.read`. If the methods `io.IOBase.seek` and `io.IOBase.tell` are present and don't raise an exception, they are also used. If these methods are present and raise an exception, they are expected to not have altered the object.
  """

  closed: bool
  """
  Read `value.closed` on a `Chunk` instance. The annotated type is `bool`.
  """

  align: bool
  """
  Read `value.align` on a `Chunk` instance. The annotated type is `bool`.
  """

  file: IO[bytes]
  """
  Read `value.file` on a `Chunk` instance. The annotated type is `IO[bytes]`.
  """

  chunkname: bytes
  """
  Read `value.chunkname` on a `Chunk` instance. The annotated type is `bytes`.
  """

  chunksize: int
  """
  Read `value.chunksize` on a `Chunk` instance. The annotated type is `int`.
  """

  size_read: int
  """
  Read `value.size_read` on a `Chunk` instance. The annotated type is `int`.
  """

  offset: int
  """
  Read `value.offset` on a `Chunk` instance. The annotated type is `int`.
  """

  seekable: bool
  """
  Read `value.seekable` on a `Chunk` instance. The annotated type is `bool`.
  """

  def getname(self) -> bytes:
    """
    Return the name (ID) of the current chunk.
    """
    ...

  def getsize(self) -> int:
    """
    Return the size of the current chunk.
    """
    ...

  def close(self) -> None:
    """
    Close and skip to the end of the chunk. This does not close the underlying file.
    """
    ...

  def isatty(self) -> bool:
    """
    Return whether the underlying stream is connected to a terminal.
    """
    ...

  def seek(self, pos: int, whence: int=0) -> None:
    """
    Seek to specified position into the chunk. Default position is 0 (start of chunk). If the file is not seekable, this will result in an error.
    """
    ...

  def tell(self) -> int:
    """
    Return the current position into the chunk.
    """
    ...

  def read(self, size: int=-1) -> bytes:
    """
    Read at most size bytes from the chunk. If size is omitted or negative, read until the end of the chunk.
    """
    ...

  def skip(self) -> None:
    """
    Skip the rest of the chunk. If you are not interested in the contents of the chunk, this method should be called so that the file points to the start of the next chunk.
    """
    ...
