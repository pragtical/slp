"""
Python 'utf-16' Codec
"""

encode: codecs.utf_16_encode
"""
Declared as `encode = codecs.utf_16_encode`.
"""

def decode(input: ReadableBuffer, errors: str | None='strict') -> tuple[str, int]:
  """
  Convert input from the `utf_16` representation. Returns the output together with the amount of input consumed.
  """
  ...

class IncrementalEncoder:
  """
  `utf_16` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `utf_16` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `utf_16` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

class StreamWriter:
  """
  `utf_16` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  def encode(self, input: str, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input to the `utf_16` representation. Returns the output together with the amount of input consumed.
    """
    ...

class StreamReader:
  """
  `utf_16` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  def decode(self, input: ReadableBuffer, errors: str='strict') -> tuple[str, int]:
    """
    Convert input from the `utf_16` representation. Returns the output together with the amount of input consumed.
    """
    ...

def getregentry() -> codecs.CodecInfo:
  """
  `utf_16` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
