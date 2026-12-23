"""
"Executable documentation" for the pickle module.
"""

bytes_types: tuple[type[Any], ...]
"""
Access `pickletools.bytes_types` as a `tuple[type[Any], ...]` value after importing `pickletools`.
"""

UP_TO_NEWLINE: int
"""
Declared as `UP_TO_NEWLINE = -1`. Use the symbolic name because values can differ between platforms or releases.
"""

TAKEN_FROM_ARGUMENT1: int
"""
Declared as `TAKEN_FROM_ARGUMENT1 = -2`. Use the symbolic name because values can differ between platforms or releases.
"""

TAKEN_FROM_ARGUMENT4: int
"""
Declared as `TAKEN_FROM_ARGUMENT4 = -3`. Use the symbolic name because values can differ between platforms or releases.
"""

TAKEN_FROM_ARGUMENT4U: int
"""
Declared as `TAKEN_FROM_ARGUMENT4U = -4`. Use the symbolic name because values can differ between platforms or releases.
"""

TAKEN_FROM_ARGUMENT8U: int
"""
Declared as `TAKEN_FROM_ARGUMENT8U = -5`. Use the symbolic name because values can differ between platforms or releases.
"""

class ArgumentDescriptor:
  """
  Represents argument descriptor in `pickletools`. Refer to it as `pickletools.ArgumentDescriptor` in annotations and type checks.
  """

  name: str
  """
  Read `value.name` on a `ArgumentDescriptor` instance. The annotated type is `str`.
  """

  n: int
  """
  Read `value.n` on a `ArgumentDescriptor` instance. The annotated type is `int`.
  """

  reader: _Reader
  """
  Read `value.reader` on a `ArgumentDescriptor` instance. The annotated type is `_Reader`.
  """

  doc: str
  """
  Read `value.doc` on a `ArgumentDescriptor` instance. The annotated type is `str`.
  """

def read_uint1(f: IO[bytes]) -> int:
  """
  Read uint1 from `pickletools`.
  """
  ...

uint1: ArgumentDescriptor
"""
Access `pickletools.uint1` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_uint2(f: IO[bytes]) -> int:
  """
  Read uint2 from `pickletools`.
  """
  ...

uint2: ArgumentDescriptor
"""
Access `pickletools.uint2` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_int4(f: IO[bytes]) -> int:
  """
  Read int4 from `pickletools`.
  """
  ...

int4: ArgumentDescriptor
"""
Access `pickletools.int4` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_uint4(f: IO[bytes]) -> int:
  """
  Read uint4 from `pickletools`.
  """
  ...

uint4: ArgumentDescriptor
"""
Access `pickletools.uint4` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_uint8(f: IO[bytes]) -> int:
  """
  Read uint8 from `pickletools`.
  """
  ...

uint8: ArgumentDescriptor
"""
Access `pickletools.uint8` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_stringnl(f: IO[bytes], decode: bool=True, stripquotes: bool=True, *, encoding: str='latin-1') -> bytes | str:
  """
  Read stringnl from `pickletools`.
  """
  ...

def read_stringnl(f: IO[bytes], decode: bool=True, stripquotes: bool=True) -> bytes | str:
  """
  Read stringnl from `pickletools`.
  """
  ...

stringnl: ArgumentDescriptor
"""
Access `pickletools.stringnl` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_stringnl_noescape(f: IO[bytes]) -> str:
  """
  Returns `read_stringnl(f, stripquotes=False, encoding='utf-8')`.
  """
  ...

stringnl_noescape: ArgumentDescriptor
"""
Access `pickletools.stringnl_noescape` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_stringnl_noescape_pair(f: IO[bytes]) -> str:
  """
  Read stringnl noescape pair from `pickletools`.
  """
  ...

stringnl_noescape_pair: ArgumentDescriptor
"""
Access `pickletools.stringnl_noescape_pair` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_string1(f: IO[bytes]) -> str:
  """
  Read string1 from `pickletools`.
  """
  ...

