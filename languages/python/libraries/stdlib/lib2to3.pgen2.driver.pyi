"""
Removed in Python 3.13. Parser driver.
"""

class Driver:
  """
  Represents driver in `lib2to3.pgen2.driver`. Use `parse_tokens`, `parse_stream_raw`, `parse_stream` and `parse_file` to work with an instance.
  """

  grammar: Grammar
  """
  Read `value.grammar` on a `Driver` instance. The annotated type is `Grammar`.
  """

  logger: Logger
  """
  Read `value.logger` on a `Driver` instance. The annotated type is `Logger`.
  """

  convert: _Convert
  """
  Read `value.convert` on a `Driver` instance. The annotated type is `_Convert`.
  """

  def parse_tokens(self, tokens: Iterable[tuple[int, str, tuple[int, int], tuple[int, int], str]], debug: bool=False) -> _NL:
    """
    Parse a series of tokens and return the syntax tree.
    """
    ...

  def parse_stream_raw(self, stream: IO[str], debug: bool=False) -> _NL:
    """
    Parse a stream and return the syntax tree.
    """
    ...

  def parse_stream(self, stream: IO[str], debug: bool=False) -> _NL:
    """
    Parse a stream and return the syntax tree.
    """
    ...

  def parse_file(self, filename: StrPath, encoding: str | None=None, debug: bool=False) -> _NL:
    """
    Parse a file and return the syntax tree.
    """
    ...

  def parse_string(self, text: str, debug: bool=False) -> _NL:
    """
    Parse a string and return the syntax tree.
    """
    ...

def load_grammar(gt: str='Grammar.txt', gp: str | None=None, save: bool=True, force: bool=False, logger: Logger | None=None) -> Grammar:
  """
  Load the grammar (maybe from a pickle).
  """
  ...
