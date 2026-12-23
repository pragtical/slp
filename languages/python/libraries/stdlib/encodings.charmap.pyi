"""
Generic Python Character Mapping Codec.
"""

class Codec:
  """
  `charmap` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, str: str, errors: str | None=None, mapping: _CharMap | None=None, /) -> tuple[bytes, int]:
    """
    Convert input to the `charmap` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, data: ReadableBuffer, errors: str | None=None, mapping: _CharMap | None=None, /) -> tuple[str, int]:
    """
    Convert input from the `charmap` representation. Returns the output together with the amount of input consumed.
    """
    ...

class IncrementalEncoder:
  """
  `charmap` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  mapping: _CharMap | None
  """
  Read `value.mapping` on a `IncrementalEncoder` instance. Handle `None` before using the value.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `charmap` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `charmap` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  mapping: _CharMap | None
  """
  Read `value.mapping` on a `IncrementalDecoder` instance. Handle `None` before using the value.
  """

  def decode(self, input: ReadableBuffer, final: bool=False) -> str:
    """
    Convert input from the `charmap` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class StreamWriter(Codec):
  """
  `charmap` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  mapping: _CharMap | None
  """
  Read `value.mapping` on a `StreamWriter` instance. Handle `None` before using the value.
  """

  def encode(self, input: str, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input to the `charmap` representation. Returns the output together with the amount of input consumed.
    """
    ...

class StreamReader(Codec):
  """
  `charmap` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  mapping: _CharMap | None
  """
  Read `value.mapping` on a `StreamReader` instance. Handle `None` before using the value.
  """

  def decode(self, input: ReadableBuffer, errors: str='strict') -> tuple[str, int]:
    """
    Convert input from the `charmap` representation. Returns the output together with the amount of input consumed.
    """
    ...

def getregentry() -> codecs.CodecInfo:
  """
  `charmap` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
