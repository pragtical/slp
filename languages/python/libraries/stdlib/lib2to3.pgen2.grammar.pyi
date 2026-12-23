"""
Removed in Python 3.13. This module defines the data structures used to represent a grammar.
"""

class Grammar:
  """
  Pgen parsing tables conversion class.
  """

  symbol2number: dict[str, int]
  """
  Read `value.symbol2number` on a `Grammar` instance. The annotated type is `dict[str, int]`.
  """

  number2symbol: dict[int, str]
  """
  Read `value.number2symbol` on a `Grammar` instance. The annotated type is `dict[int, str]`.
  """

  states: list[_DFA]
  """
  Read `value.states` on a `Grammar` instance. The annotated type is `list[_DFA]`.
  """

  dfas: dict[int, _DFAS]
  """
  Read `value.dfas` on a `Grammar` instance. The annotated type is `dict[int, _DFAS]`.
  """

  labels: list[_Label]
  """
  Read `value.labels` on a `Grammar` instance. The annotated type is `list[_Label]`.
  """

  keywords: dict[str, int]
  """
  Read `value.keywords` on a `Grammar` instance. The annotated type is `dict[str, int]`.
  """

  tokens: dict[int, int]
  """
  Read `value.tokens` on a `Grammar` instance. The annotated type is `dict[int, int]`.
  """

  symbol2label: dict[str, int]
  """
  Read `value.symbol2label` on a `Grammar` instance. The annotated type is `dict[str, int]`.
  """

  start: int
  """
  Read `value.start` on a `Grammar` instance. The annotated type is `int`.
  """

  def dump(self, filename: StrPath) -> None:
    """
    Dump the grammar tables to a pickle file.
    """
    ...

  def load(self, filename: StrPath) -> None:
    """
    Load the grammar tables from a pickle file.
    """
    ...

  def copy(self) -> Grammar:
    """
    Copy the grammar.
    """
    ...

  def report(self) -> None:
    """
    Dump the grammar tables to standard output, for debugging.
    """
    ...

opmap_raw: str
"""
Access `lib2to3.pgen2.grammar.opmap_raw` as a `str` value after importing `lib2to3.pgen2.grammar`.
"""

opmap: dict[str, str]
"""
Access `lib2to3.pgen2.grammar.opmap` as a `dict[str, str]` value after importing `lib2to3.pgen2.grammar`.
"""
