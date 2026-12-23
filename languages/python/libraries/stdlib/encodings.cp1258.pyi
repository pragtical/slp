"""
Python Character Mapping Codec cp1258 generated from 'MAPPINGS/VENDORS/MICSFT/WINDOWS/CP1258.TXT' with gencodec.py.
"""

class Codec:
  """
  `cp1258` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, input: str, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input to the `cp1258` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, input: bytes, errors: str='strict') -> tuple[str, int]:
    """
    Convert input from the `cp1258` representation. Returns the output together with the amount of input consumed.
    """
    ...

class IncrementalEncoder:
  """
  `cp1258` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `cp1258` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `cp1258` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  def decode(self, input: ReadableBuffer, final: bool=False) -> str:
    """
    Convert input from the `cp1258` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class StreamWriter(Codec):
  """
  `cp1258` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

class StreamReader(Codec):
  """
  `cp1258` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `cp1258` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...

decoding_table: str
"""
Access `encodings.cp1258.decoding_table` as a `str` value after importing `encodings.cp1258`.
"""

encoding_table: _EncodingMap
"""
Access `encodings.cp1258.encoding_table` as a `_EncodingMap` value after importing `encodings.cp1258`.
"""
