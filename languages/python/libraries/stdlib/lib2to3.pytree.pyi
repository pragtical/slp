"""
Removed in Python 3.13. Python parse tree definitions.
"""

HUGE: Any
"""
Declared as `HUGE = 0x7FFFFFFF`. Use the symbolic name because values can differ between platforms or releases.
"""

def type_repr(type_num: int) -> str | int:
  """
  Type repr for `pytree`. For a `pytree` instance, call `obj.type_repr(type_num)`.
  """
  ...

class Base:
  """
  Abstract base class for Node and Leaf.
  """

  type: int
  """
  Read `value.type` on a `Base` instance. The annotated type is `int`.
  """

  parent: Node | None
  """
  Read `value.parent` on a `Base` instance. Handle `None` before using the value.
  """

  prefix: str
  """
  Read `value.prefix` on a `Base` instance. The annotated type is `str`.
  """

  children: list[_NL]
  """
  Read `value.children` on a `Base` instance. The annotated type is `list[_NL]`.
  """

  was_changed: bool
  """
  Read `value.was_changed` on a `Base` instance. The annotated type is `bool`.
  """

  was_checked: bool
  """
  Read `value.was_checked` on a `Base` instance. The annotated type is `bool`.
  """

  def clone(self) -> Base:
    """
    Return a cloned (deep) copy of self.
    """
    ...

  def post_order(self) -> Iterator[Self]:
    """
    Return a post-order iterator for the tree.
    """
    ...

  def pre_order(self) -> Iterator[Self]:
    """
    Return a pre-order iterator for the tree.
    """
    ...

  def replace(self, new: _NL | list[_NL]) -> None:
    """
    Replace this node with a new one in the parent.
    """
    ...

  def get_lineno(self) -> int:
    """
    Return the line number which generated the invocant node.
    """
    ...

  def changed(self) -> None:
    """
    Changed using `Base`. Use `pytree.Base.changed` from `lib2to3.pytree`.
    """
    ...

  def remove(self) -> int | None:
    """
    Remove the node from the tree. Returns the position of the node in its parent's children before it was removed.
    """
    ...

  next_sibling: _NL | None
  """
  The node immediately following the invocant in their parent's children list. If the invocant does not have a next sibling, it is None
  """

  prev_sibling: _NL | None
  """
  The node immediately preceding the invocant in their parent's children list. If the invocant does not have a previous sibling, it is None.
  """

  def leaves(self) -> Iterator[Leaf]:
    """
    Leaves using `Base`. The result is returned as `Iterator[Leaf]`.
    """
    ...

  def depth(self) -> int:
    """
    Depth using `Base`. The result is returned as `int`.
    """
    ...

  def get_suffix(self) -> str:
    """
    Return the string immediately following the invocant node. This is effectively equivalent to node.next_sibling.prefix
    """
    ...

class Node(Base):
  """
  Concrete implementation for interior nodes.
  """

  fixers_applied: MutableSequence[BaseFix] | None
  """
  Read `value.fixers_applied` on a `Node` instance. Handle `None` before using the value.
  """

  future_features: frozenset[Incomplete]
  """
  Read `value.future_features` on a `Node` instance. The annotated type is `frozenset[Incomplete]`.
  """

  used_names: set[str]
  """
  Read `value.used_names` on a `Node` instance. The annotated type is `set[str]`.
  """

  def clone(self) -> Node:
    """
    Return a cloned (deep) copy of self.
    """
    ...

  def post_order(self) -> Iterator[Self]:
    """
    Return a post-order iterator for the tree.
    """
    ...

  def pre_order(self) -> Iterator[Self]:
    """
    Return a pre-order iterator for the tree.
    """
    ...

  def set_child(self, i: int, child: _NL) -> None:
    """
    Equivalent to 'node.children[i] = child'. This method also sets the child's parent attribute appropriately.
    """
    ...

  def insert_child(self, i: int, child: _NL) -> None:
    """
    Equivalent to 'node.children.insert(i, child)'. This method also sets the child's parent attribute appropriately.
    """
    ...

  def append_child(self, child: _NL) -> None:
    """
    Equivalent to 'node.children.append(child)'. This method also sets the child's parent attribute appropriately.
    """
    ...

class Leaf(Base):
  """
  Concrete implementation for leaf nodes.
  """

  lineno: int
  """
  Read `value.lineno` on a `Leaf` instance. The annotated type is `int`.
  """

  column: int
  """
  Read `value.column` on a `Leaf` instance. The annotated type is `int`.
  """

  value: str
  """
  Read `value.value` on a `Leaf` instance. The annotated type is `str`.
  """

  fixers_applied: MutableSequence[BaseFix]
  """
  Read `value.fixers_applied` on a `Leaf` instance. The annotated type is `MutableSequence[BaseFix]`.
  """

  def clone(self) -> Leaf:
    """
    Return a cloned (deep) copy of self.
    """
    ...

  def post_order(self) -> Iterator[Self]:
    """
    Return a post-order iterator for the tree.
    """
    ...

  def pre_order(self) -> Iterator[Self]:
    """
    Return a pre-order iterator for the tree.
    """
    ...

def convert(gr: Grammar, raw_node: _RawNode) -> _NL:
  """
  Convert raw node information to a Node or Leaf instance.
  """
  ...

class BasePattern:
  """
  A pattern is a tree matching pattern.
  """

  type: int
  """
  Read `value.type` on a `BasePattern` instance. The annotated type is `int`.
  """

  content: str | None
  """
  Read `value.content` on a `BasePattern` instance. Handle `None` before using the value.
  """

  name: str | None
  """
  Read `value.name` on a `BasePattern` instance. Handle `None` before using the value.
  """

  def optimize(self) -> BasePattern:
    """
    A subclass can define this as a hook for optimizations.
    """
    ...

  def match(self, node: _NL, results: _Results | None=None) -> bool:
    """
    Does this pattern exactly match a node?
    """
    ...

  def match_seq(self, nodes: SupportsLenAndGetItem[_NL], results: _Results | None=None) -> bool:
    """
    Does this pattern exactly match a sequence of nodes?
    """
    ...

  def generate_matches(self, nodes: SupportsGetItem[int, _NL]) -> Iterator[tuple[int, _Results]]:
    """
    Generator yielding all matches for this pattern.
    """
    ...

class LeafPattern(BasePattern):
  """
  Extends `BasePattern` for leaf pattern. Refer to it as `lib2to3.pytree.LeafPattern` in annotations and type checks.
  """

class NodePattern(BasePattern):
  """
  Extends `BasePattern` for node pattern. Refer to it as `lib2to3.pytree.NodePattern` in annotations and type checks.
  """

  wildcards: bool
  """
  Read `value.wildcards` on a `NodePattern` instance. The annotated type is `bool`.
  """

class WildcardPattern(BasePattern):
  """
  A wildcard pattern can match zero or more nodes.
  """

  min: int
  """
  Read `value.min` on a `WildcardPattern` instance. The annotated type is `int`.
  """

  max: int
  """
  Read `value.max` on a `WildcardPattern` instance. The annotated type is `int`.
  """

class NegatedPattern(BasePattern):
  """
  Extends `BasePattern` for negated pattern. Refer to it as `lib2to3.pytree.NegatedPattern` in annotations and type checks.
  """

def generate_matches(patterns: SupportsGetItem[int | slice, BasePattern] | None, nodes: SupportsGetItem[int | slice, _NL]) -> Iterator[tuple[int, _Results]]:
  """
  Generator yielding matches for a sequence of patterns and nodes.
  """
  ...
