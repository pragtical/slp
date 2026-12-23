"""
Tokenization help for Python programs.
"""

cookie_re: Pattern[str]
"""
Access `tokenize.cookie_re` as a `Pattern[str]` value after importing `tokenize`.
"""

blank_re: Pattern[bytes]
"""
Access `tokenize.blank_re` as a `Pattern[bytes]` value after importing `tokenize`.
"""

class TokenInfo:
  """
  A `named tuple` describing a token. It has five fields and an additional `exact_type` property.
  """

  exact_type: int
  """
  An integer identifying the specific operator type for
  """

  type: int
  """
  An integer identifying the token type, as defined by the constants in
  """

  string: str
  """
  The token text as a `str`. For `token.STRING` tokens, this includes the quotes, any prefix, and escape sequences, without evaluating them.
  """

  start: _Position
  """
  A 2-tuple `(srow, scol)` of ints specifying the inclusive start position of the token in the source. Rows are numbered from 1 and columns from 0. Columns count Unicode code points; a tab counts as one column, without expanding it to a tab stop.
  """

  end: _Position
  """
  A 2-tuple `(erow, ecol)` of ints specifying the exclusive end position of the token. Rows are numbered from 1 and columns from 0. For a token spanning multiple lines, *erow* is the final row and *ecol* is the column on that row.
  """

  line: str
  """
  A `str` containing the full source line on which the token was found, including surrounding text and the line terminator if present. For a token spanning multiple lines, this can contain several source lines. It is empty for `token.ENCODING` and
  """

class TokenInfo:
  """
  A `named tuple` describing a token. It has five fields and an additional `exact_type` property.
  """

  exact_type: int
  """
  An integer identifying the specific operator type for
  """

  type: int
  """
  An integer identifying the token type, as defined by the constants in
  """

  string: str
  """
  The token text as a `str`. For `token.STRING` tokens, this includes the quotes, any prefix, and escape sequences, without evaluating them.
  """

  start: _Position
  """
  A 2-tuple `(srow, scol)` of ints specifying the inclusive start position of the token in the source. Rows are numbered from 1 and columns from 0. Columns count Unicode code points; a tab counts as one column, without expanding it to a tab stop.
  """

  end: _Position
  """
  A 2-tuple `(erow, ecol)` of ints specifying the exclusive end position of the token. Rows are numbered from 1 and columns from 0. For a token spanning multiple lines, *erow* is the final row and *ecol* is the column on that row.
  """

  line: str
  """
  A `str` containing the full source line on which the token was found, including surrounding text and the line terminator if present. For a token spanning multiple lines, this can contain several source lines. It is empty for `token.ENCODING` and
  """

class TokenError(Exception):
  """
  Raised when either a docstring or expression that may be split over several lines is not completed anywhere in the file, for example.
  """

class StopTokenizing(Exception):
  """
  Extends `Exception` for stop tokenizing. Refer to it as `tokenize.StopTokenizing` in annotations and type checks.
  """

