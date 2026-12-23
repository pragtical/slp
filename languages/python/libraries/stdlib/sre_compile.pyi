"""
Import `sre_compile` for sre compile support. Its public interface includes `dis`, `isstring` and `compile`.
"""

MAXCODE: int
"""
Reference `sre_compile.MAXCODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MAXCODE')` on other platforms.
"""

def dis(code: list[_NamedIntConstant]) -> None:
  """
  Dis for `sre_compile`. Call `sre_compile.dis(code)`.
  """
  ...

def isstring(obj: object) -> TypeIs[str | bytes]:
  """
  Isstring for `sre_compile`. Call `sre_compile.isstring(obj)`.
  """
  ...

def compile(p: str | bytes | SubPattern, flags: int=0) -> Pattern[Any]:
  """
  Compile for `sre_compile`. Call `sre_compile.compile(p, flags)`.
  """
  ...

MAXGROUPS: int
"""
Reference `sre_compile.MAXGROUPS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MAXGROUPS')` on other platforms.
"""

MAGIC: int
"""
Reference `sre_compile.MAGIC` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MAGIC')` on other platforms.
"""

MAXREPEAT: _NamedIntConstant
"""
Reference `sre_compile.MAXREPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MAXREPEAT')` on other platforms.
"""

OPCODES: list[_NamedIntConstant]
"""
Reference `sre_compile.OPCODES` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'OPCODES')` on other platforms.
"""

ATCODES: list[_NamedIntConstant]
"""
Reference `sre_compile.ATCODES` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'ATCODES')` on other platforms.
"""

CHCODES: list[_NamedIntConstant]
"""
Reference `sre_compile.CHCODES` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CHCODES')` on other platforms.
"""

OP_IGNORE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_compile.OP_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'OP_IGNORE')` on other platforms.
"""

OP_LOCALE_IGNORE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_compile.OP_LOCALE_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'OP_LOCALE_IGNORE')` on other platforms.
"""

OP_UNICODE_IGNORE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_compile.OP_UNICODE_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'OP_UNICODE_IGNORE')` on other platforms.
"""

AT_MULTILINE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_compile.AT_MULTILINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_MULTILINE')` on other platforms.
"""

AT_LOCALE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_compile.AT_LOCALE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_LOCALE')` on other platforms.
"""

AT_UNICODE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_compile.AT_UNICODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_UNICODE')` on other platforms.
"""

CH_LOCALE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_compile.CH_LOCALE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CH_LOCALE')` on other platforms.
"""

CH_UNICODE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_compile.CH_UNICODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CH_UNICODE')` on other platforms.
"""

CH_NEGATE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_compile.CH_NEGATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CH_NEGATE')` on other platforms.
"""

SRE_FLAG_TEMPLATE: int
"""
Declared as `SRE_FLAG_TEMPLATE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_FLAG_IGNORECASE: int
"""
Declared as `SRE_FLAG_IGNORECASE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_FLAG_LOCALE: int
"""
Declared as `SRE_FLAG_LOCALE = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_FLAG_MULTILINE: int
"""
Declared as `SRE_FLAG_MULTILINE = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_FLAG_DOTALL: int
"""
Declared as `SRE_FLAG_DOTALL = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_FLAG_UNICODE: int
"""
Declared as `SRE_FLAG_UNICODE = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_FLAG_VERBOSE: int
"""
Declared as `SRE_FLAG_VERBOSE = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_FLAG_DEBUG: int
"""
Declared as `SRE_FLAG_DEBUG = 128`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_FLAG_ASCII: int
"""
Declared as `SRE_FLAG_ASCII = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_INFO_PREFIX: int
"""
Declared as `SRE_INFO_PREFIX = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_INFO_LITERAL: int
"""
Declared as `SRE_INFO_LITERAL = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SRE_INFO_CHARSET: int
"""
Declared as `SRE_INFO_CHARSET = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

FAILURE: _NamedIntConstant
"""
Reference `sre_compile.FAILURE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'FAILURE')` on other platforms.
"""

SUCCESS: _NamedIntConstant
"""
Reference `sre_compile.SUCCESS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'SUCCESS')` on other platforms.
"""

ANY: _NamedIntConstant
"""
Reference `sre_compile.ANY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'ANY')` on other platforms.
"""

ANY_ALL: _NamedIntConstant
"""
Reference `sre_compile.ANY_ALL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'ANY_ALL')` on other platforms.
"""

ASSERT: _NamedIntConstant
"""
Reference `sre_compile.ASSERT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'ASSERT')` on other platforms.
"""

ASSERT_NOT: _NamedIntConstant
"""
Reference `sre_compile.ASSERT_NOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'ASSERT_NOT')` on other platforms.
"""

AT: _NamedIntConstant
"""
Reference `sre_compile.AT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT')` on other platforms.
"""

BRANCH: _NamedIntConstant
"""
Reference `sre_compile.BRANCH` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'BRANCH')` on other platforms.
"""

CALL: _NamedIntConstant
"""
Reference `sre_compile.CALL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CALL')` on other platforms.
"""

CATEGORY: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY')` on other platforms.
"""

