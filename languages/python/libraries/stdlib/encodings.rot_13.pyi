"""
Python Character Mapping Codec for ROT13.
"""

class Codec:
  """
  `rot_13` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, input: str, errors: str='strict') -> tuple[str, int]:
    """
    Convert input to the `rot_13` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, input: str, errors: str='strict') -> tuple[str, int]:
    """
    Convert input from the `rot_13` representation. Returns the output together with the amount of input consumed.
    """
    ...

class IncrementalEncoder:
  """
  `rot_13` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> str:
    """
    Convert input to the `rot_13` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `rot_13` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  def decode(self, input: str, final: bool=False) -> str:
    """
    Convert input from the `rot_13` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class StreamWriter(Codec):
  """
  `rot_13` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

class StreamReader(Codec):
  """
  `rot_13` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `rot_13` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...

rot13_map: dict[int, int]
"""
Access `encodings.rot_13.rot13_map` as a `dict[int, int]` value after importing `encodings.rot_13`.
"""

def rot13(infile: SupportsRead[str], outfile: SupportsWrite[str]) -> None:
  """
  Delegates to `outfile.write(codecs.encode(infile.read(), 'rot-13'))`.
  """
  ...
