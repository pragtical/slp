"""
Support for regular expressions (RE).
"""

class error(Exception):
  """
  Exception raised for invalid regular expressions.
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

PatternError: error
"""
Declared as `PatternError = error`.
"""

class Match:
  """
  The result of re.match() and re.search(). Match objects always have a boolean value of True.
  """

  pos: int
  """
  The index into the string at which the RE engine started looking for a match.
  """

  endpos: int
  """
  The index into the string beyond which the RE engine will not go.
  """

  lastindex: int | None
  """
  The integer index of the last matched capturing group.
  """

  lastgroup: str | None
  """
  The name of the last matched capturing group.
  """

  string: AnyStr
  """
  The string passed to match() or search().
  """

  re: Pattern[AnyStr]
  """
  The regular expression object.
  """

  def expand(self, template: str) -> str:
    """
    Return the string obtained by doing backslash substitution on the string template, as done by the sub() method.
    """
    ...

  def expand(self, template: ReadableBuffer) -> bytes:
    """
    Return the string obtained by doing backslash substitution on the string template, as done by the sub() method.
    """
    ...

  def expand(self, template: AnyStr) -> AnyStr:
    """
    Return the string obtained by doing backslash substitution on the string template, as done by the sub() method.
    """
    ...

  def group(self, group: Literal[0]=0, /) -> AnyStr:
    """
    Returns one or more subgroups of the match.  If there is a single argument, the result is a single string; if there are multiple arguments, the result is a tuple with one item per argument. Without arguments, *group1* defaults to zero (the whole match is returned). If a *groupN* argument is zero, the corresponding return value is the entire matching string; if it is a positive integer, it is the string matching the corresponding parenthesized group.
    """
    ...

  def group(self, group: str | int, /) -> AnyStr | MaybeNone:
    """
    Returns one or more subgroups of the match.  If there is a single argument, the result is a single string; if there are multiple arguments, the result is a tuple with one item per argument. Without arguments, *group1* defaults to zero (the whole match is returned). If a *groupN* argument is zero, the corresponding return value is the entire matching string; if it is a positive integer, it is the string matching the corresponding parenthesized group.
    """
    ...

  def group(self, group1: str | int, group2: str | int, /, *groups: str | int) -> tuple[AnyStr | MaybeNone, ...]:
    """
    Returns one or more subgroups of the match.  If there is a single argument, the result is a single string; if there are multiple arguments, the result is a tuple with one item per argument. Without arguments, *group1* defaults to zero (the whole match is returned). If a *groupN* argument is zero, the corresponding return value is the entire matching string; if it is a positive integer, it is the string matching the corresponding parenthesized group.
    """
    ...

  def groups(self) -> tuple[AnyStr | MaybeNone, ...]:
    """
    Return a tuple containing all the subgroups of the match, from 1.
    """
    ...

  def groups(self, default: _T) -> tuple[AnyStr | _T, ...]:
    """
    Return a tuple containing all the subgroups of the match, from 1.
    """
    ...

  def groupdict(self) -> dict[str, AnyStr | MaybeNone]:
    """
    Return a dictionary containing all the named subgroups of the match, keyed by the subgroup name.
    """
    ...

  def groupdict(self, default: _T) -> dict[str, AnyStr | _T]:
    """
    Return a dictionary containing all the named subgroups of the match, keyed by the subgroup name.
    """
    ...

  def start(self, group: int | str=0, /) -> int:
    """
    Return index of the start of the substring matched by group.
    """
    ...

  def end(self, group: int | str=0, /) -> int:
    """
    Return index of the end of the substring matched by group.
    """
    ...

  def span(self, group: int | str=0, /) -> tuple[int, int]:
    """
    For match object m, return the 2-tuple (m.start(group), m.end(group)).
    """
    ...

  regs: tuple[tuple[int, int], ...]
  """
  Regs exposed by `Match`. Read it from the instance as `obj.regs`.
  """

class Pattern:
  """
  Compiled regular expression object.
  """

  flags: int
  """
  The regex matching flags.
  """

  groupindex: Mapping[str, int]
  """
  A dictionary mapping group names to group numbers.
  """

  groups: int
  """
  The number of capturing groups in the pattern.
  """

  pattern: AnyStr
  """
  The pattern string from which the RE object was compiled.
  """

  def search(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> Match[str] | None:
    """
    Scan through string looking for a match, and return a corresponding match object instance.
    """
    ...

  def search(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> Match[bytes] | None:
    """
    Scan through string looking for a match, and return a corresponding match object instance.
    """
    ...

  def search(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> Match[AnyStr] | None:
    """
    Scan through string looking for a match, and return a corresponding match object instance.
    """
    ...

  def match(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> Match[str] | None:
    """
    Matches zero or more characters at the beginning of the string.
    """
    ...

  def match(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> Match[bytes] | None:
    """
    Matches zero or more characters at the beginning of the string.
    """
    ...

  def match(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> Match[AnyStr] | None:
    """
    Matches zero or more characters at the beginning of the string.
    """
    ...

  prefixmatch: match
  """
  Declared as `prefixmatch = match`.
  """

  def fullmatch(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> Match[str] | None:
    """
    Matches against all of the string.
    """
    ...

  def fullmatch(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> Match[bytes] | None:
    """
    Matches against all of the string.
    """
    ...

  def fullmatch(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> Match[AnyStr] | None:
    """
    Matches against all of the string.
    """
    ...

  def split(self, string: str, maxsplit: int=0) -> list[str | MaybeNone]:
    """
    Split string by the occurrences of pattern.
    """
    ...

  def split(self, string: ReadableBuffer, maxsplit: int=0) -> list[bytes | MaybeNone]:
    """
    Split string by the occurrences of pattern.
    """
    ...

  def split(self, string: AnyStr, maxsplit: int=0) -> list[AnyStr | MaybeNone]:
    """
    Split string by the occurrences of pattern.
    """
    ...

  def findall(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> list[Any]:
    """
    Return a list of all non-overlapping matches of pattern in string.
    """
    ...

  def findall(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> list[Any]:
    """
    Return a list of all non-overlapping matches of pattern in string.
    """
    ...

  def findall(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> list[AnyStr]:
    """
    Return a list of all non-overlapping matches of pattern in string.
    """
    ...

  def finditer(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> Iterator[Match[str]]:
    """
    Return an iterator over all non-overlapping matches for the RE pattern in string.
    """
    ...

  def finditer(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> Iterator[Match[bytes]]:
    """
    Return an iterator over all non-overlapping matches for the RE pattern in string.
    """
    ...

  def finditer(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> Iterator[Match[AnyStr]]:
    """
    Return an iterator over all non-overlapping matches for the RE pattern in string.
    """
    ...

  def sub(self, repl: str | Callable[[Match[str]], str], string: str, count: int=0) -> str:
    """
    Return the string obtained by replacing the leftmost non-overlapping occurrences of pattern in string by the replacement repl.
    """
    ...

  def sub(self, repl: ReadableBuffer | Callable[[Match[bytes]], ReadableBuffer], string: ReadableBuffer, count: int=0) -> bytes:
    """
    Return the string obtained by replacing the leftmost non-overlapping occurrences of pattern in string by the replacement repl.
    """
    ...

  def sub(self, repl: AnyStr | Callable[[Match[AnyStr]], AnyStr], string: AnyStr, count: int=0) -> AnyStr:
    """
    Return the string obtained by replacing the leftmost non-overlapping occurrences of pattern in string by the replacement repl.
    """
    ...

  def subn(self, repl: str | Callable[[Match[str]], str], string: str, count: int=0) -> tuple[str, int]:
    """
    Return the tuple (new_string, number_of_subs_made) found by replacing the leftmost non-overlapping occurrences of pattern with the replacement repl.
    """
    ...

  def subn(self, repl: ReadableBuffer | Callable[[Match[bytes]], ReadableBuffer], string: ReadableBuffer, count: int=0) -> tuple[bytes, int]:
    """
    Return the tuple (new_string, number_of_subs_made) found by replacing the leftmost non-overlapping occurrences of pattern with the replacement repl.
    """
    ...

  def subn(self, repl: AnyStr | Callable[[Match[AnyStr]], AnyStr], string: AnyStr, count: int=0) -> tuple[AnyStr, int]:
    """
    Return the tuple (new_string, number_of_subs_made) found by replacing the leftmost non-overlapping occurrences of pattern with the replacement repl.
    """
    ...

class RegexFlag:
  """
  An enumeration.
  """

  A: int
  """
  Declared as `A = 256`. Use the symbolic name because values can differ between platforms or releases.
  """

  ASCII: A
  """
  Declared as `ASCII = A`. Use the symbolic name because values can differ between platforms or releases.
  """

  DEBUG: int
  """
  Declared as `DEBUG = 128`. Use the symbolic name because values can differ between platforms or releases.
  """

  I: int
  """
  Declared as `I = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  IGNORECASE: I
  """
  Declared as `IGNORECASE = I`. Use the symbolic name because values can differ between platforms or releases.
  """

  L: int
  """
  Declared as `L = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  LOCALE: L
  """
  Declared as `LOCALE = L`. Use the symbolic name because values can differ between platforms or releases.
  """

  M: int
  """
  Declared as `M = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  MULTILINE: M
  """
  Declared as `MULTILINE = M`. Use the symbolic name because values can differ between platforms or releases.
  """

  S: int
  """
  Declared as `S = 16`. Use the symbolic name because values can differ between platforms or releases.
  """

  DOTALL: S
  """
  Declared as `DOTALL = S`. Use the symbolic name because values can differ between platforms or releases.
  """

  X: int
  """
  Declared as `X = 64`. Use the symbolic name because values can differ between platforms or releases.
  """

  VERBOSE: X
  """
  Declared as `VERBOSE = X`. Use the symbolic name because values can differ between platforms or releases.
  """

  U: int
  """
  Declared as `U = 32`. Use the symbolic name because values can differ between platforms or releases.
  """

  UNICODE: U
  """
  Declared as `UNICODE = U`. Use the symbolic name because values can differ between platforms or releases.
  """

  T: int
  """
  Declared as `T = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  TEMPLATE: T
  """
  Declared as `TEMPLATE = T`. Use the symbolic name because values can differ between platforms or releases.
  """

  NOFLAG: int
  """
  Declared as `NOFLAG = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

