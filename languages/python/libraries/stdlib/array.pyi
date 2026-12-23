"""
This module defines an object type which can efficiently represent an array of basic values: characters, integers, floating-point numbers. Arrays are sequence types and behave very much like lists, except that the type of objects stored in them is constrained.
"""

typecodes: tuple[str, ...]
"""
A string with all available type codes.
"""

typecodes: str
"""
A string with all available type codes.
"""

class array:
  """
  Return a new array whose items are restricted by typecode, and initialized from the optional initializer value, which must be a list, string or iterable over elements of the appropriate type.
  """

  typecode: _TypeCode
  """
  The typecode character used to create the array.
  """

  itemsize: int
  """
  The length in bytes of one array item in the internal representation.
  """

  def append(self, v: _T, /) -> None:
    """
    Append new value v to the end of the array.
    """
    ...

  def buffer_info(self) -> tuple[int, int]:
    """
    Return a tuple (address, length) giving the current memory address and the length in items of the buffer used to hold array's contents.
    """
    ...

  def byteswap(self) -> None:
    """
    Byteswap all items of the array.
    """
    ...

  def count(self, v: _T, /) -> int:
    """
    Return number of occurrences of v in the array.
    """
    ...

  def extend(self, bb: Iterable[_T], /) -> None:
    """
    Append items to the end of the array.
    """
    ...

  def frombytes(self, buffer: ReadableBuffer, /) -> None:
    """
    Appends items from the string, interpreting it as an array of machine values, as if it had been read from a file using the fromfile() method.
    """
    ...

  def fromfile(self, f: SupportsRead[bytes], n: int, /) -> None:
    """
    Read n objects from the file object f and append them to the end of the array.
    """
    ...

  def fromlist(self, list: list[_T], /) -> None:
    """
    Append items to array from list.
    """
    ...

  def fromunicode(self, ustr: str, /) -> None:
    """
    Extends this array with data from the unicode string ustr.
    """
    ...

  def index(self, v: _T, start: int=0, stop: int=sys.maxsize, /) -> int:
    """
    Return index of first occurrence of v in the array.
    """
    ...

  def insert(self, i: int, v: _T, /) -> None:
    """
    Insert a new item v into the array before position i.
    """
    ...

  def pop(self, i: int=-1, /) -> _T:
    """
    Return the i-th element and delete it from the array.
    """
    ...

  def remove(self, v: _T, /) -> None:
    """
    Remove the first occurrence of v in the array.
    """
    ...

  def tobytes(self) -> bytes:
    """
    Convert the array to an array of machine values and return the bytes representation.
    """
    ...

  def tofile(self, f: SupportsWrite[bytes], /) -> None:
    """
    Write all items (as machine values) to the file object f.
    """
    ...

  def tolist(self) -> list[_T]:
    """
    Convert array to an ordinary list with the same items.
    """
    ...

  def tounicode(self) -> str:
    """
    Extends this array with data from the unicode string ustr.
    """
    ...

ArrayType: array
"""
Declared as `ArrayType = array`.
"""
