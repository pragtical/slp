"""
Removed in Python 3.13. Fixer for function definitions with tuple parameters.
"""

def is_docstring(stmt) -> Any:
  """
  Fixer for function definitions with tuple parameters.
  """
  ...

class FixTupleParams:
  """
  Fixer for function definitions with tuple parameters.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_tuple_params.FixTupleParams.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_tuple_params.FixTupleParams.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for function definitions with tuple parameters.
    """
    ...

  def transform_lambda(self, node, results) -> None:
    """
    Fixer for function definitions with tuple parameters.
    """
    ...

def simplify_args(node) -> Any:
  """
  Fixer for function definitions with tuple parameters.
  """
  ...

def find_params(node) -> Any:
  """
  Fixer for function definitions with tuple parameters.
  """
  ...

def map_to_index(param_list, prefix=[], d=None) -> Any:
  """
  Fixer for function definitions with tuple parameters.
  """
  ...

def tuple_name(param_list) -> Any:
  """
  Fixer for function definitions with tuple parameters.
  """
  ...
