"""
Python 'raw-unicode-escape' Codec
"""

class Codec:
  """
  `raw_unicode_escape` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, str: str, errors: str | None=None, /) -> tuple[bytes, int]:
    """
    Convert input to the `raw_unicode_escape` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, data: str | ReadableBuffer, errors: str | None=None, final: bool=True, /) -> tuple[str, int]:
    """
    Convert input from the `raw_unicode_escape` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalEncoder:
  """
  `raw_unicode_escape` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `raw_unicode_escape` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `raw_unicode_escape` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

class StreamWriter(Codec):
  """
  `raw_unicode_escape` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

class StreamReader(Codec):
  """
  `raw_unicode_escape` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  def decode(self, input: str | ReadableBuffer, errors: str='strict') -> tuple[str, int]:
    """
    Convert input from the `raw_unicode_escape` representation. Returns the output together with the amount of input consumed.
    """
    ...

def getregentry() -> codecs.CodecInfo:
  """
  `raw_unicode_escape` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
