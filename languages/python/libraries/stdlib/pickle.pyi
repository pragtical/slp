"""
Create portable serialized representations of Python objects.
"""

HIGHEST_PROTOCOL: int
"""
Declared as `HIGHEST_PROTOCOL = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_PROTOCOL: int
"""
Declared as `DEFAULT_PROTOCOL = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_PROTOCOL: int
"""
Declared as `DEFAULT_PROTOCOL = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

bytes_types: tuple[type[Any], ...]
"""
Access `pickle.bytes_types` as a `tuple[type[Any], ...]` value after importing `pickle`.
"""

class PickleBuffer:
  """
  Wrapper for potentially out-of-band buffers
  """

  def raw(self) -> memoryview:
    """
    Return a memoryview of the raw memory underlying this buffer. Will raise BufferError is the buffer isn't contiguous.
    """
    ...

  def release(self) -> None:
    """
    Release the underlying buffer exposed by the PickleBuffer object.
    """
    ...

MARK: Any
"""
Declared as `MARK = b'('`. Use the symbolic name because values can differ between platforms or releases.
"""

STOP: Any
"""
Declared as `STOP = b'.'`. Use the symbolic name because values can differ between platforms or releases.
"""

POP: Any
"""
Declared as `POP = b'0'`. Use the symbolic name because values can differ between platforms or releases.
"""

POP_MARK: Any
"""
Declared as `POP_MARK = b'1'`. Use the symbolic name because values can differ between platforms or releases.
"""

DUP: Any
"""
Declared as `DUP = b'2'`. Use the symbolic name because values can differ between platforms or releases.
"""

FLOAT: Any
"""
Declared as `FLOAT = b'F'`. Use the symbolic name because values can differ between platforms or releases.
"""

INT: Any
"""
Declared as `INT = b'I'`. Use the symbolic name because values can differ between platforms or releases.
"""

BININT: Any
"""
Declared as `BININT = b'J'`. Use the symbolic name because values can differ between platforms or releases.
"""

BININT1: Any
"""
Declared as `BININT1 = b'K'`. Use the symbolic name because values can differ between platforms or releases.
"""

LONG: Any
"""
Declared as `LONG = b'L'`. Use the symbolic name because values can differ between platforms or releases.
"""

BININT2: Any
"""
Declared as `BININT2 = b'M'`. Use the symbolic name because values can differ between platforms or releases.
"""

NONE: Any
"""
Declared as `NONE = b'N'`. Use the symbolic name because values can differ between platforms or releases.
"""

PERSID: Any
"""
Declared as `PERSID = b'P'`. Use the symbolic name because values can differ between platforms or releases.
"""

BINPERSID: Any
"""
Declared as `BINPERSID = b'Q'`. Use the symbolic name because values can differ between platforms or releases.
"""

REDUCE: Any
"""
Declared as `REDUCE = b'R'`. Use the symbolic name because values can differ between platforms or releases.
"""

STRING: Any
"""
Declared as `STRING = b'S'`. Use the symbolic name because values can differ between platforms or releases.
"""

BINSTRING: Any
"""
Declared as `BINSTRING = b'T'`. Use the symbolic name because values can differ between platforms or releases.
"""

SHORT_BINSTRING: Any
"""
Declared as `SHORT_BINSTRING = b'U'`. Use the symbolic name because values can differ between platforms or releases.
"""

UNICODE: Any
"""
Declared as `UNICODE = b'V'`. Use the symbolic name because values can differ between platforms or releases.
"""

BINUNICODE: Any
"""
Declared as `BINUNICODE = b'X'`. Use the symbolic name because values can differ between platforms or releases.
"""

APPEND: Any
"""
Declared as `APPEND = b'a'`. Use the symbolic name because values can differ between platforms or releases.
"""

BUILD: Any
"""
Declared as `BUILD = b'b'`. Use the symbolic name because values can differ between platforms or releases.
"""

