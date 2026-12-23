"""
Disassembler of Python byte code into mnemonics.
"""

class Positions(NamedTuple):
  """
  In case the information is not available, some fields might be `None`.
  """

  lineno: int | None
  """
  Declared as `lineno = None`.
  """

  end_lineno: int | None
  """
  Declared as `end_lineno = None`.
  """

  col_offset: int | None
  """
  Declared as `col_offset = None`.
  """

  end_col_offset: int | None
  """
  Declared as `end_col_offset = None`.
  """

class Instruction:
  """
  Details for a bytecode operation
  """

  oparg: int
  """
  Alias for Instruction.arg.
  """

  baseopcode: int
  """
  Numeric code for the base operation if operation is specialized.
  """

  baseopname: str
  """
  Human readable name for the base operation if operation is specialized.
  """

  cache_offset: int
  """
  Start index of the cache entries following the operation.
  """

  end_offset: int
  """
  End index of the cache entries following the operation.
  """

  jump_target: int
  """
  Bytecode index of the jump target if this is a jump operation.
  """

  is_jump_target: bool
  """
  True if other code jumps to here, otherwise False
  """

  def make(self, opname: str, arg: int | None, argval: Any, argrepr: str, offset: int, start_offset: int, starts_line: bool, line_number: int | None, label: int | None=None, positions: Positions | None=None, cache_info: list[tuple[str, int, Any]] | None=None) -> Instruction:
    """
    Returns `Instruction(opname, _all_opmap[opname], arg, argval, argrepr, offset, start_offset, starts_line, line_number, label, positions, cache_info)`.
    """
    ...

  opname: str
  """
  Read `value.opname` on a `Instruction` instance. The annotated type is `str`.
  """

  opcode: int
  """
  Read `value.opcode` on a `Instruction` instance. The annotated type is `int`.
  """

  arg: int | None
  """
  Read `value.arg` on a `Instruction` instance. Handle `None` before using the value.
  """

  argval: Any
  """
  Read `value.argval` on a `Instruction` instance. The annotated type is `Any`.
  """

  argrepr: str
  """
  Read `value.argrepr` on a `Instruction` instance. The annotated type is `str`.
  """

  offset: int
  """
  Read `value.offset` on a `Instruction` instance. The annotated type is `int`.
  """

  starts_line: int | None
  """
  Read `value.starts_line` on a `Instruction` instance. Handle `None` before using the value.
  """

class Instruction:
  """
  Details for a bytecode operation
  """

  opname: str
  """
  Read `value.opname` on a `Instruction` instance. The annotated type is `str`.
  """

  opcode: int
  """
  Read `value.opcode` on a `Instruction` instance. The annotated type is `int`.
  """

  arg: int | None
  """
  Read `value.arg` on a `Instruction` instance. Handle `None` before using the value.
  """

  argval: Any
  """
  Read `value.argval` on a `Instruction` instance. The annotated type is `Any`.
  """

  argrepr: str
  """
  Read `value.argrepr` on a `Instruction` instance. The annotated type is `str`.
  """

  offset: int
  """
  Read `value.offset` on a `Instruction` instance. The annotated type is `int`.
  """

  starts_line: int | None
  """
  Read `value.starts_line` on a `Instruction` instance. Handle `None` before using the value.
  """

  is_jump_target: bool
  """
  True if other code jumps to here, otherwise False
  """

class Bytecode:
  """
  The bytecode operations of a piece of code
  """

  codeobj: types.CodeType
  """
  Read `value.codeobj` on a `Bytecode` instance. The annotated type is `types.CodeType`.
  """

  first_line: int
  """
  Read `value.first_line` on a `Bytecode` instance. The annotated type is `int`.
  """

  show_positions: bool
  """
  Read `value.show_positions` on a `Bytecode` instance. The annotated type is `bool`.
  """

  show_offsets: bool
  """
  Read `value.show_offsets` on a `Bytecode` instance. The annotated type is `bool`.
  """

  def from_traceback(self, tb: types.TracebackType, *, show_caches: bool=False, adaptive: bool=False) -> Bytecode:
    """
    Construct a Bytecode from the given traceback
    """
    ...

  def from_traceback(self, tb: types.TracebackType) -> Bytecode:
    """
    Construct a Bytecode from the given traceback
    """
    ...

  def info(self) -> str:
    """
    Return formatted information about the code object.
    """
    ...

  def dis(self) -> str:
    """
    Return a formatted view of the bytecode operations.
    """
    ...

COMPILER_FLAG_NAMES: dict[int, str]
"""
Reference `dis.COMPILER_FLAG_NAMES` by name instead of assuming a particular numeric value. Check availability with `hasattr(dis, 'COMPILER_FLAG_NAMES')` on other platforms.
"""

def findlabels(code: _HaveCodeType) -> list[int]:
  """
  Detect all offsets in a byte code which are jump targets.
  """
  ...

def findlinestarts(code: _HaveCodeType) -> Iterator[tuple[int, int]]:
  """
  Find the offsets in a byte code which are start of lines in the source.
  """
  ...

def pretty_flags(flags: int) -> str:
  """
  Return pretty representation of code flags.
  """
  ...

def code_info(x: _HaveCodeType | str) -> str:
  """
  Formatted details of methods, functions, or code.
  """
  ...

def dis(x: _HaveCodeType | str | bytes | bytearray | None=None, *, file: IO[str] | None=None, depth: int | None=None, show_caches: bool=False, adaptive: bool=False, show_offsets: bool=False, show_positions: bool=False) -> None:
  """
  Disassemble classes, methods, functions, and other compiled objects.
  """
  ...

def disassemble(co: _HaveCodeType, lasti: int=-1, *, file: IO[str] | None=None, show_caches: bool=False, adaptive: bool=False, show_offsets: bool=False, show_positions: bool=False) -> None:
  """
  Disassemble a code object.
  """
  ...

