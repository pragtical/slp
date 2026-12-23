bytes = struct(
  """Built-in operations on Starlark `bytes` values."""
  ...

  def elems():
    """
    `b.elems()` returns an opaque iterable value containing successive int elements of b. Its type is `"bytes.elems"`, and its string representation is of the form `b"...".elems()`.
    `type(b"ABC".elems())`
    """
    ...

)
