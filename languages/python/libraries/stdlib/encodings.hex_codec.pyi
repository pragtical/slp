"""
Python 'hex_codec' Codec - 2-digit hex content transfer encoding.
"""

def hex_encode(input: ReadableBuffer, errors: str='strict') -> tuple[bytes, int]:
  """
  Hex encode for `hex_codec`. For a `hex_codec` instance, call `obj.hex_encode(input, errors)`.
  """
  ...

def hex_decode(input: ReadableBuffer, errors: str='strict') -> tuple[bytes, int]:
  """
  Hex decode for `hex_codec`. For a `hex_codec` instance, call `obj.hex_decode(input, errors)`.
  """
  ...

class Codec:
  """
  `hex_codec` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, input: ReadableBuffer, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input to the `hex_codec` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, input: ReadableBuffer, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input from the `hex_codec` representation. Returns the output together with the amount of input consumed.
    """
    ...

class IncrementalEncoder:
  """
  `hex_codec` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: ReadableBuffer, final: bool=False) -> bytes:
    """
    Convert input to the `hex_codec` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `hex_codec` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  def decode(self, input: ReadableBuffer, final: bool=False) -> bytes:
    """
    Convert input from the `hex_codec` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class StreamWriter(Codec):
  """
  `hex_codec` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  charbuffertype: ClassVar[type]
  """
  Class attribute. Access it on the class with `encodings.hex_codec.StreamWriter.charbuffertype`.
  """

class StreamReader(Codec):
  """
  `hex_codec` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  charbuffertype: ClassVar[type]
  """
  Class attribute. Access it on the class with `encodings.hex_codec.StreamReader.charbuffertype`.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `hex_codec` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
