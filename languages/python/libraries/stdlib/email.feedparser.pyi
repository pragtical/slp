"""
FeedParser - An email feed parser.
"""

class FeedParser:
  """
  A feed-style parser of email.
  """

  def feed(self, data: str) -> None:
    """
    Push more data into the parser.
    """
    ...

  def close(self) -> _MessageT:
    """
    Parse all remaining data and return the root message object.
    """
    ...

class BytesFeedParser:
  """
  Like FeedParser, but feed accepts bytes.
  """

  def feed(self, data: bytes | bytearray) -> None:
    """
    Push more data into the parser.
    """
    ...