string1: ArgumentDescriptor
"""
Access `pickletools.string1` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_string4(f: IO[bytes]) -> str:
  """
  Read string4 from `pickletools`.
  """
  ...

string4: ArgumentDescriptor
"""
Access `pickletools.string4` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_bytes1(f: IO[bytes]) -> bytes:
  """
  Read bytes1 from `pickletools`.
  """
  ...

bytes1: ArgumentDescriptor
"""
Access `pickletools.bytes1` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_bytes4(f: IO[bytes]) -> bytes:
  """
  Read bytes4 from `pickletools`.
  """
  ...

bytes4: ArgumentDescriptor
"""
Access `pickletools.bytes4` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_bytes8(f: IO[bytes]) -> bytes:
  """
  Read bytes8 from `pickletools`.
  """
  ...

bytes8: ArgumentDescriptor
"""
Access `pickletools.bytes8` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_unicodestringnl(f: IO[bytes]) -> str:
  """
  Read unicodestringnl from `pickletools`.
  """
  ...

unicodestringnl: ArgumentDescriptor
"""
Access `pickletools.unicodestringnl` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_unicodestring1(f: IO[bytes]) -> str:
  """
  Read unicodestring1 from `pickletools`.
  """
  ...

unicodestring1: ArgumentDescriptor
"""
Access `pickletools.unicodestring1` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_unicodestring4(f: IO[bytes]) -> str:
  """
  Read unicodestring4 from `pickletools`.
  """
  ...

unicodestring4: ArgumentDescriptor
"""
Access `pickletools.unicodestring4` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_unicodestring8(f: IO[bytes]) -> str:
  """
  Read unicodestring8 from `pickletools`.
  """
  ...

unicodestring8: ArgumentDescriptor
"""
Access `pickletools.unicodestring8` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_decimalnl_short(f: IO[bytes]) -> int:
  """
  Read decimalnl short from `pickletools`.
  """
  ...

def read_decimalnl_long(f: IO[bytes]) -> int:
  """
  Read decimalnl long from `pickletools`.
  """
  ...

decimalnl_short: ArgumentDescriptor
"""
Access `pickletools.decimalnl_short` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

decimalnl_long: ArgumentDescriptor
"""
Access `pickletools.decimalnl_long` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_floatnl(f: IO[bytes]) -> float:
  """
  Read floatnl from `pickletools`.
  """
  ...

floatnl: ArgumentDescriptor
"""
Access `pickletools.floatnl` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_float8(f: IO[bytes]) -> float:
  """
  Read float8 from `pickletools`.
  """
  ...

float8: ArgumentDescriptor
"""
Access `pickletools.float8` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_long1(f: IO[bytes]) -> int:
  """
  Read long1 from `pickletools`.
  """
  ...

long1: ArgumentDescriptor
"""
Access `pickletools.long1` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

def read_long4(f: IO[bytes]) -> int:
  """
  Read long4 from `pickletools`.
  """
  ...

long4: ArgumentDescriptor
"""
Access `pickletools.long4` as a `ArgumentDescriptor` value after importing `pickletools`.
"""

class StackObject:
  """
  Represents stack object in `pickletools`. Refer to it as `pickletools.StackObject` in annotations and type checks.
  """

  name: str
  """
  Read `value.name` on a `StackObject` instance. The annotated type is `str`.
  """

  obtype: type[Any] | tuple[type[Any], ...]
  """
  Read `value.obtype` on a `StackObject` instance. The annotated type is `type[Any] | tuple[type[Any], ...]`.
  """

  doc: str
  """
  Read `value.doc` on a `StackObject` instance. The annotated type is `str`.
  """

pyint: StackObject
"""
Access `pickletools.pyint` as a `StackObject` value after importing `pickletools`.
"""

pylong: StackObject
"""
Access `pickletools.pylong` as a `StackObject` value after importing `pickletools`.
"""

