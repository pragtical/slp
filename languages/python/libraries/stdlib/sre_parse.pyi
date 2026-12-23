"""
Import `sre_parse` for sre parse support. Its public interface includes `Verbose`, `State`, `SubPattern` and `Tokenizer`.
"""

SPECIAL_CHARS: str
"""
Declared as `SPECIAL_CHARS = '.\\[{()*+?^$|'`. Use the symbolic name because values can differ between platforms or releases.
"""

REPEAT_CHARS: str
"""
Declared as `REPEAT_CHARS = '*+?{'`. Use the symbolic name because values can differ between platforms or releases.
"""

DIGITS: frozenset[str]
"""
Reference `sre_parse.DIGITS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'DIGITS')` on other platforms.
"""

OCTDIGITS: frozenset[str]
"""
Reference `sre_parse.OCTDIGITS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'OCTDIGITS')` on other platforms.
"""

HEXDIGITS: frozenset[str]
"""
Reference `sre_parse.HEXDIGITS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'HEXDIGITS')` on other platforms.
"""

ASCIILETTERS: frozenset[str]
"""
Reference `sre_parse.ASCIILETTERS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'ASCIILETTERS')` on other platforms.
"""

WHITESPACE: frozenset[str]
"""
Reference `sre_parse.WHITESPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'WHITESPACE')` on other platforms.
"""

ESCAPES: dict[str, tuple[_NIC, int]]
"""
Reference `sre_parse.ESCAPES` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'ESCAPES')` on other platforms.
"""

CATEGORIES: dict[str, tuple[_NIC, _NIC] | tuple[_NIC, list[tuple[_NIC, _NIC]]]]
"""
Reference `sre_parse.CATEGORIES` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORIES')` on other platforms.
"""

FLAGS: dict[str, int]
"""
Reference `sre_parse.FLAGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'FLAGS')` on other platforms.
"""

TYPE_FLAGS: int
"""
Reference `sre_parse.TYPE_FLAGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'TYPE_FLAGS')` on other platforms.
"""

GLOBAL_FLAGS: int
"""
Reference `sre_parse.GLOBAL_FLAGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'GLOBAL_FLAGS')` on other platforms.
"""

MAXWIDTH: int
"""
Reference `sre_parse.MAXWIDTH` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MAXWIDTH')` on other platforms.
"""

class Verbose(Exception):
  """
  Extends `Exception` for verbose. Refer to it as `sre_parse.Verbose` in annotations and type checks.
  """

class State:
  """
  Represents state in `sre_parse`. Pass to `sre_parse.parse()`.
  """

  flags: int
  """
  Read `value.flags` on a `State` instance. The annotated type is `int`.
  """

  groupdict: dict[str, int]
  """
  Read `value.groupdict` on a `State` instance. The annotated type is `dict[str, int]`.
  """

  groupwidths: list[int | None]
  """
  Read `value.groupwidths` on a `State` instance. Handle `None` before using the value.
  """

  lookbehindgroups: int | None
  """
  Read `value.lookbehindgroups` on a `State` instance. Handle `None` before using the value.
  """

  groups: int
  """
  Groups exposed by `State`. Read it from the instance as `obj.groups`.
  """

  def opengroup(self, name: str | None=None) -> int:
    """
    Allocate a capturing group number and register its optional name before parsing the group body.
    """
    ...

  def closegroup(self, gid: int, p: SubPattern) -> None:
    """
    Mark a capturing group complete and record the width of its subpattern.
    """
    ...

  def checkgroup(self, gid: int) -> bool:
    """
    Check that a backreference targets a group that has already been closed.
    """
    ...

  def checklookbehindgroup(self, gid: int, source: Tokenizer) -> None:
    """
    Checklookbehindgroup for `State`. For a `State` instance, call `obj.checklookbehindgroup(gid, source)`.
    """
    ...