CHARSET: _NamedIntConstant
"""
Reference `sre_compile.CHARSET` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CHARSET')` on other platforms.
"""

BIGCHARSET: _NamedIntConstant
"""
Reference `sre_compile.BIGCHARSET` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'BIGCHARSET')` on other platforms.
"""

GROUPREF: _NamedIntConstant
"""
Reference `sre_compile.GROUPREF` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'GROUPREF')` on other platforms.
"""

GROUPREF_EXISTS: _NamedIntConstant
"""
Reference `sre_compile.GROUPREF_EXISTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'GROUPREF_EXISTS')` on other platforms.
"""

GROUPREF_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.GROUPREF_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'GROUPREF_IGNORE')` on other platforms.
"""

IN: _NamedIntConstant
"""
Reference `sre_compile.IN` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'IN')` on other platforms.
"""

IN_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.IN_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'IN_IGNORE')` on other platforms.
"""

INFO: _NamedIntConstant
"""
Reference `sre_compile.INFO` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'INFO')` on other platforms.
"""

JUMP: _NamedIntConstant
"""
Reference `sre_compile.JUMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'JUMP')` on other platforms.
"""

LITERAL: _NamedIntConstant
"""
Reference `sre_compile.LITERAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'LITERAL')` on other platforms.
"""

LITERAL_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.LITERAL_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'LITERAL_IGNORE')` on other platforms.
"""

MARK: _NamedIntConstant
"""
Reference `sre_compile.MARK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MARK')` on other platforms.
"""

MAX_UNTIL: _NamedIntConstant
"""
Reference `sre_compile.MAX_UNTIL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MAX_UNTIL')` on other platforms.
"""

MIN_UNTIL: _NamedIntConstant
"""
Reference `sre_compile.MIN_UNTIL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MIN_UNTIL')` on other platforms.
"""

NOT_LITERAL: _NamedIntConstant
"""
Reference `sre_compile.NOT_LITERAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'NOT_LITERAL')` on other platforms.
"""

NOT_LITERAL_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.NOT_LITERAL_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'NOT_LITERAL_IGNORE')` on other platforms.
"""

NEGATE: _NamedIntConstant
"""
Reference `sre_compile.NEGATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'NEGATE')` on other platforms.
"""

RANGE: _NamedIntConstant
"""
Reference `sre_compile.RANGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'RANGE')` on other platforms.
"""

REPEAT: _NamedIntConstant
"""
Reference `sre_compile.REPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'REPEAT')` on other platforms.
"""

REPEAT_ONE: _NamedIntConstant
"""
Reference `sre_compile.REPEAT_ONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'REPEAT_ONE')` on other platforms.
"""

SUBPATTERN: _NamedIntConstant
"""
Reference `sre_compile.SUBPATTERN` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'SUBPATTERN')` on other platforms.
"""

MIN_REPEAT_ONE: _NamedIntConstant
"""
Reference `sre_compile.MIN_REPEAT_ONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MIN_REPEAT_ONE')` on other platforms.
"""

ATOMIC_GROUP: _NamedIntConstant
"""
Reference `sre_compile.ATOMIC_GROUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'ATOMIC_GROUP')` on other platforms.
"""

POSSESSIVE_REPEAT: _NamedIntConstant
"""
Reference `sre_compile.POSSESSIVE_REPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'POSSESSIVE_REPEAT')` on other platforms.
"""

POSSESSIVE_REPEAT_ONE: _NamedIntConstant
"""
Reference `sre_compile.POSSESSIVE_REPEAT_ONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'POSSESSIVE_REPEAT_ONE')` on other platforms.
"""

RANGE_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.RANGE_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'RANGE_UNI_IGNORE')` on other platforms.
"""

GROUPREF_LOC_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.GROUPREF_LOC_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'GROUPREF_LOC_IGNORE')` on other platforms.
"""

GROUPREF_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.GROUPREF_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'GROUPREF_UNI_IGNORE')` on other platforms.
"""

IN_LOC_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.IN_LOC_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'IN_LOC_IGNORE')` on other platforms.
"""

IN_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.IN_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'IN_UNI_IGNORE')` on other platforms.
"""

LITERAL_LOC_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.LITERAL_LOC_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'LITERAL_LOC_IGNORE')` on other platforms.
"""

LITERAL_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.LITERAL_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'LITERAL_UNI_IGNORE')` on other platforms.
"""

NOT_LITERAL_LOC_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.NOT_LITERAL_LOC_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'NOT_LITERAL_LOC_IGNORE')` on other platforms.
"""

NOT_LITERAL_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_compile.NOT_LITERAL_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'NOT_LITERAL_UNI_IGNORE')` on other platforms.
"""

MIN_REPEAT: _NamedIntConstant
"""
Reference `sre_compile.MIN_REPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MIN_REPEAT')` on other platforms.
"""

MAX_REPEAT: _NamedIntConstant
"""
Reference `sre_compile.MAX_REPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'MAX_REPEAT')` on other platforms.
"""