pyinteger_or_bool: StackObject
"""
Access `pickletools.pyinteger_or_bool` as a `StackObject` value after importing `pickletools`.
"""

pybool: StackObject
"""
Access `pickletools.pybool` as a `StackObject` value after importing `pickletools`.
"""

pyfloat: StackObject
"""
Access `pickletools.pyfloat` as a `StackObject` value after importing `pickletools`.
"""

pybytes_or_str: StackObject
"""
Access `pickletools.pybytes_or_str` as a `StackObject` value after importing `pickletools`.
"""

pystring: StackObject
"""
Access `pickletools.pystring` as a `StackObject` value after importing `pickletools`.
"""

pybytes: StackObject
"""
Access `pickletools.pybytes` as a `StackObject` value after importing `pickletools`.
"""

pyunicode: StackObject
"""
Access `pickletools.pyunicode` as a `StackObject` value after importing `pickletools`.
"""

pynone: StackObject
"""
Access `pickletools.pynone` as a `StackObject` value after importing `pickletools`.
"""

pytuple: StackObject
"""
Access `pickletools.pytuple` as a `StackObject` value after importing `pickletools`.
"""

pylist: StackObject
"""
Access `pickletools.pylist` as a `StackObject` value after importing `pickletools`.
"""

pydict: StackObject
"""
Access `pickletools.pydict` as a `StackObject` value after importing `pickletools`.
"""

pyset: StackObject
"""
Access `pickletools.pyset` as a `StackObject` value after importing `pickletools`.
"""

pyfrozenset: StackObject
"""
Access `pickletools.pyfrozenset` as a `StackObject` value after importing `pickletools`.
"""

anyobject: StackObject
"""
Access `pickletools.anyobject` as a `StackObject` value after importing `pickletools`.
"""

markobject: StackObject
"""
Access `pickletools.markobject` as a `StackObject` value after importing `pickletools`.
"""

stackslice: StackObject
"""
Access `pickletools.stackslice` as a `StackObject` value after importing `pickletools`.
"""

class OpcodeInfo:
  """
  Represents opcode info in `pickletools`. Returned by `pickletools.genops()`.
  """

  name: str
  """
  Read `value.name` on a `OpcodeInfo` instance. The annotated type is `str`.
  """

  code: str
  """
  Read `value.code` on a `OpcodeInfo` instance. The annotated type is `str`.
  """

  arg: ArgumentDescriptor | None
  """
  Read `value.arg` on a `OpcodeInfo` instance. Handle `None` before using the value.
  """

  stack_before: list[StackObject]
  """
  Read `value.stack_before` on a `OpcodeInfo` instance. The annotated type is `list[StackObject]`.
  """

  stack_after: list[StackObject]
  """
  Read `value.stack_after` on a `OpcodeInfo` instance. The annotated type is `list[StackObject]`.
  """

  proto: int
  """
  Read `value.proto` on a `OpcodeInfo` instance. The annotated type is `int`.
  """

  doc: str
  """
  Read `value.doc` on a `OpcodeInfo` instance. The annotated type is `str`.
  """

opcodes: list[OpcodeInfo]
"""
Access `pickletools.opcodes` as a `list[OpcodeInfo]` value after importing `pickletools`.
"""

def genops(pickle: bytes | bytearray | IO[bytes]) -> Iterator[tuple[OpcodeInfo, Any | None, int | None]]:
  """
  Generate all the opcodes in a pickle.
  """
  ...

def optimize(p: bytes | bytearray | IO[bytes]) -> bytes:
  """
  Optimize a pickle string by removing unused PUT opcodes
  """
  ...

def dis(pickle: bytes | bytearray | IO[bytes], out: IO[str] | None=None, memo: MutableMapping[int, Any] | None=None, indentlevel: int=4, annotate: int=0) -> None:
  """
  Produce a symbolic disassembly of a pickle.
  """
  ...