class SubPattern:
  """
  Represents sub pattern in `sre_parse`. Pass to `sre_parse.State.closegroup()`.
  """

  data: list[_CodeType]
  """
  Read `value.data` on a `SubPattern` instance. The annotated type is `list[_CodeType]`.
  """

  width: int | None
  """
  Read `value.width` on a `SubPattern` instance. Handle `None` before using the value.
  """

  state: State
  """
  Read `value.state` on a `SubPattern` instance. The annotated type is `State`.
  """

  def dump(self, level: int=0) -> None:
    """
    Dump for `SubPattern`. For a `SubPattern` instance, call `obj.dump(level)`.
    """
    ...

  def insert(self, index: int, code: _CodeType) -> None:
    """
    Insert for `SubPattern`. For a `SubPattern` instance, call `obj.insert(index, code)`.
    """
    ...

  def append(self, code: _CodeType) -> None:
    """
    Append for `SubPattern`. For a `SubPattern` instance, call `obj.append(code)`.
    """
    ...

  def getwidth(self) -> tuple[int, int]:
    """
    Compute the minimum and maximum input length that a match of this subpattern can consume.
    """
    ...

class Tokenizer:
  """
  Represents tokenizer in `sre_parse`. Pass to `sre_parse.State.checklookbehindgroup()`.
  """

  istext: bool
  """
  Read `value.istext` on a `Tokenizer` instance. The annotated type is `bool`.
  """

  string: Any
  """
  Read `value.string` on a `Tokenizer` instance. The annotated type is `Any`.
  """

  decoded_string: str
  """
  Read `value.decoded_string` on a `Tokenizer` instance. The annotated type is `str`.
  """

  index: int
  """
  Read `value.index` on a `Tokenizer` instance. The annotated type is `int`.
  """

  next: str | None
  """
  Read `value.next` on a `Tokenizer` instance. Handle `None` before using the value.
  """

  def match(self, char: str) -> bool:
    """
    Match for `Tokenizer`. For a `Tokenizer` instance, call `obj.match(char)`.
    """
    ...

  def get(self) -> str | None:
    """
    Retrieve the current value from `Tokenizer`.
    """
    ...

  def getwhile(self, n: int, charset: Iterable[str]) -> str:
    """
    Getwhile for `Tokenizer`. For a `Tokenizer` instance, call `obj.getwhile(n, charset)`.
    """
    ...

  def getuntil(self, terminator: str, name: str) -> str:
    """
    Getuntil for `Tokenizer`. For a `Tokenizer` instance, call `obj.getuntil(terminator, name)`.
    """
    ...

  pos: int
  """
  Position exposed by `Tokenizer`. Read it from the instance as `obj.pos`.
  """

  def tell(self) -> int:
    """
    Return the current stream position for a later seek.
    """
    ...

  def seek(self, index: int) -> None:
    """
    Move the stream position by the requested offset relative to the selected origin.
    """
    ...

  def error(self, msg: str, offset: int=0) -> _Error:
    """
    Handle an error encountered while processing input in `Tokenizer`.
    """
    ...

  def checkgroupname(self, name: str, offset: int) -> None:
    """
    Checkgroupname for `Tokenizer`. For a `Tokenizer` instance, call `obj.checkgroupname(name, offset)`.
    """
    ...

  def checkgroupname(self, name: str, offset: int, nested: int) -> None:
    """
    Checkgroupname for `Tokenizer`. For a `Tokenizer` instance, call `obj.checkgroupname(name, offset, nested)`.
    """
    ...

def fix_flags(src: str | bytes, flags: int) -> int:
  """
  Fix flags for `sre_parse`. Call `sre_parse.fix_flags(src, flags)`.
  """
  ...

def parse_template(source: str, pattern: _Pattern[Any]) -> _TemplateType:
  """
  Parse template for `sre_parse`.
  """
  ...

def parse_template(source: bytes, pattern: _Pattern[Any]) -> _TemplateByteType:
  """
  Parse template for `sre_parse`.
  """
  ...

def parse_template(source: str, state: _Pattern[Any]) -> _TemplateType:
  """
  Parse template for `sre_parse`.
  """
  ...

def parse_template(source: bytes, state: _Pattern[Any]) -> _TemplateByteType:
  """
  Parse template for `sre_parse`.
  """
  ...

def parse(str: str, flags: int=0, state: State | None=None) -> SubPattern:
  """
  Process input using the syntax recognized by `sre_parse`.
  """
  ...

def expand_template(template: _TemplateType, match: Match[Any]) -> str:
  """
  Interpolate captured groups into the compiled replacement template for a match.
  """
  ...