AT_BEGINNING: _NamedIntConstant
"""
Reference `sre_compile.AT_BEGINNING` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_BEGINNING')` on other platforms.
"""

AT_BEGINNING_LINE: _NamedIntConstant
"""
Reference `sre_compile.AT_BEGINNING_LINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_BEGINNING_LINE')` on other platforms.
"""

AT_BEGINNING_STRING: _NamedIntConstant
"""
Reference `sre_compile.AT_BEGINNING_STRING` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_BEGINNING_STRING')` on other platforms.
"""

AT_BOUNDARY: _NamedIntConstant
"""
Reference `sre_compile.AT_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_BOUNDARY')` on other platforms.
"""

AT_NON_BOUNDARY: _NamedIntConstant
"""
Reference `sre_compile.AT_NON_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_NON_BOUNDARY')` on other platforms.
"""

AT_END: _NamedIntConstant
"""
Reference `sre_compile.AT_END` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_END')` on other platforms.
"""

AT_END_LINE: _NamedIntConstant
"""
Reference `sre_compile.AT_END_LINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_END_LINE')` on other platforms.
"""

AT_END_STRING: _NamedIntConstant
"""
Reference `sre_compile.AT_END_STRING` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_END_STRING')` on other platforms.
"""

AT_LOC_BOUNDARY: _NamedIntConstant
"""
Reference `sre_compile.AT_LOC_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_LOC_BOUNDARY')` on other platforms.
"""

AT_LOC_NON_BOUNDARY: _NamedIntConstant
"""
Reference `sre_compile.AT_LOC_NON_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_LOC_NON_BOUNDARY')` on other platforms.
"""

AT_UNI_BOUNDARY: _NamedIntConstant
"""
Reference `sre_compile.AT_UNI_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_UNI_BOUNDARY')` on other platforms.
"""

AT_UNI_NON_BOUNDARY: _NamedIntConstant
"""
Reference `sre_compile.AT_UNI_NON_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'AT_UNI_NON_BOUNDARY')` on other platforms.
"""

CATEGORY_DIGIT: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_DIGIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_DIGIT')` on other platforms.
"""

CATEGORY_NOT_DIGIT: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_NOT_DIGIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_NOT_DIGIT')` on other platforms.
"""

CATEGORY_SPACE: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_SPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_SPACE')` on other platforms.
"""

CATEGORY_NOT_SPACE: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_NOT_SPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_NOT_SPACE')` on other platforms.
"""

CATEGORY_WORD: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_WORD')` on other platforms.
"""

CATEGORY_NOT_WORD: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_NOT_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_NOT_WORD')` on other platforms.
"""

CATEGORY_LINEBREAK: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_LINEBREAK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_LINEBREAK')` on other platforms.
"""

CATEGORY_NOT_LINEBREAK: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_NOT_LINEBREAK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_NOT_LINEBREAK')` on other platforms.
"""

CATEGORY_LOC_WORD: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_LOC_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_LOC_WORD')` on other platforms.
"""

CATEGORY_LOC_NOT_WORD: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_LOC_NOT_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_LOC_NOT_WORD')` on other platforms.
"""

CATEGORY_UNI_DIGIT: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_UNI_DIGIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_UNI_DIGIT')` on other platforms.
"""

CATEGORY_UNI_NOT_DIGIT: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_UNI_NOT_DIGIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_UNI_NOT_DIGIT')` on other platforms.
"""

CATEGORY_UNI_SPACE: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_UNI_SPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_UNI_SPACE')` on other platforms.
"""

CATEGORY_UNI_NOT_SPACE: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_UNI_NOT_SPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_UNI_NOT_SPACE')` on other platforms.
"""

CATEGORY_UNI_WORD: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_UNI_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_UNI_WORD')` on other platforms.
"""

CATEGORY_UNI_NOT_WORD: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_UNI_NOT_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_UNI_NOT_WORD')` on other platforms.
"""

CATEGORY_UNI_LINEBREAK: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_UNI_LINEBREAK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_UNI_LINEBREAK')` on other platforms.
"""

CATEGORY_UNI_NOT_LINEBREAK: _NamedIntConstant
"""
Reference `sre_compile.CATEGORY_UNI_NOT_LINEBREAK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_compile, 'CATEGORY_UNI_NOT_LINEBREAK')` on other platforms.
"""

class error(Exception):
  """
  Use `sre_compile.error` in annotations or in `isinstance(value, sre_compile.error)` for runtime classes. Base types: `Exception`.
  """

  msg: str
  """
  Read `value.msg` on a `error` instance. The annotated type is `str`.
  """

  pattern: str | bytes | None
  """
  Read `value.pattern` on a `error` instance. Handle `None` before using the value.
  """

  pos: int | None
  """
  Read `value.pos` on a `error` instance. Handle `None` before using the value.
  """

  lineno: int
  """
  Read `value.lineno` on a `error` instance. The annotated type is `int`.
  """

  colno: int
  """
  Read `value.colno` on a `error` instance. The annotated type is `int`.
  """