class Untokenizer:
  """
  Represents untokenizer in `tokenize`. Use `add_whitespace`, `add_backslash_continuation`, `untokenize` and `compat` to work with an instance.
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

  encoding: str | None
  """
  Read `value.encoding` on a `Untokenizer` instance. Handle `None` before using the value.
  """

  def add_whitespace(self, start: _Position) -> None:
    """
    Register whitespace for `Untokenizer`.
    """
    ...

  def add_backslash_continuation(self, start: _Position) -> None:
    """
    Add backslash continuation characters if the row has increased without encountering a newline token.
    """
    ...

  def untokenize(self, iterable: Iterable[_Token]) -> str:
    """
    Converts tokens back into Python source code. The *iterable* must return sequences with at least two elements, the token type and the token string. Any additional sequence elements are ignored.
    """
    ...

  def compat(self, token: Sequence[int | str], iterable: Iterable[_Token]) -> None:
    """
    Compat for `Untokenizer`. For a `Untokenizer` instance, call `obj.compat(token, iterable)`.
    """
    ...

  def escape_brackets(self, token: str) -> str:
    """
    Escape brackets for `Untokenizer`. For a `Untokenizer` instance, call `obj.escape_brackets(token)`.
    """
    ...

def untokenize(iterable: Iterable[_Token]) -> str | Any:
  """
  Transform tokens back into Python source code. It returns a bytes object, encoded using the ENCODING token, which is the first token sequence output by tokenize.
  """
  ...

def detect_encoding(readline: Callable[[], bytes | bytearray]) -> tuple[str, Sequence[bytes]]:
  """
  The detect_encoding() function is used to detect the encoding that should be used to decode a Python source file. It requires one argument, readline, in the same way as the tokenize() generator.
  """
  ...

def tokenize(readline: Callable[[], bytes | bytearray]) -> Generator[TokenInfo]:
  """
  The tokenize() generator requires one argument, readline, which must be a callable object which provides the same interface as the readline() method of built-in file objects. Each call to the function should return one line of input as bytes. Alternatively, readline can be a callable function terminating with StopIteration: readline = open(myfile, 'rb').__next__ # Example of alternate readline
  """
  ...

def generate_tokens(readline: Callable[[], str]) -> Generator[TokenInfo]:
  """
  Tokenize a source reading Python code as unicode strings.
  """
  ...

def open(filename: FileDescriptorOrPath) -> TextIO:
  """
  Open a file in read only mode using the encoding detected by detect_encoding().
  """
  ...

def group(*choices: str) -> str:
  """
  Returns `'(' + '|'.join(choices) + ')'`.
  """
  ...

def any(*choices: str) -> str:
  """
  Returns `group(*choices) + '*'`.
  """
  ...

def maybe(*choices: str) -> str:
  """
  Returns `group(*choices) + '?'`.
  """
  ...

Whitespace: str
"""
Access `tokenize.Whitespace` as a `str` value after importing `tokenize`.
"""

Comment: str
"""
Access `tokenize.Comment` as a `str` value after importing `tokenize`.
"""

Ignore: str
"""
Access `tokenize.Ignore` as a `str` value after importing `tokenize`.
"""

Name: str
"""
Access `tokenize.Name` as a `str` value after importing `tokenize`.
"""

Hexnumber: str
"""
Access `tokenize.Hexnumber` as a `str` value after importing `tokenize`.
"""

Binnumber: str
"""
Access `tokenize.Binnumber` as a `str` value after importing `tokenize`.
"""

Octnumber: str
"""
Access `tokenize.Octnumber` as a `str` value after importing `tokenize`.
"""

Decnumber: str
"""
Access `tokenize.Decnumber` as a `str` value after importing `tokenize`.
"""

Intnumber: str
"""
Access `tokenize.Intnumber` as a `str` value after importing `tokenize`.
"""

Exponent: str
"""
Access `tokenize.Exponent` as a `str` value after importing `tokenize`.
"""

Pointfloat: str
"""
Access `tokenize.Pointfloat` as a `str` value after importing `tokenize`.
"""

Expfloat: str
"""
Access `tokenize.Expfloat` as a `str` value after importing `tokenize`.
"""

Floatnumber: str
"""
Access `tokenize.Floatnumber` as a `str` value after importing `tokenize`.
"""

Imagnumber: str
"""
Access `tokenize.Imagnumber` as a `str` value after importing `tokenize`.
"""

Number: str
"""
Access `tokenize.Number` as a `str` value after importing `tokenize`.
"""

StringPrefix: str
"""
Access `tokenize.StringPrefix` as a `str` value after importing `tokenize`.
"""

Single: str
"""
Access `tokenize.Single` as a `str` value after importing `tokenize`.
"""

Double: str
"""
Access `tokenize.Double` as a `str` value after importing `tokenize`.
"""

Single3: str
"""
Access `tokenize.Single3` as a `str` value after importing `tokenize`.
"""

Double3: str
"""
Access `tokenize.Double3` as a `str` value after importing `tokenize`.
"""

Triple: str
"""
Access `tokenize.Triple` as a `str` value after importing `tokenize`.
"""

String: str
"""
Access `tokenize.String` as a `str` value after importing `tokenize`.
"""

Special: str
"""
Access `tokenize.Special` as a `str` value after importing `tokenize`.
"""

Funny: str
"""
Access `tokenize.Funny` as a `str` value after importing `tokenize`.
"""

PlainToken: str
"""
Access `tokenize.PlainToken` as a `str` value after importing `tokenize`.
"""

Token: str
"""
Access `tokenize.Token` as a `str` value after importing `tokenize`.
"""

ContStr: str
"""
Access `tokenize.ContStr` as a `str` value after importing `tokenize`.
"""

PseudoExtras: str
"""
Access `tokenize.PseudoExtras` as a `str` value after importing `tokenize`.
"""

PseudoToken: str
"""
Access `tokenize.PseudoToken` as a `str` value after importing `tokenize`.
"""

endpats: dict[str, str]
"""
Access `tokenize.endpats` as a `dict[str, str]` value after importing `tokenize`.
"""

single_quoted: set[str]
"""
Access `tokenize.single_quoted` as a `set[str]` value after importing `tokenize`.
"""

triple_quoted: set[str]
"""
Access `tokenize.triple_quoted` as a `set[str]` value after importing `tokenize`.
"""

tabsize: int
"""
Declared as `tabsize = 8`.
"""

ENDMARKER: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

NAME: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

NUMBER: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

STRING: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

NEWLINE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

INDENT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DEDENT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LPAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RPAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LSQB: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RSQB: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

COLON: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

COMMA: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

SEMI: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

PLUS: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

MINUS: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

STAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

SLASH: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

VBAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

AMPER: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LESS: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

GREATER: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

EQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

PERCENT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LBRACE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RBRACE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

EQEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

NOTEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LESSEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

GREATEREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

TILDE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

CIRCUMFLEX: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LEFTSHIFT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RIGHTSHIFT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOUBLESTAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

PLUSEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

MINEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

STAREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

SLASHEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

PERCENTEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

AMPEREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

VBAREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

CIRCUMFLEXEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LEFTSHIFTEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RIGHTSHIFTEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOUBLESTAREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOUBLESLASH: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOUBLESLASHEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

AT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RARROW: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

ELLIPSIS: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

ATEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

AWAIT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

ASYNC: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

OP: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

ERRORTOKEN: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

N_TOKENS: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

NT_OFFSET: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

tok_name: dict[int, str]
"""
Access `tokenize.tok_name` as a `dict[int, str]` value after importing `tokenize`.
"""

COMMENT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

NL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

ENCODING: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

TYPE_COMMENT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

TYPE_IGNORE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

COLONEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

EXACT_TOKEN_TYPES: dict[str, int]
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

SOFT_KEYWORD: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

EXCLAMATION: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

FSTRING_END: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

FSTRING_MIDDLE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

FSTRING_START: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

TSTRING_START: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

TSTRING_MIDDLE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

TSTRING_END: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

def ISTERMINAL(x: int) -> bool:
  """
  Call `tokenize.ISTERMINAL(x)`. The annotated result is `bool`.
  """
  ...

def ISNONTERMINAL(x: int) -> bool:
  """
  Call `tokenize.ISNONTERMINAL(x)`. The annotated result is `bool`.
  """
  ...

def ISEOF(x: int) -> bool:
  """
  Call `tokenize.ISEOF(x)`. The annotated result is `bool`.
  """
  ...
