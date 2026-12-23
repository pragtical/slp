"""
Generic (shallow and deep) copying operations.
"""

PyStringMap: Any
"""
Access `copy.PyStringMap` as a `Any` value after importing `copy`.
"""

def deepcopy(x: _T, memo: dict[int, Any] | None=None, _nil: Any=[]) -> _T:
  """
  Deep copy operation on arbitrary Python objects.
  """
  ...

def copy(x: _T) -> _T:
  """
  Shallow copy operation on arbitrary Python objects.
  """
  ...

def replace(obj: _SupportsReplace[_RT_co], /, **changes: Any) -> _RT_co:
  """
  Return a new object replacing specified fields with new values.
  """
  ...

class Error(Exception):
  """
  Common base class for all non-exit exceptions.
  """

error: Error
"""
Declared as `error = Error`.
"""
