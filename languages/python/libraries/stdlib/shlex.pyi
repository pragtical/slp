"""
A lexical analyzer class for simple shell-like syntaxes.
"""

def split(s: str | _ShlexInstream, comments: bool=False, posix: bool=True) -> list[str]:
  """
  Split the string *s* using shell-like syntax.
  """
  ...

def split(s: str | _ShlexInstream, comments: bool=False, posix: bool=True) -> list[str]:
  """
  Split the string *s* using shell-like syntax.
  """
  ...

def split(s: None, comments: bool=False, posix: bool=True) -> list[str]:
  """
  Split the string *s* using shell-like syntax.
  """
  ...

def join(split_command: Iterable[str]) -> str:
  """
  Return a shell-escaped string from *split_command*.
  """
  ...

def quote(s: str) -> str:
  """
  Return a shell-escaped version of the string *s*.
  """
  ...

class shlex:
  """
  A lexical analyzer class for simple shell-like syntaxes.
  """

  commenters: str
  """
  Read `value.commenters` on a `shlex` instance. The annotated type is `str`.
  """

  wordchars: str
  """
  Read `value.wordchars` on a `shlex` instance. The annotated type is `str`.
  """

  whitespace: str
  """
  Read `value.whitespace` on a `shlex` instance. The annotated type is `str`.
  """

  escape: str
  """
  Read `value.escape` on a `shlex` instance. The annotated type is `str`.
  """

  quotes: str
  """
  Read `value.quotes` on a `shlex` instance. The annotated type is `str`.
  """

  escapedquotes: str
  """
  Read `value.escapedquotes` on a `shlex` instance. The annotated type is `str`.
  """

  whitespace_split: bool
  """
  Read `value.whitespace_split` on a `shlex` instance. The annotated type is `bool`.
  """

  infile: str | None
  """
  Read `value.infile` on a `shlex` instance. Handle `None` before using the value.
  """

  instream: _ShlexInstream
  """
  Read `value.instream` on a `shlex` instance. The annotated type is `_ShlexInstream`.
  """

  source: str
  """
  Read `value.source` on a `shlex` instance. The annotated type is `str`.
  """

  debug: int
  """
  Read `value.debug` on a `shlex` instance. The annotated type is `int`.
  """

  lineno: int
  """
  Read `value.lineno` on a `shlex` instance. The annotated type is `int`.
  """

  token: str
  """
  Read `value.token` on a `shlex` instance. The annotated type is `str`.
  """

  filestack: deque[tuple[str | None, _ShlexInstream, int]]
  """
  Read `value.filestack` on a `shlex` instance. Handle `None` before using the value.
  """

  eof: str | None
  """
  Read `value.eof` on a `shlex` instance. Handle `None` before using the value.
  """

  punctuation_chars: str
  """
  Returns `self._punctuation_chars`.
  """

  def get_token(self) -> str | None:
    """
    Get a token from the input stream (or from stack if it's nonempty)
    """
    ...

  def push_token(self, tok: str) -> None:
    """
    Push a token onto the stack popped by the get_token method
    """
    ...

  def read_token(self) -> str | None:
    """
    Read a raw token. Ignore the pushback stack, and do not interpret source requests. (This is not ordinarily a useful entry point, and is documented here only for the sake of completeness.)
    """
    ...

  def sourcehook(self, newfile: str) -> tuple[str, TextIOWrapper] | None:
    """
    Hook called on a filename to be sourced.
    """
    ...

  def push_source(self, newstream: str | _ShlexInstream, newfile: str | None=None) -> None:
    """
    Push an input source onto the lexer's input source stack.
    """
    ...

  def pop_source(self) -> None:
    """
    Pop the input source stack.
    """
    ...

  def error_leader(self, infile: str | None=None, lineno: int | None=None) -> str:
    """
    Emit a C-compiler-like, Emacs-friendly error-message leader.
    """
    ...
