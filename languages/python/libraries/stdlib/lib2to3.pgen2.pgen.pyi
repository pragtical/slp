"""
Removed in Python 3.13. Import `lib2to3.pgen2.pgen` for pgen support. Its public interface includes `PgenGrammar`, `ParserGenerator`, `NFAState` and `DFAState`.
"""

class PgenGrammar:
  """
  Represents pgen grammar in `lib2to3.pgen2.pgen`. Pass to `pgen.ParserGenerator.make_first()` and `pgen.ParserGenerator.make_label()`.
  """

class ParserGenerator:
  """
  Represents parser generator in `lib2to3.pgen2.pgen`. Use `make_grammar`, `make_first`, `make_label` and `addfirstsets` to work with an instance.
  """

  filename: StrPath
  """
  Read `value.filename` on a `ParserGenerator` instance. The annotated type is `StrPath`.
  """

  stream: IO[str]
  """
  Read `value.stream` on a `ParserGenerator` instance. The annotated type is `IO[str]`.
  """

  generator: Iterator[_TokenInfo]
  """
  Read `value.generator` on a `ParserGenerator` instance. The annotated type is `Iterator[_TokenInfo]`.
  """

  first: dict[str, dict[str, int]]
  """
  Read `value.first` on a `ParserGenerator` instance. The annotated type is `dict[str, dict[str, int]]`.
  """

  def make_grammar(self) -> PgenGrammar:
    """
    Create grammar for `ParserGenerator`.
    """
    ...

  def make_first(self, c: PgenGrammar, name: str) -> dict[int, int]:
    """
    Create first for `ParserGenerator`.
    """
    ...

  def make_label(self, c: PgenGrammar, label: str) -> int:
    """
    Create label for `ParserGenerator`.
    """
    ...

  def addfirstsets(self) -> None:
    """
    Addfirstsets using `ParserGenerator`. Use `pgen.ParserGenerator.addfirstsets` from `lib2to3.pgen2.pgen`.
    """
    ...

  def calcfirst(self, name: str) -> None:
    """
    Calcfirst for `ParserGenerator`. For a `ParserGenerator` instance, call `obj.calcfirst(name)`.
    """
    ...

  def parse(self) -> tuple[dict[str, list[DFAState]], str]:
    """
    Process input using the syntax recognized by `ParserGenerator`.
    """
    ...

  def make_dfa(self, start: NFAState, finish: NFAState) -> list[DFAState]:
    """
    Create dfa for `ParserGenerator`.
    """
    ...

  def dump_nfa(self, name: str, start: NFAState, finish: NFAState) -> list[DFAState]:
    """
    Serialize nfa for `ParserGenerator`.
    """
    ...

  def dump_dfa(self, name: str, dfa: Iterable[DFAState]) -> None:
    """
    Serialize dfa for `ParserGenerator`.
    """
    ...

  def simplify_dfa(self, dfa: list[DFAState]) -> None:
    """
    Simplify dfa for `ParserGenerator`. For a `ParserGenerator` instance, call `obj.simplify_dfa(dfa)`.
    """
    ...

  def parse_rhs(self) -> tuple[NFAState, NFAState]:
    """
    Parse rhs for `ParserGenerator`.
    """
    ...

  def parse_alt(self) -> tuple[NFAState, NFAState]:
    """
    Parse alt for `ParserGenerator`.
    """
    ...

  def parse_item(self) -> tuple[NFAState, NFAState]:
    """
    Parse item for `ParserGenerator`.
    """
    ...

  def parse_atom(self) -> tuple[NFAState, NFAState]:
    """
    Parse atom for `ParserGenerator`.
    """
    ...

  def expect(self, type: int, value: str | None=None) -> str:
    """
    Expect for `ParserGenerator`. For a `ParserGenerator` instance, call `obj.expect(type, value)`.
    """
    ...

  def gettoken(self) -> None:
    """
    Gettoken using `ParserGenerator`. Use `pgen.ParserGenerator.gettoken` from `lib2to3.pgen2.pgen`.
    """
    ...

  def raise_error(self, msg: object) -> NoReturn:
    """
    Raise error for `ParserGenerator`. For a `ParserGenerator` instance, call `obj.raise_error(msg)`.
    """
    ...

  def raise_error(self, msg: str, *args: object) -> NoReturn:
    """
    Raise error using `ParserGenerator`. The result is returned as `NoReturn`.
    """
    ...

class NFAState:
  """
  Represents nfa state in `lib2to3.pgen2.pgen`. Pass to `pgen.ParserGenerator.make_dfa()` and `pgen.ParserGenerator.dump_nfa()`.
  """

  arcs: list[tuple[str | None, NFAState]]
  """
  Read `value.arcs` on a `NFAState` instance. Handle `None` before using the value.
  """

  def addarc(self, next: NFAState, label: str | None=None) -> None:
    """
    Addarc for `NFAState`. For a `NFAState` instance, call `obj.addarc(next, label)`.
    """
    ...

class DFAState:
  """
  Represents dfa state in `lib2to3.pgen2.pgen`. Pass to `pgen.ParserGenerator.dump_dfa()` and `pgen.ParserGenerator.simplify_dfa()`.
  """

  nfaset: dict[NFAState, Incomplete]
  """
  Read `value.nfaset` on a `DFAState` instance. The annotated type is `dict[NFAState, Incomplete]`.
  """

  isfinal: bool
  """
  Read `value.isfinal` on a `DFAState` instance. The annotated type is `bool`.
  """

  arcs: dict[str, DFAState]
  """
  Read `value.arcs` on a `DFAState` instance. The annotated type is `dict[str, DFAState]`.
  """

  def addarc(self, next: DFAState, label: str) -> None:
    """
    Addarc for `DFAState`. For a `DFAState` instance, call `obj.addarc(next, label)`.
    """
    ...

  def unifystate(self, old: DFAState, new: DFAState) -> None:
    """
    Unifystate for `DFAState`. For a `DFAState` instance, call `obj.unifystate(old, new)`.
    """
    ...

def generate_grammar(filename: StrPath='Grammar.txt') -> PgenGrammar:
  """
  Generate grammar for `pgen`. For a `pgen` instance, call `obj.generate_grammar(filename)`.
  """
  ...
