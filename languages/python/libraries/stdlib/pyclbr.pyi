"""
Parse a Python module and describe its classes and functions.
"""

class Function:
  """
  Use `pyclbr.Function` in annotations or in `isinstance(value, pyclbr.Function)` for runtime classes.
  """

  is_async: bool
  """
  `True` for functions that are defined with the
  """

  parent: Function | Class | None
  """
  For top-level functions, `None`.  For nested functions, the parent.
  """

  children: dict[str, Class | Function]
  """
  A dictionary mapping names to descriptors for nested functions and classes.
  """

  module: str
  """
  The name of the module defining the function described.
  """

  name: str
  """
  The name of the function.
  """

  file: int
  """
  Name of the file in which the function is defined.
  """

  lineno: int
  """
  The line number in the file where the definition starts.
  """

  end_lineno: int | None
  """
  Read `value.end_lineno` on a `Function` instance. Handle `None` before using the value.
  """

class Class:
  """
  Class !Class` instances describe classes defined by class statements.  They have the same attributes as :class:`Functions and two more.
  """

  super: list[Class | str] | None
  """
  A list of `!Class` objects which describe the immediate base classes of the class being described.  Classes which are named as superclasses but which are not discoverable by `readmodule_ex` are listed as a string with the class name instead of as
  """

  methods: dict[str, int]
  """
  A dictionary mapping method names to line numbers. This can be derived from the newer `children` dictionary, but remains for back-compatibility.
  """

  parent: Class | None
  """
  For top-level classes, `None`.  For nested classes, the parent.
  """

  children: dict[str, Class | Function]
  """
  A dictionary mapping names to descriptors for nested functions and classes.
  """

  module: str
  """
  The name of the module defining the class described.
  """

  name: str
  """
  The name of the class.
  """

  file: int
  """
  Name of the file in which the class is defined.
  """

  lineno: int
  """
  The line number in the file where the definition starts.
  """

  end_lineno: int | None
  """
  Read `value.end_lineno` on a `Class` instance. Handle `None` before using the value.
  """

def readmodule(module: str, path: Sequence[str] | None=None) -> dict[str, Class]:
  """
  Return Class objects for the top-level classes in module.
  """
  ...

def readmodule_ex(module: str, path: Sequence[str] | None=None) -> dict[str, Class | Function | list[str]]:
  """
  Return a dictionary with all functions and classes in module.
  """
  ...