MAXGROUPS: int
"""
Reference `sre_parse.MAXGROUPS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MAXGROUPS')` on other platforms.
"""

MAGIC: int
"""
Reference `sre_parse.MAGIC` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MAGIC')` on other platforms.
"""

MAXREPEAT: _NamedIntConstant
"""
Reference `sre_parse.MAXREPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MAXREPEAT')` on other platforms.
"""

OPCODES: list[_NamedIntConstant]
"""
Reference `sre_parse.OPCODES` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'OPCODES')` on other platforms.
"""

ATCODES: list[_NamedIntConstant]
"""
Reference `sre_parse.ATCODES` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'ATCODES')` on other platforms.
"""

CHCODES: list[_NamedIntConstant]
"""
Reference `sre_parse.CHCODES` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CHCODES')` on other platforms.
"""

OP_IGNORE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_parse.OP_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'OP_IGNORE')` on other platforms.
"""

OP_LOCALE_IGNORE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_parse.OP_LOCALE_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'OP_LOCALE_IGNORE')` on other platforms.
"""

OP_UNICODE_IGNORE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_parse.OP_UNICODE_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'OP_UNICODE_IGNORE')` on other platforms.
"""

AT_MULTILINE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_parse.AT_MULTILINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_MULTILINE')` on other platforms.
"""

AT_LOCALE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_parse.AT_LOCALE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_LOCALE')` on other platforms.
"""

AT_UNICODE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_parse.AT_UNICODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_UNICODE')` on other platforms.
"""

CH_LOCALE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_parse.CH_LOCALE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CH_LOCALE')` on other platforms.
"""

CH_UNICODE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_parse.CH_UNICODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CH_UNICODE')` on other platforms.
"""

CH_NEGATE: dict[_NamedIntConstant, _NamedIntConstant]
"""
Reference `sre_parse.CH_NEGATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CH_NEGATE')` on other platforms.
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
Reference `sre_parse.FAILURE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'FAILURE')` on other platforms.
"""

SUCCESS: _NamedIntConstant
"""
Reference `sre_parse.SUCCESS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'SUCCESS')` on other platforms.
"""

ANY: _NamedIntConstant
"""
Reference `sre_parse.ANY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'ANY')` on other platforms.
"""

ANY_ALL: _NamedIntConstant
"""
Reference `sre_parse.ANY_ALL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'ANY_ALL')` on other platforms.
"""

ASSERT: _NamedIntConstant
"""
Reference `sre_parse.ASSERT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'ASSERT')` on other platforms.
"""

ASSERT_NOT: _NamedIntConstant
"""
Reference `sre_parse.ASSERT_NOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'ASSERT_NOT')` on other platforms.
"""

AT: _NamedIntConstant
"""
Reference `sre_parse.AT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT')` on other platforms.
"""

BRANCH: _NamedIntConstant
"""
Reference `sre_parse.BRANCH` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'BRANCH')` on other platforms.
"""

CALL: _NamedIntConstant
"""
Reference `sre_parse.CALL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CALL')` on other platforms.
"""

CATEGORY: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY')` on other platforms.
"""

CHARSET: _NamedIntConstant
"""
Reference `sre_parse.CHARSET` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CHARSET')` on other platforms.
"""

BIGCHARSET: _NamedIntConstant
"""
Reference `sre_parse.BIGCHARSET` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'BIGCHARSET')` on other platforms.
"""

GROUPREF: _NamedIntConstant
"""
Reference `sre_parse.GROUPREF` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'GROUPREF')` on other platforms.
"""

GROUPREF_EXISTS: _NamedIntConstant
"""
Reference `sre_parse.GROUPREF_EXISTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'GROUPREF_EXISTS')` on other platforms.
"""

GROUPREF_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.GROUPREF_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'GROUPREF_IGNORE')` on other platforms.
"""

IN: _NamedIntConstant
"""
Reference `sre_parse.IN` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'IN')` on other platforms.
"""

IN_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.IN_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'IN_IGNORE')` on other platforms.
"""

INFO: _NamedIntConstant
"""
Reference `sre_parse.INFO` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'INFO')` on other platforms.
"""

JUMP: _NamedIntConstant
"""
Reference `sre_parse.JUMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'JUMP')` on other platforms.
"""

