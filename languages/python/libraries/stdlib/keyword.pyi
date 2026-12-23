"""
Keywords (from "Grammar/python.gram")
"""

def iskeyword(s: str, /) -> bool:
  """
  Return `True` if *s* is a Python keyword.
  """
  ...

kwlist: Sequence[str]
"""
Sequence containing all the keywords defined for the interpreter.  If any keywords are defined to only be active when particular
"""

def issoftkeyword(s: str, /) -> bool:
  """
  Return `True` if *s* is a Python soft keyword.
  """
  ...

softkwlist: Sequence[str]
"""
Sequence containing all the soft keywords defined for the interpreter.  If any soft keywords are defined to only be active when particular
"""
