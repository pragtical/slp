"""
Python version compatibility support for minidom.
"""

StringTypes: tuple[type[str]]
"""
Access `xml.dom.minicompat.StringTypes` as a `tuple[type[str]]` value after importing `xml.dom.minicompat`.
"""

class NodeList:
  """
  Built-in mutable sequence.
  """

  length: int
  """
  The number of nodes in the NodeList.
  """

  def item(self, index: int) -> _T | None:
    """
    Return the *i*'th item from the sequence, or `None` if *i* is out of range. Negative indices are not supported.
    """
    ...

class EmptyNodeList:
  """
  Built-in immutable sequence.
  """

  length: Literal[0]
  """
  The number of nodes in the NodeList.
  """

  def item(self, index: int) -> None:
    """
    Return the *i*'th item from the sequence, or `None` if *i* is out of range. Negative indices are not supported.
    """
    ...

def defproperty(klass: type[Any], name: str, doc: str) -> None:
  """
  Defproperty for `minicompat`. For a `minicompat` instance, call `obj.defproperty(klass, name, doc)`.
  """
  ...
