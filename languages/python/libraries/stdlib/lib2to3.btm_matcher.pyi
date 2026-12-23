"""
Removed in Python 3.13. A bottom-up tree matching algorithm implementation meant to speed up 2to3's matching process. After the tree patterns are reduced to their rarest linear path, a linear Aho-Corasick automaton is created. The linear automaton traverses the linear paths from the leaves to the root of the AST and returns a set of nodes for further matching. This reduces significantly the number of candidate nodes.
"""

class BMNode:
  """
  Class for a node of the Aho-Corasick automaton used in matching
  """

  count: Incomplete
  """
  Read `value.count` on a `BMNode` instance. The annotated type is `Incomplete`.
  """

  transition_table: Incomplete
  """
  Read `value.transition_table` on a `BMNode` instance. The annotated type is `Incomplete`.
  """

  fixers: Incomplete
  """
  Read `value.fixers` on a `BMNode` instance. The annotated type is `Incomplete`.
  """

  id: Incomplete
  """
  Read `value.id` on a `BMNode` instance. The annotated type is `Incomplete`.
  """

  content: str
  """
  Read `value.content` on a `BMNode` instance. The annotated type is `str`.
  """

class BottomMatcher:
  """
  The main matcher class. After instantiating the patterns should be added using the add_fixer method
  """

  match: Incomplete
  """
  Read `value.match` on a `BottomMatcher` instance. The annotated type is `Incomplete`.
  """

  root: Incomplete
  """
  Read `value.root` on a `BottomMatcher` instance. The annotated type is `Incomplete`.
  """

  nodes: Incomplete
  """
  Read `value.nodes` on a `BottomMatcher` instance. The annotated type is `Incomplete`.
  """

  fixers: Incomplete
  """
  Read `value.fixers` on a `BottomMatcher` instance. The annotated type is `Incomplete`.
  """

  logger: Incomplete
  """
  Read `value.logger` on a `BottomMatcher` instance. The annotated type is `Incomplete`.
  """

  def add_fixer(self, fixer: BaseFix) -> None:
    """
    Reduces a fixer's pattern tree to a linear path and adds it to the matcher(a common Aho-Corasick automaton). The fixer is appended on the matching states and called when they are reached
    """
    ...

  def add(self, pattern: SupportsGetItem[int | slice, Incomplete] | None, start: BMNode) -> list[BMNode]:
    """
    Recursively adds a linear pattern to the AC automaton
    """
    ...

  def run(self, leaves: Iterable[Leaf]) -> defaultdict[BaseFix, list[Node | Leaf]]:
    """
    The main interface with the bottom matcher. The tree is traversed from the bottom using the constructed automaton. Nodes are only checked once as the tree is retraversed. When the automaton fails, we give it one more shot(in case the above tree matches as a whole with the rejected leaf), then we break for the next leaf. There is the special case of multiple arguments(see code comments) where we recheck the nodes
    """
    ...

  def print_ac(self) -> None:
    """
    Prints a graphviz diagram of the BM automaton(for debugging)
    """
    ...

def type_repr(type_num: int) -> str | int:
  """
  Type repr for `btm_matcher`. For a `btm_matcher` instance, call `obj.type_repr(type_num)`.
  """
  ...
