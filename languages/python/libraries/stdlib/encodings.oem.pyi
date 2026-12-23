"""
Python 'oem' Codec for Windows
"""

encode: codecs.oem_encode
"""
Declared as `encode = codecs.oem_encode`.
"""

def decode(input: ReadableBuffer, errors: str | None='strict') -> tuple[str, int]:
  """
  Convert input from the `oem` representation. Returns the output together with the amount of input consumed.
  """
  ...

class IncrementalEncoder:
  """
  `oem` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `oem` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `oem` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

class StreamWriter:
  """
  `oem` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  def encode(self, str: str, errors: str | None=None, /) -> tuple[bytes, int]:
    """
    Convert input to the `oem` representation. Returns the output together with the amount of input consumed.
    """
    ...

class StreamReader:
  """
  `oem` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  def decode(self, data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
    """
    Convert input from the `oem` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

def getregentry() -> codecs.CodecInfo:
  """
  `oem` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
