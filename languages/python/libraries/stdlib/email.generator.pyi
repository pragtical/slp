"""
Classes to generate plain text from a message object tree.
"""

class Generator:
  """
  Generates output from a Message object tree.
  """

  maxheaderlen: int | None
  """
  Read `value.maxheaderlen` on a `Generator` instance. Handle `None` before using the value.
  """

  policy: Policy[_MessageT] | None
  """
  Read `value.policy` on a `Generator` instance. Handle `None` before using the value.
  """

  def write(self, s: str) -> None:
    """
    Write *s* to the *write* method of the *outfp* passed to the
    """
    ...

  def flatten(self, msg: _MessageT, unixfrom: bool=False, linesep: str | None=None) -> None:
    """
    Print the message object tree rooted at msg to the output file specified when the Generator instance was created.
    """
    ...

  def clone(self, fp: SupportsWrite[str]) -> Generator:
    """
    Clone this generator with the exact same options.
    """
    ...

class BytesGenerator:
  """
  Generates a bytes version of a Message object tree.
  """

class DecodedGenerator:
  """
  Generates a text representation of a message.
  """
