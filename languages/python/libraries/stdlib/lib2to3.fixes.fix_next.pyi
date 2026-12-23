"""
Removed in Python 3.13. Fixer for it.next() -> next(it), per PEP 3114.
"""

bind_warning: str
"""
Access `lib2to3.fixes.fix_next.bind_warning` as a `str` value after importing `lib2to3.fixes.fix_next`.
"""

class FixNext:
  """
  Fixer for it.next() -> next(it), per PEP 3114.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_next.FixNext.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_next.FixNext.PATTERN`.
  """

  order: ClassVar[Literal['pre']]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_next.FixNext.order`.
  """

  shadowed_next: bool
  """
  Read `value.shadowed_next` on a `FixNext` instance. The annotated type is `bool`.
  """

  def start_tree(self, tree: Node, filename: StrPath) -> None:
    """
    Fixer for it.next() -> next(it), per PEP 3114.
    """
    ...

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer for it.next() -> next(it), per PEP 3114.
    """
    ...

def is_assign_target(node) -> Any:
  """
  Fixer for it.next() -> next(it), per PEP 3114.
  """
  ...

def find_assign(node) -> Any:
  """
  Fixer for it.next() -> next(it), per PEP 3114.
  """
  ...

def is_subtree(root, node) -> Any:
  """
  Fixer for it.next() -> next(it), per PEP 3114.
  """
  ...
