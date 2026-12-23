"""
Support to pretty-print lists, tuples, & dictionaries recursively.
"""

def pformat(object: object, indent: int=1, width: int=80, depth: int | None=None, *, compact: bool=False, expand: bool=False, sort_dicts: bool=True, underscore_numbers: bool=False) -> str:
  """
  Format a Python object into a pretty-printed representation.
  """
  ...

def pformat(object: object, indent: int=1, width: int=80, depth: int | None=None, *, compact: bool=False, sort_dicts: bool=True, underscore_numbers: bool=False) -> str:
  """
  Format a Python object into a pretty-printed representation.
  """
  ...

def pp(object: object, stream: IO[str] | None=None, indent: int=1, width: int=80, depth: int | None=None, *, compact: bool=False, expand: bool=False, sort_dicts: bool=False, underscore_numbers: bool=False) -> None:
  """
  Pretty-print a Python object
  """
  ...

def pp(object: object, stream: IO[str] | None=None, indent: int=1, width: int=80, depth: int | None=None, *, compact: bool=False, sort_dicts: bool=False, underscore_numbers: bool=False) -> None:
  """
  Pretty-print a Python object
  """
  ...

def pprint(object: object, stream: IO[str] | None=None, indent: int=1, width: int=80, depth: int | None=None, *, compact: bool=False, expand: bool=False, sort_dicts: bool=True, underscore_numbers: bool=False) -> None:
  """
  Pretty-print a Python object to a stream [default is sys.stdout].
  """
  ...

def pprint(object: object, stream: IO[str] | None=None, indent: int=1, width: int=80, depth: int | None=None, *, compact: bool=False, sort_dicts: bool=True, underscore_numbers: bool=False) -> None:
  """
  Pretty-print a Python object to a stream [default is sys.stdout].
  """
  ...

def isreadable(object: object) -> bool:
  """
  Determine if saferepr(object) is readable by eval().
  """
  ...

def isrecursive(object: object) -> bool:
  """
  Determine if object requires a recursive representation.
  """
  ...

def saferepr(object: object) -> str:
  """
  Version of repr() which can handle recursive data structures.
  """
  ...

class PrettyPrinter:
  """
  Construct a `PrettyPrinter` instance.
  """

  def pformat(self, object: object) -> str:
    """
    Return the formatted representation of *object*.  This takes into account the options passed to the `PrettyPrinter` constructor.
    """
    ...

  def pprint(self, object: object) -> None:
    """
    Print the formatted representation of *object* on the configured stream, followed by a newline.
    """
    ...

  def isreadable(self, object: object) -> bool:
    """
    Isreadable for `PrettyPrinter`. For a `PrettyPrinter` instance, call `obj.isreadable(object)`.
    """
    ...

  def isrecursive(self, object: object) -> bool:
    """
    Determine if the object requires a recursive representation.
    """
    ...

  def format(self, object: object, context: dict[int, int], maxlevels: int, level: int) -> tuple[str, bool, bool]:
    """
    Format object for a specific context, returning a string and flags indicating whether the representation is 'readable' and whether the object represents a recursive construct.
    """
    ...