LITERAL: _NamedIntConstant
"""
Reference `sre_parse.LITERAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'LITERAL')` on other platforms.
"""

LITERAL_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.LITERAL_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'LITERAL_IGNORE')` on other platforms.
"""

MARK: _NamedIntConstant
"""
Reference `sre_parse.MARK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MARK')` on other platforms.
"""

MAX_UNTIL: _NamedIntConstant
"""
Reference `sre_parse.MAX_UNTIL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MAX_UNTIL')` on other platforms.
"""

MIN_UNTIL: _NamedIntConstant
"""
Reference `sre_parse.MIN_UNTIL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MIN_UNTIL')` on other platforms.
"""

NOT_LITERAL: _NamedIntConstant
"""
Reference `sre_parse.NOT_LITERAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'NOT_LITERAL')` on other platforms.
"""

NOT_LITERAL_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.NOT_LITERAL_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'NOT_LITERAL_IGNORE')` on other platforms.
"""

NEGATE: _NamedIntConstant
"""
Reference `sre_parse.NEGATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'NEGATE')` on other platforms.
"""

RANGE: _NamedIntConstant
"""
Reference `sre_parse.RANGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'RANGE')` on other platforms.
"""

REPEAT: _NamedIntConstant
"""
Reference `sre_parse.REPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'REPEAT')` on other platforms.
"""

REPEAT_ONE: _NamedIntConstant
"""
Reference `sre_parse.REPEAT_ONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'REPEAT_ONE')` on other platforms.
"""

SUBPATTERN: _NamedIntConstant
"""
Reference `sre_parse.SUBPATTERN` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'SUBPATTERN')` on other platforms.
"""

MIN_REPEAT_ONE: _NamedIntConstant
"""
Reference `sre_parse.MIN_REPEAT_ONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MIN_REPEAT_ONE')` on other platforms.
"""

ATOMIC_GROUP: _NamedIntConstant
"""
Reference `sre_parse.ATOMIC_GROUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'ATOMIC_GROUP')` on other platforms.
"""

POSSESSIVE_REPEAT: _NamedIntConstant
"""
Reference `sre_parse.POSSESSIVE_REPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'POSSESSIVE_REPEAT')` on other platforms.
"""

POSSESSIVE_REPEAT_ONE: _NamedIntConstant
"""
Reference `sre_parse.POSSESSIVE_REPEAT_ONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'POSSESSIVE_REPEAT_ONE')` on other platforms.
"""

RANGE_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.RANGE_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'RANGE_UNI_IGNORE')` on other platforms.
"""

GROUPREF_LOC_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.GROUPREF_LOC_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'GROUPREF_LOC_IGNORE')` on other platforms.
"""

GROUPREF_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.GROUPREF_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'GROUPREF_UNI_IGNORE')` on other platforms.
"""

IN_LOC_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.IN_LOC_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'IN_LOC_IGNORE')` on other platforms.
"""

IN_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.IN_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'IN_UNI_IGNORE')` on other platforms.
"""

LITERAL_LOC_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.LITERAL_LOC_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'LITERAL_LOC_IGNORE')` on other platforms.
"""

