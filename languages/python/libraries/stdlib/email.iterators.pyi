"""
Various types of useful iterators and generators.
"""

def body_line_iterator(msg: Message, decode: bool=False) -> Iterator[str]:
  """
  Iterate over the parts, returning string payloads line-by-line.
  """
  ...

def typed_subpart_iterator(msg: _T, maintype: str='text', subtype: str | None=None) -> Iterator[_T]:
  """
  Iterate over the subparts with a given MIME type.
  """
  ...

def walk(self: Message) -> Iterator[Message]:
  """
  Walk over the message tree, yielding each subpart.
  """
  ...
