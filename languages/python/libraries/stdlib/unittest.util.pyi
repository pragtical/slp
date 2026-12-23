"""
Various utility functions.
"""

def safe_repr(obj: object, short: bool=False) -> str:
  """
  Safe repr for `util`. For a `util` instance, call `obj.safe_repr(obj, short)`.
  """
  ...

def strclass(cls: type) -> str:
  """
  Returns `'%s.%s' % (cls.__module__, cls.__qualname__)`.
  """
  ...

def sorted_list_difference(expected: Sequence[_T], actual: Sequence[_T]) -> tuple[list[_T], list[_T]]:
  """
  Finds elements in only one or the other of two, sorted input lists.
  """
  ...

def unorderable_list_difference(expected: MutableSequence[_T], actual: MutableSequence[_T]) -> tuple[list[_T], list[_T]]:
  """
  Same behavior as sorted_list_difference but for lists of unorderable items (like dicts).
  """
  ...

def three_way_cmp(x: _SupportsComparison, y: _SupportsComparison) -> Literal[-1, 0, 1]:
  """
  Return -1 if x < y, 0 if x == y and 1 if x > y
  """
  ...
