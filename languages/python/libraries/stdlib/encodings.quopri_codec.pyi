"""
Codec for quoted-printable encoding.
"""

def quopri_encode(input: ReadableBuffer, errors: str='strict') -> tuple[bytes, int]:
  """
  Quopri encode for `quopri_codec`. For a `quopri_codec` instance, call `obj.quopri_encode(input, errors)`.
  """
  ...

def quopri_decode(input: ReadableBuffer, errors: str='strict') -> tuple[bytes, int]:
  """
  Quopri decode for `quopri_codec`. For a `quopri_codec` instance, call `obj.quopri_decode(input, errors)`.
  """
  ...

class Codec:
  """
  `quopri_codec` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, input: ReadableBuffer, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input to the `quopri_codec` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, input: ReadableBuffer, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input from the `quopri_codec` representation. Returns the output together with the amount of input consumed.
    """
    ...

class IncrementalEncoder:
  """
  `quopri_codec` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: ReadableBuffer, final: bool=False) -> bytes:
    """
    Convert input to the `quopri_codec` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `quopri_codec` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  def decode(self, input: ReadableBuffer, final: bool=False) -> bytes:
    """
    Convert input from the `quopri_codec` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class StreamWriter(Codec):
  """
  `quopri_codec` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  charbuffertype: ClassVar[type]
  """
  Class attribute. Access it on the class with `encodings.quopri_codec.StreamWriter.charbuffertype`.
  """

class StreamReader(Codec):
  """
  `quopri_codec` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  charbuffertype: ClassVar[type]
  """
  Class attribute. Access it on the class with `encodings.quopri_codec.StreamReader.charbuffertype`.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `quopri_codec` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
