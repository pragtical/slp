"""
A parser of RFC 5322 and MIME email messages.
"""

class Parser:
  """
  This class is parallel to `BytesParser`, but handles string input.
  """

  def parse(self, fp: SupportsRead[str], headersonly: bool=False) -> _MessageT:
    """
    Create a message structure from the data in a file.
    """
    ...

  def parsestr(self, text: str, headersonly: bool=False) -> _MessageT:
    """
    Create a message structure from a string.
    """
    ...

class HeaderParser:
  """
  Exactly like `Parser`, except that *headersonly* defaults to `True`.
  """

  def parse(self, fp: SupportsRead[str], headersonly: bool=True) -> _MessageT:
    """
    Create a message structure from the data in a file.
    """
    ...

  def parsestr(self, text: str, headersonly: bool=True) -> _MessageT:
    """
    Create a message structure from a string.
    """
    ...

class BytesParser:
  """
  Create a `BytesParser` instance.  The *_class* and *policy* arguments have the same meaning and semantics as the *_factory* and *policy* arguments of `BytesFeedParser`.
  """

  parser: Parser[_MessageT]
  """
  Read `value.parser` on a `BytesParser` instance. The annotated type is `Parser[_MessageT]`.
  """

  def parse(self, fp: _WrappedBuffer, headersonly: bool=False) -> _MessageT:
    """
    Create a message structure from the data in a binary file.
    """
    ...

  def parsebytes(self, text: bytes | bytearray, headersonly: bool=False) -> _MessageT:
    """
    Create a message structure from a byte string.
    """
    ...

class BytesHeaderParser:
  """
  Exactly like `BytesParser`, except that *headersonly* defaults to `True`.
  """

  def parse(self, fp: _WrappedBuffer, headersonly: bool=True) -> _MessageT:
    """
    Create a message structure from the data in a binary file.
    """
    ...

  def parsebytes(self, text: bytes | bytearray, headersonly: bool=True) -> _MessageT:
    """
    Create a message structure from a byte string.
    """
    ...

class BytesFeedParser:
  """
  Create a `BytesFeedParser` instance.  Optional *_factory* is a no-argument callable; if not specified use the
  """

  def feed(self, data: bytes | bytearray) -> None:
    """
    Feed the parser some more data.  *data* should be a `bytes-like object` containing one or more lines.  The lines can be partial and the parser will stitch such partial lines together properly.  The lines can have any of the three common line endings: carriage return, newline, or carriage return and newline (they can even be mixed).
    """
    ...

class FeedParser:
  """
  Works like `BytesFeedParser` except that the input to the
  """

  def feed(self, data: str) -> None:
    """
    Call `obj.feed(data)` on a `FeedParser` instance. The operation returns no value.
    """
    ...

  def close(self) -> _MessageT:
    """
    Call `obj.close()` on a `FeedParser` instance. The annotated result is `_MessageT`.
    """
    ...