LITERAL_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.LITERAL_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'LITERAL_UNI_IGNORE')` on other platforms.
"""

NOT_LITERAL_LOC_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.NOT_LITERAL_LOC_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'NOT_LITERAL_LOC_IGNORE')` on other platforms.
"""

NOT_LITERAL_UNI_IGNORE: _NamedIntConstant
"""
Reference `sre_parse.NOT_LITERAL_UNI_IGNORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'NOT_LITERAL_UNI_IGNORE')` on other platforms.
"""

MIN_REPEAT: _NamedIntConstant
"""
Reference `sre_parse.MIN_REPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MIN_REPEAT')` on other platforms.
"""

MAX_REPEAT: _NamedIntConstant
"""
Reference `sre_parse.MAX_REPEAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'MAX_REPEAT')` on other platforms.
"""

AT_BEGINNING: _NamedIntConstant
"""
Reference `sre_parse.AT_BEGINNING` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_BEGINNING')` on other platforms.
"""

AT_BEGINNING_LINE: _NamedIntConstant
"""
Reference `sre_parse.AT_BEGINNING_LINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_BEGINNING_LINE')` on other platforms.
"""

AT_BEGINNING_STRING: _NamedIntConstant
"""
Reference `sre_parse.AT_BEGINNING_STRING` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_BEGINNING_STRING')` on other platforms.
"""

AT_BOUNDARY: _NamedIntConstant
"""
Reference `sre_parse.AT_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_BOUNDARY')` on other platforms.
"""

AT_NON_BOUNDARY: _NamedIntConstant
"""
Reference `sre_parse.AT_NON_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_NON_BOUNDARY')` on other platforms.
"""

AT_END: _NamedIntConstant
"""
Reference `sre_parse.AT_END` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_END')` on other platforms.
"""

AT_END_LINE: _NamedIntConstant
"""
Reference `sre_parse.AT_END_LINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_END_LINE')` on other platforms.
"""

AT_END_STRING: _NamedIntConstant
"""
Reference `sre_parse.AT_END_STRING` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_END_STRING')` on other platforms.
"""

AT_LOC_BOUNDARY: _NamedIntConstant
"""
Reference `sre_parse.AT_LOC_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_LOC_BOUNDARY')` on other platforms.
"""

AT_LOC_NON_BOUNDARY: _NamedIntConstant
"""
Reference `sre_parse.AT_LOC_NON_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_LOC_NON_BOUNDARY')` on other platforms.
"""

AT_UNI_BOUNDARY: _NamedIntConstant
"""
Reference `sre_parse.AT_UNI_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_UNI_BOUNDARY')` on other platforms.
"""

AT_UNI_NON_BOUNDARY: _NamedIntConstant
"""
Reference `sre_parse.AT_UNI_NON_BOUNDARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'AT_UNI_NON_BOUNDARY')` on other platforms.
"""

CATEGORY_DIGIT: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_DIGIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_DIGIT')` on other platforms.
"""

CATEGORY_NOT_DIGIT: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_NOT_DIGIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_NOT_DIGIT')` on other platforms.
"""

CATEGORY_SPACE: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_SPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_SPACE')` on other platforms.
"""

CATEGORY_NOT_SPACE: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_NOT_SPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_NOT_SPACE')` on other platforms.
"""

CATEGORY_WORD: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_WORD')` on other platforms.
"""

CATEGORY_NOT_WORD: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_NOT_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_NOT_WORD')` on other platforms.
"""

CATEGORY_LINEBREAK: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_LINEBREAK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_LINEBREAK')` on other platforms.
"""

CATEGORY_NOT_LINEBREAK: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_NOT_LINEBREAK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_NOT_LINEBREAK')` on other platforms.
"""

CATEGORY_LOC_WORD: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_LOC_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_LOC_WORD')` on other platforms.
"""

CATEGORY_LOC_NOT_WORD: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_LOC_NOT_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_LOC_NOT_WORD')` on other platforms.
"""

CATEGORY_UNI_DIGIT: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_UNI_DIGIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_UNI_DIGIT')` on other platforms.
"""

CATEGORY_UNI_NOT_DIGIT: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_UNI_NOT_DIGIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_UNI_NOT_DIGIT')` on other platforms.
"""

CATEGORY_UNI_SPACE: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_UNI_SPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_UNI_SPACE')` on other platforms.
"""

CATEGORY_UNI_NOT_SPACE: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_UNI_NOT_SPACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_UNI_NOT_SPACE')` on other platforms.
"""

CATEGORY_UNI_WORD: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_UNI_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_UNI_WORD')` on other platforms.
"""

CATEGORY_UNI_NOT_WORD: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_UNI_NOT_WORD` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_UNI_NOT_WORD')` on other platforms.
"""

CATEGORY_UNI_LINEBREAK: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_UNI_LINEBREAK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_UNI_LINEBREAK')` on other platforms.
"""

CATEGORY_UNI_NOT_LINEBREAK: _NamedIntConstant
"""
Reference `sre_parse.CATEGORY_UNI_NOT_LINEBREAK` by name instead of assuming a particular numeric value. Check availability with `hasattr(sre_parse, 'CATEGORY_UNI_NOT_LINEBREAK')` on other platforms.
"""

class error(Exception):
  """
  Use `sre_parse.error` in annotations or in `isinstance(value, sre_parse.error)` for runtime classes. Base types: `Exception`.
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
