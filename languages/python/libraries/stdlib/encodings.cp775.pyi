"""
Python Character Mapping Codec cp775 generated from 'VENDORS/MICSFT/PC/CP775.TXT' with gencodec.py.
"""

class Codec:
  """
  `cp775` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, input: str, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input to the `cp775` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, input: bytes, errors: str='strict') -> tuple[str, int]:
    """
    Convert input from the `cp775` representation. Returns the output together with the amount of input consumed.
    """
    ...

class IncrementalEncoder:
  """
  `cp775` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `cp775` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `cp775` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  def decode(self, input: ReadableBuffer, final: bool=False) -> str:
    """
    Convert input from the `cp775` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class StreamWriter(Codec):
  """
  `cp775` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

class StreamReader(Codec):
  """
  `cp775` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `cp775` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...

decoding_map: dict[int, int | None]
"""
Access `encodings.cp775.decoding_map` as a `dict[int, int | None]` value after importing `encodings.cp775`.
"""

decoding_table: str
"""
Access `encodings.cp775.decoding_table` as a `str` value after importing `encodings.cp775`.
"""

encoding_map: dict[int, int]
"""
Access `encodings.cp775.encoding_map` as a `dict[int, int]` value after importing `encodings.cp775`.
"""
