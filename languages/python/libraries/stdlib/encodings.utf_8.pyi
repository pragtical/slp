"""
Python 'utf-8' Codec
"""

encode: codecs.utf_8_encode
"""
Declared as `encode = codecs.utf_8_encode`.
"""

def decode(input: ReadableBuffer, errors: str | None='strict') -> tuple[str, int]:
  """
  Convert input from the `utf_8` representation. Returns the output together with the amount of input consumed.
  """
  ...

class IncrementalEncoder:
  """
  `utf_8` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `utf_8` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `utf_8` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

class StreamWriter:
  """
  `utf_8` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  def encode(self, str: str, errors: str | None=None, /) -> tuple[bytes, int]:
    """
    Convert input to the `utf_8` representation. Returns the output together with the amount of input consumed.
    """
    ...

class StreamReader:
  """
  `utf_8` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  def decode(self, data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
    """
    Convert input from the `utf_8` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

def getregentry() -> codecs.CodecInfo:
  """
  `utf_8` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
