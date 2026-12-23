"""
Python 'ascii' Codec
"""

class Codec:
  """
  `ascii` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, str: str, errors: str | None=None, /) -> tuple[bytes, int]:
    """
    Convert input to the `ascii` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, data: ReadableBuffer, errors: str | None=None, /) -> tuple[str, int]:
    """
    Convert input from the `ascii` representation. Returns the output together with the amount of input consumed.
    """
    ...

class IncrementalEncoder:
  """
  `ascii` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `ascii` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `ascii` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  def decode(self, input: ReadableBuffer, final: bool=False) -> str:
    """
    Convert input from the `ascii` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class StreamWriter(Codec):
  """
  `ascii` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

class StreamReader(Codec):
  """
  `ascii` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

class StreamConverter(StreamWriter, StreamReader):
  """
  Extends `StreamWriter, StreamReader` for stream converter. Use `encode` and `decode` to work with an instance.
  """

  def encode(self, data: ReadableBuffer, errors: str | None=None, /) -> tuple[str, int]:
    """
    Convert input to the `ascii` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, str: str, errors: str | None=None, /) -> tuple[bytes, int]:
    """
    Convert input from the `ascii` representation. Returns the output together with the amount of input consumed.
    """
    ...

def getregentry() -> codecs.CodecInfo:
  """
  `ascii` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
