"""
opcode module - potentially shared between dis and other modules which operate on bytecodes (e.g. peephole optimizers).
"""

cmp_op: tuple[Literal['<'], Literal['<='], Literal['=='], Literal['!='], Literal['>'], Literal['>=']]
"""
Access `opcode.cmp_op` as a `tuple[Literal['<'], Literal['<='], Literal['=='], Literal['!='], Literal['>'], Literal['>=']]` value after importing `opcode`.
"""

hasconst: list[int]
"""
Access `opcode.hasconst` as a `list[int]` value after importing `opcode`.
"""

hasname: list[int]
"""
Access `opcode.hasname` as a `list[int]` value after importing `opcode`.
"""

hasjrel: list[int]
"""
Access `opcode.hasjrel` as a `list[int]` value after importing `opcode`.
"""

hasjabs: list[int]
"""
Access `opcode.hasjabs` as a `list[int]` value after importing `opcode`.
"""

haslocal: list[int]
"""
Access `opcode.haslocal` as a `list[int]` value after importing `opcode`.
"""

hascompare: list[int]
"""
Access `opcode.hascompare` as a `list[int]` value after importing `opcode`.
"""

hasfree: list[int]
"""
Access `opcode.hasfree` as a `list[int]` value after importing `opcode`.
"""

hasarg: list[int]
"""
Access `opcode.hasarg` as a `list[int]` value after importing `opcode`.
"""

hasexc: list[int]
"""
Access `opcode.hasexc` as a `list[int]` value after importing `opcode`.
"""

hasnargs: list[int]
"""
Access `opcode.hasnargs` as a `list[int]` value after importing `opcode`.
"""

hasjump: list[int]
"""
Access `opcode.hasjump` as a `list[int]` value after importing `opcode`.
"""

opname: list[str]
"""
Access `opcode.opname` as a `list[str]` value after importing `opcode`.
"""

opmap: frozendict[str, int]
"""
Access `opcode.opmap` as a `frozendict[str, int]` value after importing `opcode`.
"""

opmap: dict[str, int]
"""
Access `opcode.opmap` as a `dict[str, int]` value after importing `opcode`.
"""

HAVE_ARGUMENT: int
"""
Reference `opcode.HAVE_ARGUMENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(opcode, 'HAVE_ARGUMENT')` on other platforms.
"""

EXTENDED_ARG: int
"""
Reference `opcode.EXTENDED_ARG` by name instead of assuming a particular numeric value. Check availability with `hasattr(opcode, 'EXTENDED_ARG')` on other platforms.
"""

def stack_effect(opcode: int, oparg: int | None=None, /, *, jump: bool | None=None) -> int:
  """
  Stack effect using `opcode`. The result is returned as `int`.
  """
  ...