A: RegexFlag.A
"""
Declared as `A = RegexFlag.A`. Use the symbolic name because values can differ between platforms or releases.
"""

ASCII: RegexFlag.ASCII
"""
Declared as `ASCII = RegexFlag.ASCII`. Use the symbolic name because values can differ between platforms or releases.
"""

DEBUG: RegexFlag.DEBUG
"""
Declared as `DEBUG = RegexFlag.DEBUG`. Use the symbolic name because values can differ between platforms or releases.
"""

I: RegexFlag.I
"""
Declared as `I = RegexFlag.I`. Use the symbolic name because values can differ between platforms or releases.
"""

IGNORECASE: RegexFlag.IGNORECASE
"""
Declared as `IGNORECASE = RegexFlag.IGNORECASE`. Use the symbolic name because values can differ between platforms or releases.
"""

L: RegexFlag.L
"""
Declared as `L = RegexFlag.L`. Use the symbolic name because values can differ between platforms or releases.
"""

LOCALE: RegexFlag.LOCALE
"""
Declared as `LOCALE = RegexFlag.LOCALE`. Use the symbolic name because values can differ between platforms or releases.
"""

M: RegexFlag.M
"""
Declared as `M = RegexFlag.M`. Use the symbolic name because values can differ between platforms or releases.
"""