GLOBAL: Any
"""
Declared as `GLOBAL = b'c'`. Use the symbolic name because values can differ between platforms or releases.
"""

DICT: Any
"""
Declared as `DICT = b'd'`. Use the symbolic name because values can differ between platforms or releases.
"""

EMPTY_DICT: Any
"""
Declared as `EMPTY_DICT = b'}'`. Use the symbolic name because values can differ between platforms or releases.
"""

APPENDS: Any
"""
Declared as `APPENDS = b'e'`. Use the symbolic name because values can differ between platforms or releases.
"""

GET: Any
"""
Declared as `GET = b'g'`. Use the symbolic name because values can differ between platforms or releases.
"""

BINGET: Any
"""
Declared as `BINGET = b'h'`. Use the symbolic name because values can differ between platforms or releases.
"""

INST: Any
"""
Declared as `INST = b'i'`. Use the symbolic name because values can differ between platforms or releases.
"""

LONG_BINGET: Any
"""
Declared as `LONG_BINGET = b'j'`. Use the symbolic name because values can differ between platforms or releases.
"""

LIST: Any
"""
Declared as `LIST = b'l'`. Use the symbolic name because values can differ between platforms or releases.
"""

EMPTY_LIST: Any
"""
Declared as `EMPTY_LIST = b']'`. Use the symbolic name because values can differ between platforms or releases.
"""

OBJ: Any
"""
Declared as `OBJ = b'o'`. Use the symbolic name because values can differ between platforms or releases.
"""

PUT: Any
"""
Declared as `PUT = b'p'`. Use the symbolic name because values can differ between platforms or releases.
"""

BINPUT: Any
"""
Declared as `BINPUT = b'q'`. Use the symbolic name because values can differ between platforms or releases.
"""

LONG_BINPUT: Any
"""
Declared as `LONG_BINPUT = b'r'`. Use the symbolic name because values can differ between platforms or releases.
"""

SETITEM: Any
"""
Declared as `SETITEM = b's'`. Use the symbolic name because values can differ between platforms or releases.
"""

TUPLE: Any
"""
Declared as `TUPLE = b't'`. Use the symbolic name because values can differ between platforms or releases.
"""

EMPTY_TUPLE: Any
"""
Declared as `EMPTY_TUPLE = b')'`. Use the symbolic name because values can differ between platforms or releases.
"""

SETITEMS: Any
"""
Declared as `SETITEMS = b'u'`. Use the symbolic name because values can differ between platforms or releases.
"""

BINFLOAT: Any
"""
Declared as `BINFLOAT = b'G'`. Use the symbolic name because values can differ between platforms or releases.
"""

TRUE: Any
"""
Declared as `TRUE = b'I01\n'`. Use the symbolic name because values can differ between platforms or releases.
"""

FALSE: Any
"""
Declared as `FALSE = b'I00\n'`. Use the symbolic name because values can differ between platforms or releases.
"""

PROTO: Any
"""
Declared as `PROTO = b'\x80'`. Use the symbolic name because values can differ between platforms or releases.
"""

NEWOBJ: Any
"""
Declared as `NEWOBJ = b'\x81'`. Use the symbolic name because values can differ between platforms or releases.
"""

EXT1: Any
"""
Declared as `EXT1 = b'\x82'`. Use the symbolic name because values can differ between platforms or releases.
"""

EXT2: Any
"""
Declared as `EXT2 = b'\x83'`. Use the symbolic name because values can differ between platforms or releases.
"""

EXT4: Any
"""
Declared as `EXT4 = b'\x84'`. Use the symbolic name because values can differ between platforms or releases.
"""

TUPLE1: Any
"""
Declared as `TUPLE1 = b'\x85'`. Use the symbolic name because values can differ between platforms or releases.
"""

TUPLE2: Any
"""
Declared as `TUPLE2 = b'\x86'`. Use the symbolic name because values can differ between platforms or releases.
"""

