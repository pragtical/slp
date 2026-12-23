dict = struct(
  """Built-in operations on Starlark `dict` values."""
  ...

  def clear():
    """
    `D.clear()` removes all the entries of dictionary D and returns `None`. It fails if the dictionary is frozen or if there are active iterators.
    `x = {"one": 1, "two": 2}`
    """
    ...

  def popitem():
    """
    `D.popitem()` returns the first key/value pair, removing it from the dictionary.
    `x = {"one": 1, "two": 2}`
    """
    ...

  def setdefault(key, default):
    """
    `D.setdefault(key[, default])` returns the dictionary value corresponding to the given key. If the dictionary contains no such value, `setdefault`, like `get`, returns `None` or the value of the optional `default` parameter if present; `setdefault` additionally inserts the new key/value entry into the dictionary.
    `x = {"one": 1, "two": 2}`
    """
    ...

)