MULTILINE: RegexFlag.MULTILINE
"""
Declared as `MULTILINE = RegexFlag.MULTILINE`. Use the symbolic name because values can differ between platforms or releases.
"""

S: RegexFlag.S
"""
Declared as `S = RegexFlag.S`. Use the symbolic name because values can differ between platforms or releases.
"""

DOTALL: RegexFlag.DOTALL
"""
Declared as `DOTALL = RegexFlag.DOTALL`. Use the symbolic name because values can differ between platforms or releases.
"""

X: RegexFlag.X
"""
Declared as `X = RegexFlag.X`. Use the symbolic name because values can differ between platforms or releases.
"""

VERBOSE: RegexFlag.VERBOSE
"""
Declared as `VERBOSE = RegexFlag.VERBOSE`. Use the symbolic name because values can differ between platforms or releases.
"""

U: RegexFlag.U
"""
Declared as `U = RegexFlag.U`. Use the symbolic name because values can differ between platforms or releases.
"""

UNICODE: RegexFlag.UNICODE
"""
Declared as `UNICODE = RegexFlag.UNICODE`. Use the symbolic name because values can differ between platforms or releases.
"""

T: RegexFlag.T
"""
Declared as `T = RegexFlag.T`. Use the symbolic name because values can differ between platforms or releases.
"""

