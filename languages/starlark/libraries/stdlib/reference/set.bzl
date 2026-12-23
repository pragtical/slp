set = struct(
  """Built-in operations on Starlark `set` values."""
  ...

  def add(x):
    """
    `S.add(x)` adds the value `x` to the set `S`. It returns `None`.
    """
    ...

  def clear():
    """
    `S.clear()` removes all elements from the set `S`. It returns `None`.
    """
    ...

  def difference(*others):
    """
    `S.difference(*others)` returns a new set containing elements found in the set `S` but not found in any of the collections `*others`.
    `set([1, 2, 3]).difference([2])`
    """
    ...

  def discard(x):
    """
    `S.discard(x)` removes the value `x` from the set `S` if present. It returns `None`.
    `s = set(["x", "y"])`
    """
    ...

  def intersection(*others):
    """
    `S.intersection(*others)` returns a new set containing those elements that the set `S` and all of the collections `*others` have in common.
    `set([1, 2]).intersection([2, 3])`
    """
    ...

  def isdisjoint(x):
    """
    `S.isdisjoint(x)` returns `True` if the set `S` and the collection `x` do not have any values in common, and `False` otherwise.
    """
    ...

  def issubset(x):
    """
    `S.issubset(x)` returns `True` if every element of the set `S` is present in the collection `x`, and `False` otherwise.
    """
    ...

  def issuperset(x):
    """
    `S.issuperset(x)` returns `True` if every element of the collection `x` is present in the set `S`, and `False` otherwise.
    """
    ...

  def pop():
    """
    `S.pop()` removes and returns the first element (in iteration order, which is the order in which elements were first added to the set) from the set `S`.
    `s = set([3, 1, 2])`
    """
    ...

  def remove(x):
    """
    `S.remove(x)` removes the value `x` from the set `S`. It returns `None`.
    `s = set([1, 2])`
    """
    ...

  def union(*others):
    """
    `S.union(*others)` returns a new set containing elements found in the set `S` or in any of the collections `*others`.
    `set([1, 2]).union([2, 3])`
    """
    ...

  def update(*others):
    """
    `S.update(*others)` adds to the set `S` any elements found in any of the collections `*others`. It returns `None`.
    `s = set()`
    """
    ...

)
