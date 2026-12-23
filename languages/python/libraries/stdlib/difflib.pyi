"""
Module difflib -- helpers for computing deltas between objects.
"""

class Match(NamedTuple):
  """
  Extends `NamedTuple` for match. Pass to `difflib.IS_LINE_JUNK()`.
  """

  a: int
  """
  Read `value.a` on a `Match` instance. The annotated type is `int`.
  """

  b: int
  """
  Read `value.b` on a `Match` instance. The annotated type is `int`.
  """

  size: int
  """
  Read `value.size` on a `Match` instance. The annotated type is `int`.
  """

class SequenceMatcher:
  """
  SequenceMatcher is a flexible class for comparing pairs of sequences of any type, so long as the sequence elements are hashable. The basic algorithm predates, and is a little fancier than, an algorithm published in the late 1980's by Ratcliff and Obershelp under the hyperbolic name "gestalt pattern matching".
  """

  def set_seqs(self, a: Sequence[_T], b: Sequence[_T]) -> None:
    """
    Set the two sequences to be compared.
    """
    ...

  def set_seq1(self, a: Sequence[_T]) -> None:
    """
    Set the first sequence to be compared.
    """
    ...

  def set_seq2(self, b: Sequence[_T]) -> None:
    """
    Set the second sequence to be compared.
    """
    ...

  def find_longest_match(self, alo: int=0, ahi: int | None=None, blo: int=0, bhi: int | None=None) -> Match:
    """
    Find longest matching block in a[alo:ahi] and b[blo:bhi].
    """
    ...

  def get_matching_blocks(self) -> list[Match]:
    """
    Return list of triples describing matching subsequences.
    """
    ...

  def get_opcodes(self) -> list[tuple[Literal['replace', 'delete', 'insert', 'equal'], int, int, int, int]]:
    """
    Return list of 5-tuples describing how to turn a into b.
    """
    ...

  def get_grouped_opcodes(self, n: int=3) -> Iterable[list[tuple[str, int, int, int, int]]]:
    """
    Isolate change clusters by eliminating ranges with no changes.
    """
    ...

  def ratio(self) -> float:
    """
    Return a measure of the sequences' similarity (float in [0,1]).
    """
    ...

  def quick_ratio(self) -> float:
    """
    Return an upper bound on ratio() relatively quickly.
    """
    ...

  def real_quick_ratio(self) -> float:
    """
    Return an upper bound on ratio() very quickly.
    """
    ...

def get_close_matches(word: AnyStr, possibilities: Iterable[AnyStr], n: int=3, cutoff: float=0.6) -> list[AnyStr]:
  """
  Use SequenceMatcher to return list of the best "good enough" matches.
  """
  ...

def get_close_matches(word: Sequence[_T], possibilities: Iterable[Sequence[_T]], n: int=3, cutoff: float=0.6) -> list[Sequence[_T]]:
  """
  Use SequenceMatcher to return list of the best "good enough" matches.
  """
  ...

class Differ:
  """
  Differ is a class for comparing sequences of lines of text, and producing human-readable differences or deltas. Differ uses SequenceMatcher both to compare sequences of lines, and to compare sequences of characters within similar (near-matching) lines.
  """

  def compare(self, a: Sequence[str], b: Sequence[str]) -> Iterator[str]:
    """
    Compare two sequences of lines; generate the resulting delta.
    """
    ...

def IS_LINE_JUNK(line: str, pat: Callable[[str], re.Match[str] | None] | None=None) -> bool:
  """
  Return True for ignorable line: if `line` is blank or contains a single '#'.
  """
  ...

def IS_LINE_JUNK(line: str, pat: Callable[[str], re.Match[str] | None]=...) -> bool:
  """
  Return True for ignorable line: if `line` is blank or contains a single '#'.
  """
  ...

def IS_CHARACTER_JUNK(ch: str, ws: str=' \t') -> bool:
  """
  Return True for ignorable character: iff `ch` is a space or tab.
  """
  ...

def unified_diff(a: Sequence[str], b: Sequence[str], fromfile: str='', tofile: str='', fromfiledate: str='', tofiledate: str='', n: int=3, lineterm: str='\n', *, color: bool=False) -> Iterator[str]:
  """
  Compare two sequences of lines; generate the delta as a unified diff.
  """
  ...

def unified_diff(a: Sequence[str], b: Sequence[str], fromfile: str='', tofile: str='', fromfiledate: str='', tofiledate: str='', n: int=3, lineterm: str='\n') -> Iterator[str]:
  """
  Compare two sequences of lines; generate the delta as a unified diff.
  """
  ...

def context_diff(a: Sequence[str], b: Sequence[str], fromfile: str='', tofile: str='', fromfiledate: str='', tofiledate: str='', n: int=3, lineterm: str='\n') -> Iterator[str]:
  """
  Compare two sequences of lines; generate the delta as a context diff.
  """
  ...

def ndiff(a: Sequence[str], b: Sequence[str], linejunk: Callable[[str], bool] | None=None, charjunk: Callable[[str], bool] | None=...) -> Iterator[str]:
  """
  Compare `a` and `b` (lists of strings); return a `Differ`-style delta.
  """
  ...

class HtmlDiff:
  """
  For producing HTML side by side comparison with change highlights.
  """

  def make_file(self, fromlines: Sequence[str], tolines: Sequence[str], fromdesc: str='', todesc: str='', context: bool=False, numlines: int=5, *, charset: str='utf-8') -> str:
    """
    Returns HTML file of side by side comparison with change highlights
    """
    ...

  def make_table(self, fromlines: Sequence[str], tolines: Sequence[str], fromdesc: str='', todesc: str='', context: bool=False, numlines: int=5) -> str:
    """
    Returns HTML table of side by side comparison with change highlights
    """
    ...

def restore(delta: Iterable[str], which: int) -> Iterator[str]:
  """
  Generate one of the two sequences that generated a delta.
  """
  ...

def diff_bytes(dfunc: Callable[[Sequence[str], Sequence[str], str, str, str, str, int, str], Iterator[str]], a: Iterable[bytes | bytearray], b: Iterable[bytes | bytearray], fromfile: bytes | bytearray=b'', tofile: bytes | bytearray=b'', fromfiledate: bytes | bytearray=b'', tofiledate: bytes | bytearray=b'', n: int=3, lineterm: bytes | bytearray=b'\n') -> Iterator[bytes]:
  """
  Compare `a` and `b`, two sequences of lines represented as bytes rather than str. This is a wrapper for `dfunc`, which is typically either unified_diff() or context_diff(). Inputs are losslessly converted to strings so that `dfunc` only has to worry about strings, and encoded back to bytes on return. This is necessary to compare files with unknown or inconsistent encoding.
  """
  ...