TEMPLATE: RegexFlag.TEMPLATE
"""
Declared as `TEMPLATE = RegexFlag.TEMPLATE`. Use the symbolic name because values can differ between platforms or releases.
"""

NOFLAG: RegexFlag.NOFLAG
"""
Declared as `NOFLAG = RegexFlag.NOFLAG`. Use the symbolic name because values can differ between platforms or releases.
"""

def compile(pattern: AnyStr, flags: _FlagsType=0) -> Pattern[AnyStr]:
  """
  Compile a regular expression pattern, returning a Pattern object.
  """
  ...

def compile(pattern: Pattern[AnyStr], flags: _FlagsType=0) -> Pattern[AnyStr]:
  """
  Compile a regular expression pattern, returning a Pattern object.
  """
  ...

def search(pattern: str | Pattern[str], string: str, flags: _FlagsType=0) -> Match[str] | None:
  """
  Scan through string looking for a match to the pattern, returning a Match object, or None if no match was found.
  """
  ...

def search(pattern: bytes | Pattern[bytes], string: ReadableBuffer, flags: _FlagsType=0) -> Match[bytes] | None:
  """
  Scan through string looking for a match to the pattern, returning a Match object, or None if no match was found.
  """
  ...

def match(pattern: str | Pattern[str], string: str, flags: _FlagsType=0) -> Match[str] | None:
  """
  Try to apply the pattern at the start of the string, returning a Match object, or None if no match was found.
  """
  ...

def match(pattern: bytes | Pattern[bytes], string: ReadableBuffer, flags: _FlagsType=0) -> Match[bytes] | None:
  """
  Try to apply the pattern at the start of the string, returning a Match object, or None if no match was found.
  """
  ...

def prefixmatch(pattern: str | Pattern[str], string: str, flags: _FlagsType=0) -> Match[str] | None:
  """
  Prefixmatch for `re`. Call `re.prefixmatch(pattern, string, flags)`.
  """
  ...

def prefixmatch(pattern: bytes | Pattern[bytes], string: ReadableBuffer, flags: _FlagsType=0) -> Match[bytes] | None:
  """
  Prefixmatch for `re`. Call `re.prefixmatch(pattern, string, flags)`.
  """
  ...

def fullmatch(pattern: str | Pattern[str], string: str, flags: _FlagsType=0) -> Match[str] | None:
  """
  Try to apply the pattern to all of the string, returning a Match object, or None if no match was found.
  """
  ...

def fullmatch(pattern: bytes | Pattern[bytes], string: ReadableBuffer, flags: _FlagsType=0) -> Match[bytes] | None:
  """
  Try to apply the pattern to all of the string, returning a Match object, or None if no match was found.
  """
  ...