TUPLE3: Any
"""
Declared as `TUPLE3 = b'\x87'`. Use the symbolic name because values can differ between platforms or releases.
"""

NEWTRUE: Any
"""
Declared as `NEWTRUE = b'\x88'`. Use the symbolic name because values can differ between platforms or releases.
"""

NEWFALSE: Any
"""
Declared as `NEWFALSE = b'\x89'`. Use the symbolic name because values can differ between platforms or releases.
"""

LONG1: Any
"""
Declared as `LONG1 = b'\x8a'`. Use the symbolic name because values can differ between platforms or releases.
"""

LONG4: Any
"""
Declared as `LONG4 = b'\x8b'`. Use the symbolic name because values can differ between platforms or releases.
"""

BINBYTES: Any
"""
Declared as `BINBYTES = b'B'`. Use the symbolic name because values can differ between platforms or releases.
"""

SHORT_BINBYTES: Any
"""
Declared as `SHORT_BINBYTES = b'C'`. Use the symbolic name because values can differ between platforms or releases.
"""

SHORT_BINUNICODE: Any
"""
Declared as `SHORT_BINUNICODE = b'\x8c'`. Use the symbolic name because values can differ between platforms or releases.
"""

BINUNICODE8: Any
"""
Declared as `BINUNICODE8 = b'\x8d'`. Use the symbolic name because values can differ between platforms or releases.
"""

BINBYTES8: Any
"""
Declared as `BINBYTES8 = b'\x8e'`. Use the symbolic name because values can differ between platforms or releases.
"""

EMPTY_SET: Any
"""
Declared as `EMPTY_SET = b'\x8f'`. Use the symbolic name because values can differ between platforms or releases.
"""

ADDITEMS: Any
"""
Declared as `ADDITEMS = b'\x90'`. Use the symbolic name because values can differ between platforms or releases.
"""

FROZENSET: Any
"""
Declared as `FROZENSET = b'\x91'`. Use the symbolic name because values can differ between platforms or releases.
"""

NEWOBJ_EX: Any
"""
Declared as `NEWOBJ_EX = b'\x92'`. Use the symbolic name because values can differ between platforms or releases.
"""

STACK_GLOBAL: Any
"""
Declared as `STACK_GLOBAL = b'\x93'`. Use the symbolic name because values can differ between platforms or releases.
"""

MEMOIZE: Any
"""
Declared as `MEMOIZE = b'\x94'`. Use the symbolic name because values can differ between platforms or releases.
"""

FRAME: Any
"""
Declared as `FRAME = b'\x95'`. Use the symbolic name because values can differ between platforms or releases.
"""

BYTEARRAY8: Any
"""
Declared as `BYTEARRAY8 = b'\x96'`. Use the symbolic name because values can differ between platforms or releases.
"""

NEXT_BUFFER: Any
"""
Declared as `NEXT_BUFFER = b'\x97'`. Use the symbolic name because values can differ between platforms or releases.
"""

READONLY_BUFFER: Any
"""
Declared as `READONLY_BUFFER = b'\x98'`. Use the symbolic name because values can differ between platforms or releases.
"""

def encode_long(x: int) -> bytes:
  """
  Encode a long to a two's complement little-endian binary string. Note that 0 is a special case, returning an empty string, to save a byte in the LONG1 pickling context.
  """
  ...

def decode_long(data: Iterable[SupportsIndex] | SupportsBytes | ReadableBuffer) -> int:
  """
  Decode a long from a two's complement little-endian binary string.
  """
  ...

class PickleError(Exception):
  """
  Common base class for the other pickling exceptions.  It inherits from
  """

