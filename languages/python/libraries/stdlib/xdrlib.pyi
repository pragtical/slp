"""
Removed in Python 3.13. Implements (a subset of) Sun XDR -- eXternal Data Representation.
"""

class Error(Exception):
  """
  The base exception class. `Error` has a single public attribute `msg` containing the description of the error.
  """

  msg: str
  """
  Read `value.msg` on a `Error` instance. The annotated type is `str`.
  """

class ConversionError(Error):
  """
  Class derived from `Error`. Contains no additional instance variables.
  """

class Packer:
  """
  Pack various data representations into a buffer.
  """

  def reset(self) -> None:
    """
    Resets the pack buffer to the empty string.
    """
    ...

  def get_buffer(self) -> bytes:
    """
    Returns `self.__buf.getvalue()`.
    """
    ...

  def get_buf(self) -> bytes:
    """
    Read buffer from `Packer`.
    """
    ...

  def pack_uint(self, x: int) -> None:
    """
    Delegates to `self.__buf.write(struct.pack('>L', x))`.
    """
    ...

  def pack_int(self, x: int) -> None:
    """
    Delegates to `self.__buf.write(struct.pack('>l', x))`.
    """
    ...

  def pack_enum(self, x: int) -> None:
    """
    Encode a enum value in XDR format and advance the stream position.
    """
    ...

  def pack_bool(self, x: bool) -> None:
    """
    Encode a bool value in XDR format and advance the stream position.
    """
    ...

  def pack_uhyper(self, x: int) -> None:
    """
    Encode a uhyper value in XDR format and advance the stream position.
    """
    ...

  def pack_hyper(self, x: int) -> None:
    """
    Encode a hyper value in XDR format and advance the stream position.
    """
    ...

  def pack_float(self, x: float) -> None:
    """
    Delegates to `self.__buf.write(struct.pack('>f', x))`.
    """
    ...

  def pack_double(self, x: float) -> None:
    """
    Delegates to `self.__buf.write(struct.pack('>d', x))`.
    """
    ...

  def pack_fstring(self, n: int, s: bytes) -> None:
    """
    Packs a fixed length string, *s*. *n* is the length of the string but it is *not* packed into the data buffer. The string is padded with null bytes if necessary to guaranteed 4 byte alignment.
    """
    ...

  def pack_fopaque(self, n: int, s: bytes) -> None:
    """
    Packs a fixed length opaque data stream, similarly to `pack_fstring`.
    """
    ...

  def pack_string(self, s: bytes) -> None:
    """
    Packs a variable length string, *s*. The length of the string is first packed as an unsigned integer, then the string data is packed with `pack_fstring`.
    """
    ...

  def pack_opaque(self, s: bytes) -> None:
    """
    Packs a variable length opaque data string, similarly to `pack_string`.
    """
    ...

  def pack_bytes(self, s: bytes) -> None:
    """
    Packs a variable length byte stream, similarly to `pack_string`.
    """
    ...

  def pack_list(self, list: Sequence[_T], pack_item: Callable[[_T], object]) -> None:
    """
    Packs a *list* of homogeneous items. This method is useful for lists with an indeterminate size; i.e. the size is not available until the entire list has been walked. For each item in the list, an unsigned integer `1` is packed first, followed by the data value from the list. *pack_item* is the function that is called to pack the individual item. At the end of the list, an unsigned integer `0` is packed.
    """
    ...

  def pack_farray(self, n: int, list: Sequence[_T], pack_item: Callable[[_T], object]) -> None:
    """
    Packs a fixed length list (*array*) of homogeneous items. *n* is the length of the list; it is *not* packed into the buffer, but a `ValueError` exception is raised if `len(array)` is not equal to *n*. As above, *pack_item* is the function used to pack each element.
    """
    ...

  def pack_array(self, list: Sequence[_T], pack_item: Callable[[_T], object]) -> None:
    """
    Packs a variable length *list* of homogeneous items. First, the length of the list is packed as an unsigned integer, then each element is packed as in `pack_farray` above.
    """
    ...

class Unpacker:
  """
  Unpacks various data representations from the given buffer.
  """

  def reset(self, data: bytes) -> None:
    """
    Resets the string buffer with the given *data*.
    """
    ...

  def get_position(self) -> int:
    """
    Returns `self.__pos`.
    """
    ...

  def set_position(self, position: int) -> None:
    """
    Set position for `Unpacker`. For a `Unpacker` instance, call `obj.set_position(position)`.
    """
    ...

  def get_buffer(self) -> bytes:
    """
    Returns `self.__buf`.
    """
    ...

  def done(self) -> None:
    """
    Indicates unpack completion. Raises an `Error` exception if all of the data has not been unpacked.
    """
    ...

  def unpack_uint(self) -> int:
    """
    Decode the next uint value in XDR format and advance the stream position.
    """
    ...

  def unpack_int(self) -> int:
    """
    Decode the next int value in XDR format and advance the stream position.
    """
    ...

  def unpack_enum(self) -> int:
    """
    Decode the next enum value in XDR format and advance the stream position.
    """
    ...

  def unpack_bool(self) -> bool:
    """
    Returns `bool(self.unpack_int())`.
    """
    ...

  def unpack_uhyper(self) -> int:
    """
    Decode the next uhyper value in XDR format and advance the stream position.
    """
    ...

  def unpack_hyper(self) -> int:
    """
    Decode the next hyper value in XDR format and advance the stream position.
    """
    ...

  def unpack_float(self) -> float:
    """
    Unpacks a single-precision floating point number.
    """
    ...

  def unpack_double(self) -> float:
    """
    Unpacks a double-precision floating point number, similarly to `unpack_float`.
    """
    ...

  def unpack_fstring(self, n: int) -> bytes:
    """
    Unpacks and returns a fixed length string. *n* is the number of characters expected. Padding with null bytes to guaranteed 4 byte alignment is assumed.
    """
    ...

  def unpack_fopaque(self, n: int) -> bytes:
    """
    Unpacks and returns a fixed length opaque data stream, similarly to `unpack_fstring`.
    """
    ...

  def unpack_string(self) -> bytes:
    """
    Unpacks and returns a variable length string. The length of the string is first unpacked as an unsigned integer, then the string data is unpacked with `unpack_fstring`.
    """
    ...

  def unpack_opaque(self) -> bytes:
    """
    Unpacks and returns a variable length opaque data string, similarly to `unpack_string`.
    """
    ...

  def unpack_bytes(self) -> bytes:
    """
    Unpacks and returns a variable length byte stream, similarly to `unpack_string`.
    """
    ...

  def unpack_list(self, unpack_item: Callable[[], _T]) -> list[_T]:
    """
    Unpacks and returns a list of homogeneous items. The list is unpacked one element at a time by first unpacking an unsigned integer flag. If the flag is `1`, then the item is unpacked and appended to the list. A flag of `0` indicates the end of the list. *unpack_item* is the function that is called to unpack the items.
    """
    ...

  def unpack_farray(self, n: int, unpack_item: Callable[[], _T]) -> list[_T]:
    """
    Unpacks and returns (as a list) a fixed length array of homogeneous items. *n* is number of list elements to expect in the buffer. As above, *unpack_item* is the function used to unpack each element.
    """
    ...

  def unpack_array(self, unpack_item: Callable[[], _T]) -> list[_T]:
    """
    Unpacks and returns a variable length *list* of homogeneous items. First, the length of the list is unpacked as an unsigned integer, then each element is unpacked as in `unpack_farray` above.
    """
    ...
