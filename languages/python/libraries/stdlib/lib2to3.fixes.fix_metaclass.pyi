"""
Removed in Python 3.13. Fixer for __metaclass__ = X -> (metaclass=X) methods.
"""

def has_metaclass(parent) -> Any:
  """
  Fixer for __metaclass__ = X -> (metaclass=X) methods.
  """
  ...

def fixup_parse_tree(cls_node) -> None:
  """
  Fixer for __metaclass__ = X -> (metaclass=X) methods.
  """
  ...

def fixup_simple_stmt(parent, i, stmt_node) -> None:
  """
  Fixer for __metaclass__ = X -> (metaclass=X) methods.
  """
  ...

def remove_trailing_newline(node) -> None:
  """
  Fixer for __metaclass__ = X -> (metaclass=X) methods.
  """
  ...

def find_metas(cls_node) -> Generator[tuple[Base, int, Base]]:
  """
  Fixer for __metaclass__ = X -> (metaclass=X) methods.
  """
  ...

def fixup_indent(suite) -> None:
  """
  Fixer for __metaclass__ = X -> (metaclass=X) methods.
  """
  ...

class FixMetaclass:
  """
  Fixer for __metaclass__ = X -> (metaclass=X) methods.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_metaclass.FixMetaclass.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_metaclass.FixMetaclass.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer for __metaclass__ = X -> (metaclass=X) methods.
    """
    ...