def split(pattern: str | Pattern[str], string: str, maxsplit: int=0, flags: _FlagsType=0) -> list[str | MaybeNone]:
  """
  Split the source string by the occurrences of the pattern, returning a list containing the resulting substrings. If capturing parentheses are used in pattern, then the text of all groups in the pattern are also returned as part of the resulting list. If maxsplit is nonzero, at most maxsplit splits occur, and the remainder of the string is returned as the final element of the list.
  """
  ...

def split(pattern: bytes | Pattern[bytes], string: ReadableBuffer, maxsplit: int=0, flags: _FlagsType=0) -> list[bytes | MaybeNone]:
  """
  Split the source string by the occurrences of the pattern, returning a list containing the resulting substrings. If capturing parentheses are used in pattern, then the text of all groups in the pattern are also returned as part of the resulting list. If maxsplit is nonzero, at most maxsplit splits occur, and the remainder of the string is returned as the final element of the list.
  """
  ...

def findall(pattern: str | Pattern[str], string: str, flags: _FlagsType=0) -> list[Any]:
  """
  Return a list of all non-overlapping matches in the string.
  """
  ...

def findall(pattern: bytes | Pattern[bytes], string: ReadableBuffer, flags: _FlagsType=0) -> list[Any]:
  """
  Return a list of all non-overlapping matches in the string.
  """
  ...

def finditer(pattern: str | Pattern[str], string: str, flags: _FlagsType=0) -> Iterator[Match[str]]:
  """
  Return an iterator over all non-overlapping matches in the string. For each match, the iterator returns a Match object.
  """
  ...

def finditer(pattern: bytes | Pattern[bytes], string: ReadableBuffer, flags: _FlagsType=0) -> Iterator[Match[bytes]]:
  """
  Return an iterator over all non-overlapping matches in the string. For each match, the iterator returns a Match object.
  """
  ...

def sub(pattern: str | Pattern[str], repl: str | Callable[[Match[str]], str], string: str, count: int=0, flags: _FlagsType=0) -> str:
  """
  Return the string obtained by replacing the leftmost non-overlapping occurrences of the pattern in string by the replacement repl. repl can be either a string or a callable; if a string, backslash escapes in it are processed. If it is a callable, it's passed the Match object and must return a replacement string to be used.
  """
  ...

def sub(pattern: bytes | Pattern[bytes], repl: ReadableBuffer | Callable[[Match[bytes]], ReadableBuffer], string: ReadableBuffer, count: int=0, flags: _FlagsType=0) -> bytes:
  """
  Return the string obtained by replacing the leftmost non-overlapping occurrences of the pattern in string by the replacement repl. repl can be either a string or a callable; if a string, backslash escapes in it are processed. If it is a callable, it's passed the Match object and must return a replacement string to be used.
  """
  ...

def subn(pattern: str | Pattern[str], repl: str | Callable[[Match[str]], str], string: str, count: int=0, flags: _FlagsType=0) -> tuple[str, int]:
  """
  Return a 2-tuple containing (new_string, number). new_string is the string obtained by replacing the leftmost non-overlapping occurrences of the pattern in the source string by the replacement repl. number is the number of substitutions that were made. repl can be either a string or a callable; if a string, backslash escapes in it are processed.
  """
  ...

def subn(pattern: bytes | Pattern[bytes], repl: ReadableBuffer | Callable[[Match[bytes]], ReadableBuffer], string: ReadableBuffer, count: int=0, flags: _FlagsType=0) -> tuple[bytes, int]:
  """
  Return a 2-tuple containing (new_string, number). new_string is the string obtained by replacing the leftmost non-overlapping occurrences of the pattern in the source string by the replacement repl. number is the number of substitutions that were made. repl can be either a string or a callable; if a string, backslash escapes in it are processed.
  """
  ...

def escape(pattern: AnyStr) -> AnyStr:
  """
  Escape special characters in a string.
  """
  ...

def purge() -> None:
  """
  Clear the regular expression caches
  """
  ...

def template(pattern: AnyStr | Pattern[AnyStr], flags: _FlagsType=0) -> Pattern[AnyStr]:
  """
  Compile a template pattern, returning a Pattern object, deprecated
  """
  ...