class Pickler:
  """
  This takes a binary file for writing a pickle data stream.
  """

  fast: bool
  """
  Deprecated. Enable fast mode if set to a true value.  The fast mode disables the usage of memo, therefore speeding the pickling process by not generating superfluous PUT opcodes.  It should not be used with self-referential objects, doing otherwise will cause `Pickler` to recurse infinitely.
  """

  dispatch_table: Mapping[type, Callable[[Any], _ReducedType]]
  """
  A pickler object's dispatch table is a registry of *reduction functions* of the kind which can be declared using
  """

  bin: bool
  """
  Read `value.bin` on a `Pickler` instance. The annotated type is `bool`.
  """

  memo: PicklerMemoProxy
  """
  Read `value.memo` on a `Pickler` instance. The annotated type is `PicklerMemoProxy`.
  """

  def memo(self, value: PicklerMemoProxy | dict[int, tuple[int, Any]]) -> None:
    """
    Call `obj.memo(value)` on a `Pickler` instance. The operation returns no value.
    """
    ...

  def dump(self, obj: Any, /) -> None:
    """
    Write the pickled representation of *obj* to the open file object given in the constructor.
    """
    ...

  def clear_memo(self) -> None:
    """
    Clears the pickler's "memo".
    """
    ...

  def persistent_id(self, obj: Any, /) -> Any:
    """
    Do nothing by default.  This exists so a subclass can override it.
    """
    ...

  def reducer_override(self, obj: object, /) -> _ReducedType:
    """
    Special reducer that can be defined in `Pickler` subclasses. This method has priority over any reducer in the `dispatch_table`.  It should conform to the same interface as a `object.__reduce__` method, and can optionally return `NotImplemented` to fallback on
    """
    ...

class PicklingError(PickleError):
  """
  Error raised when an unpicklable object is encountered by `Pickler`. It inherits from `PickleError`.
  """

class Unpickler:
  """
  This takes a binary file for reading a pickle data stream.
  """

  memo: UnpicklerMemoProxy
  """
  Read `value.memo` on a `Unpickler` instance. The annotated type is `UnpicklerMemoProxy`.
  """

  def memo(self, value: UnpicklerMemoProxy | dict[int, tuple[int, Any]]) -> None:
    """
    Call `obj.memo(value)` on a `Unpickler` instance. The operation returns no value.
    """
    ...

  def load(self) -> Any:
    """
    Read the pickled representation of an object from the open file object given in the constructor, and return the reconstituted object hierarchy specified therein.  Bytes past the pickled representation of the object are ignored.
    """
    ...

  def find_class(self, module_name: str, global_name: str, /) -> Any:
    """
    Import *module* if necessary and return the object called *name* from it, where the *module* and *name* arguments are `str` objects.  Note, unlike its name suggests, `find_class` is also used for finding functions.
    """
    ...

  def persistent_load(self, pid: Any, /) -> Any:
    """
    Raise an `UnpicklingError` by default.
    """
    ...

class UnpicklingError(PickleError):
  """
  Error raised when there is a problem unpickling an object, such as a data corruption or a security violation.  It inherits from `PickleError`.
  """

def dump(obj: Any, file: SupportsWrite[bytes], protocol: int | None=None, *, fix_imports: bool=True, buffer_callback: _BufferCallback=None) -> None:
  """
  Write the pickled representation of the object *obj* to the open
  """
  ...

def dumps(obj: Any, protocol: int | None=None, *, fix_imports: bool=True, buffer_callback: _BufferCallback=None) -> bytes:
  """
  Return the pickled representation of the object *obj* as a `bytes` object, instead of writing it to a file.
  """
  ...

def load(file: _ReadableFileobj, *, fix_imports: bool=True, encoding: str='ASCII', errors: str='strict', buffers: Iterable[Any] | None=()) -> Any:
  """
  Read the pickled representation of an object from the open `file object` *file* and return the reconstituted object hierarchy specified therein. This is equivalent to `Unpickler(file).load()`.
  """
  ...

def loads(data: ReadableBuffer, /, *, fix_imports: bool=True, encoding: str='ASCII', errors: str='strict', buffers: Iterable[Any] | None=()) -> Any:
  """
  Return the reconstituted object hierarchy of the pickled representation *data* of an object. *data* must be a `bytes-like object`.
  """
  ...