def distb(tb: types.TracebackType | None=None, *, file: IO[str] | None=None, show_caches: bool=False, adaptive: bool=False, show_offsets: bool=False, show_positions: bool=False) -> None:
  """
  Disassemble a traceback (default: last traceback).
  """
  ...

def dis(x: _HaveCodeType | str | bytes | bytearray | None=None, *, file: IO[str] | None=None, depth: int | None=None, show_caches: bool=False, adaptive: bool=False, show_offsets: bool=False) -> None:
  """
  Disassemble classes, methods, functions, and other compiled objects.
  """
  ...

def disassemble(co: _HaveCodeType, lasti: int=-1, *, file: IO[str] | None=None, show_caches: bool=False, adaptive: bool=False, show_offsets: bool=False) -> None:
  """
  Disassemble a code object.
  """
  ...

def distb(tb: types.TracebackType | None=None, *, file: IO[str] | None=None, show_caches: bool=False, adaptive: bool=False, show_offsets: bool=False) -> None:
  """
  Disassemble a traceback (default: last traceback).
  """
  ...

def dis(x: _HaveCodeType | str | bytes | bytearray | None=None, *, file: IO[str] | None=None, depth: int | None=None, show_caches: bool=False, adaptive: bool=False) -> None:
  """
  Disassemble classes, methods, functions, and other compiled objects.
  """
  ...

def disassemble(co: _HaveCodeType, lasti: int=-1, *, file: IO[str] | None=None, show_caches: bool=False, adaptive: bool=False) -> None:
  """
  Disassemble a code object.
  """
  ...

def distb(tb: types.TracebackType | None=None, *, file: IO[str] | None=None, show_caches: bool=False, adaptive: bool=False) -> None:
  """
  Disassemble a traceback (default: last traceback).
  """
  ...

def dis(x: _HaveCodeType | str | bytes | bytearray | None=None, *, file: IO[str] | None=None, depth: int | None=None) -> None:
  """
  Disassemble classes, methods, functions, and other compiled objects.
  """
  ...

def disassemble(co: _HaveCodeType, lasti: int=-1, *, file: IO[str] | None=None) -> None:
  """
  Disassemble a code object.
  """
  ...

def distb(tb: types.TracebackType | None=None, *, file: IO[str] | None=None) -> None:
  """
  Disassemble a traceback (default: last traceback).
  """
  ...

def get_instructions(x: _HaveCodeType, *, first_line: int | None=None, adaptive: bool=False) -> Iterator[Instruction]:
  """
  Iterator for the opcodes in methods, functions or code
  """
  ...

def get_instructions(x: _HaveCodeType, *, first_line: int | None=None, show_caches: bool | None=None, adaptive: bool=False) -> Iterator[Instruction]:
  """
  Iterator for the opcodes in methods, functions or code
  """
  ...

def get_instructions(x: _HaveCodeType, *, first_line: int | None=None, show_caches: bool=False, adaptive: bool=False) -> Iterator[Instruction]:
  """
  Iterator for the opcodes in methods, functions or code
  """
  ...

def get_instructions(x: _HaveCodeType, *, first_line: int | None=None) -> Iterator[Instruction]:
  """
  Iterator for the opcodes in methods, functions or code
  """
  ...

def show_code(co: _HaveCodeType, *, file: IO[str] | None=None) -> None:
  """
  Print details of methods, functions, or code to *file*.
  """
  ...

disco: disassemble
"""
Declared as `disco = disassemble`.
"""

cmp_op: tuple[Literal['<'], Literal['<='], Literal['=='], Literal['!='], Literal['>'], Literal['>=']]
"""
Sequence of all compare operation names.
"""

hasconst: list[int]
"""
Sequence of bytecodes that access a constant.
"""

hasname: list[int]
"""
Sequence of bytecodes that access an attribute by name.
"""

hasjrel: list[int]
"""
Sequence of bytecodes that have a relative jump target.
"""

hasjabs: list[int]
"""
Sequence of bytecodes that have an absolute jump target.
"""

haslocal: list[int]
"""
Sequence of bytecodes that access a local variable.
"""

hascompare: list[int]
"""
Sequence of bytecodes of Boolean operations.
"""

hasfree: list[int]
"""
Sequence of bytecodes that access a free (closure) variable. 'free' in this context refers to names in the current scope that are referenced by inner scopes or names in outer scopes that are referenced from this scope.  It does *not* include references to global or builtin scopes.
"""

hasarg: list[int]
"""
Sequence of bytecodes that use their argument.
"""

hasexc: list[int]
"""
Sequence of bytecodes that set an exception handler.
"""

hasnargs: list[int]
"""
Access `dis.hasnargs` as a `list[int]` value after importing `dis`.
"""

hasjump: list[int]
"""
Sequence of bytecodes that have a jump target. All jumps are relative.
"""

opname: list[str]
"""
human readable name for operation
"""

opmap: frozendict[str, int]
"""
Dictionary mapping operation names to bytecodes.
"""

opmap: dict[str, int]
"""
Dictionary mapping operation names to bytecodes.
"""

HAVE_ARGUMENT: int
"""
Reference `dis.HAVE_ARGUMENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(dis, 'HAVE_ARGUMENT')` on other platforms.
"""

EXTENDED_ARG: int
"""
Reference `dis.EXTENDED_ARG` by name instead of assuming a particular numeric value. Check availability with `hasattr(dis, 'EXTENDED_ARG')` on other platforms.
"""

def stack_effect(opcode: int, oparg: int | None=None, /, *, jump: bool | None=None) -> int:
  """
  Compute the stack effect of *opcode* with argument *oparg*.
  """
  ...
