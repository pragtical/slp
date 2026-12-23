"""
Removed in Python 3.13. Tokenization help for Python programs.
"""

class TokenError(Exception):
  """
  Reports token error conditions in `lib2to3.pgen2.tokenize`. Catch it as `Exception` to handle related failures together.
  """

class StopTokenizing(Exception):
  """
  Extends `Exception` for stop tokenizing. Refer to it as `lib2to3.pgen2.tokenize.StopTokenizing` in annotations and type checks.
  """

def tokenize(readline: Callable[[], str], tokeneater: _TokenEater=...) -> None:
  """
  The tokenize() function accepts two parameters: one representing the input stream, and one providing an output mechanism for tokenize().
  """
  ...

class Untokenizer:
  """
  Represents untokenizer in `lib2to3.pgen2.tokenize`. Use `add_whitespace`, `untokenize` and `compat` to work with an instance.
  """

  tokens: list[str]
  """
  Read `value.tokens` on a `Untokenizer` instance. The annotated type is `list[str]`.
  """

  prev_row: int
  """
  Read `value.prev_row` on a `Untokenizer` instance. The annotated type is `int`.
  """

  prev_col: int
  """
  Read `value.prev_col` on a `Untokenizer` instance. The annotated type is `int`.
  """

  def add_whitespace(self, start: _Coord) -> None:
    """
    Register whitespace for `Untokenizer`.
    """
    ...

  def untokenize(self, iterable: Iterable[_TokenInfo]) -> str:
    """
    Untokenize for `Untokenizer`. For a `Untokenizer` instance, call `obj.untokenize(iterable)`.
    """
    ...

  def compat(self, token: tuple[int, str], iterable: Iterable[_TokenInfo]) -> None:
    """
    Compat for `Untokenizer`. For a `Untokenizer` instance, call `obj.compat(token, iterable)`.
    """
    ...

def untokenize(iterable: Iterable[_TokenInfo]) -> str:
  """
  Transform tokens back into Python source code.
  """
  ...

def generate_tokens(readline: Callable[[], str]) -> Iterator[_TokenInfo]:
  """
  The generate_tokens() generator requires one argument, readline, which must be a callable object which provides the same interface as the readline() method of built-in file objects. Each call to the function should return one line of input as a string. Alternately, readline can be a callable function terminating with StopIteration: readline = open(myfile).next # Example of alternate readline
  """
  ...

ENDMARKER: int
"""
Reference `lib2to3.pgen2.tokenize.ENDMARKER` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'ENDMARKER')` on other platforms.
"""

NAME: int
"""
Reference `lib2to3.pgen2.tokenize.NAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'NAME')` on other platforms.
"""

NUMBER: int
"""
Reference `lib2to3.pgen2.tokenize.NUMBER` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'NUMBER')` on other platforms.
"""

STRING: int
"""
Reference `lib2to3.pgen2.tokenize.STRING` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'STRING')` on other platforms.
"""

NEWLINE: int
"""
Reference `lib2to3.pgen2.tokenize.NEWLINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'NEWLINE')` on other platforms.
"""

INDENT: int
"""
Reference `lib2to3.pgen2.tokenize.INDENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'INDENT')` on other platforms.
"""

DEDENT: int
"""
Reference `lib2to3.pgen2.tokenize.DEDENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'DEDENT')` on other platforms.
"""

LPAR: int
"""
Reference `lib2to3.pgen2.tokenize.LPAR` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'LPAR')` on other platforms.
"""

RPAR: int
"""
Reference `lib2to3.pgen2.tokenize.RPAR` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'RPAR')` on other platforms.
"""

LSQB: int
"""
Reference `lib2to3.pgen2.tokenize.LSQB` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'LSQB')` on other platforms.
"""

RSQB: int
"""
Reference `lib2to3.pgen2.tokenize.RSQB` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'RSQB')` on other platforms.
"""

COLON: int
"""
Reference `lib2to3.pgen2.tokenize.COLON` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'COLON')` on other platforms.
"""

COMMA: int
"""
Reference `lib2to3.pgen2.tokenize.COMMA` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'COMMA')` on other platforms.
"""

SEMI: int
"""
Reference `lib2to3.pgen2.tokenize.SEMI` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'SEMI')` on other platforms.
"""

PLUS: int
"""
Reference `lib2to3.pgen2.tokenize.PLUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'PLUS')` on other platforms.
"""

MINUS: int
"""
Reference `lib2to3.pgen2.tokenize.MINUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'MINUS')` on other platforms.
"""

STAR: int
"""
Reference `lib2to3.pgen2.tokenize.STAR` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'STAR')` on other platforms.
"""

SLASH: int
"""
Reference `lib2to3.pgen2.tokenize.SLASH` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'SLASH')` on other platforms.
"""

VBAR: int
"""
Reference `lib2to3.pgen2.tokenize.VBAR` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'VBAR')` on other platforms.
"""

AMPER: int
"""
Reference `lib2to3.pgen2.tokenize.AMPER` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'AMPER')` on other platforms.
"""

LESS: int
"""
Reference `lib2to3.pgen2.tokenize.LESS` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'LESS')` on other platforms.
"""

GREATER: int
"""
Reference `lib2to3.pgen2.tokenize.GREATER` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'GREATER')` on other platforms.
"""

EQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.EQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'EQUAL')` on other platforms.
"""

DOT: int
"""
Reference `lib2to3.pgen2.tokenize.DOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'DOT')` on other platforms.
"""

PERCENT: int
"""
Reference `lib2to3.pgen2.tokenize.PERCENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'PERCENT')` on other platforms.
"""

BACKQUOTE: int
"""
Reference `lib2to3.pgen2.tokenize.BACKQUOTE` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'BACKQUOTE')` on other platforms.
"""

LBRACE: int
"""
Reference `lib2to3.pgen2.tokenize.LBRACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'LBRACE')` on other platforms.
"""

RBRACE: int
"""
Reference `lib2to3.pgen2.tokenize.RBRACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'RBRACE')` on other platforms.
"""

EQEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.EQEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'EQEQUAL')` on other platforms.
"""

NOTEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.NOTEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'NOTEQUAL')` on other platforms.
"""

LESSEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.LESSEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'LESSEQUAL')` on other platforms.
"""

GREATEREQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.GREATEREQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'GREATEREQUAL')` on other platforms.
"""

TILDE: int
"""
Reference `lib2to3.pgen2.tokenize.TILDE` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'TILDE')` on other platforms.
"""

CIRCUMFLEX: int
"""
Reference `lib2to3.pgen2.tokenize.CIRCUMFLEX` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'CIRCUMFLEX')` on other platforms.
"""

LEFTSHIFT: int
"""
Reference `lib2to3.pgen2.tokenize.LEFTSHIFT` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'LEFTSHIFT')` on other platforms.
"""

RIGHTSHIFT: int
"""
Reference `lib2to3.pgen2.tokenize.RIGHTSHIFT` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'RIGHTSHIFT')` on other platforms.
"""

DOUBLESTAR: int
"""
Reference `lib2to3.pgen2.tokenize.DOUBLESTAR` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'DOUBLESTAR')` on other platforms.
"""

PLUSEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.PLUSEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'PLUSEQUAL')` on other platforms.
"""

MINEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.MINEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'MINEQUAL')` on other platforms.
"""

STAREQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.STAREQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'STAREQUAL')` on other platforms.
"""

SLASHEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.SLASHEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'SLASHEQUAL')` on other platforms.
"""

PERCENTEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.PERCENTEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'PERCENTEQUAL')` on other platforms.
"""

AMPEREQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.AMPEREQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'AMPEREQUAL')` on other platforms.
"""

VBAREQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.VBAREQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'VBAREQUAL')` on other platforms.
"""

CIRCUMFLEXEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.CIRCUMFLEXEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'CIRCUMFLEXEQUAL')` on other platforms.
"""

LEFTSHIFTEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.LEFTSHIFTEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'LEFTSHIFTEQUAL')` on other platforms.
"""

RIGHTSHIFTEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.RIGHTSHIFTEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'RIGHTSHIFTEQUAL')` on other platforms.
"""

DOUBLESTAREQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.DOUBLESTAREQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'DOUBLESTAREQUAL')` on other platforms.
"""

DOUBLESLASH: int
"""
Reference `lib2to3.pgen2.tokenize.DOUBLESLASH` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'DOUBLESLASH')` on other platforms.
"""

DOUBLESLASHEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.DOUBLESLASHEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'DOUBLESLASHEQUAL')` on other platforms.
"""

OP: int
"""
Reference `lib2to3.pgen2.tokenize.OP` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'OP')` on other platforms.
"""

COMMENT: int
"""
Reference `lib2to3.pgen2.tokenize.COMMENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'COMMENT')` on other platforms.
"""

NL: int
"""
Reference `lib2to3.pgen2.tokenize.NL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'NL')` on other platforms.
"""

RARROW: int
"""
Reference `lib2to3.pgen2.tokenize.RARROW` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'RARROW')` on other platforms.
"""

AT: int
"""
Reference `lib2to3.pgen2.tokenize.AT` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'AT')` on other platforms.
"""

ATEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.ATEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'ATEQUAL')` on other platforms.
"""

AWAIT: int
"""
Reference `lib2to3.pgen2.tokenize.AWAIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'AWAIT')` on other platforms.
"""

ASYNC: int
"""
Reference `lib2to3.pgen2.tokenize.ASYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'ASYNC')` on other platforms.
"""

ERRORTOKEN: int
"""
Reference `lib2to3.pgen2.tokenize.ERRORTOKEN` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'ERRORTOKEN')` on other platforms.
"""

COLONEQUAL: int
"""
Reference `lib2to3.pgen2.tokenize.COLONEQUAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'COLONEQUAL')` on other platforms.
"""

N_TOKENS: int
"""
Reference `lib2to3.pgen2.tokenize.N_TOKENS` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'N_TOKENS')` on other platforms.
"""

NT_OFFSET: int
"""
Reference `lib2to3.pgen2.tokenize.NT_OFFSET` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.pgen2.tokenize, 'NT_OFFSET')` on other platforms.
"""

tok_name: dict[int, str]
"""
Access `lib2to3.pgen2.tokenize.tok_name` as a `dict[int, str]` value after importing `lib2to3.pgen2.tokenize`.
"""

def ISTERMINAL(x: int) -> bool:
  """
  Call `lib2to3.pgen2.tokenize.ISTERMINAL(x)`. The annotated result is `bool`.
  """
  ...

def ISNONTERMINAL(x: int) -> bool:
  """
  Call `lib2to3.pgen2.tokenize.ISNONTERMINAL(x)`. The annotated result is `bool`.
  """
  ...

def ISEOF(x: int) -> bool:
  """
  Call `lib2to3.pgen2.tokenize.ISEOF(x)`. The annotated result is `bool`.
  """
  ...
