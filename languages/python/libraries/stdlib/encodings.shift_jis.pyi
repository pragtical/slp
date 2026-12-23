"""
Codec support for `shift_jis`. Use `codecs.lookup("shift_jis")` to obtain the registered conversion functions.
"""

codec: mbc._MultibyteCodec
"""
Access `encodings.shift_jis.codec` as a `mbc._MultibyteCodec` value after importing `encodings.shift_jis`.
"""

class Codec:
  """
  `shift_jis` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  encode: codec.encode
  """
  Declared as `encode = codec.encode`.
  """

  decode: codec.decode
  """
  Declared as `decode = codec.decode`.
  """

class IncrementalEncoder:
  """
  `shift_jis` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.shift_jis.IncrementalEncoder.codec`.
  """

class IncrementalDecoder:
  """
  `shift_jis` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.shift_jis.IncrementalDecoder.codec`.
  """

class StreamReader(Codec):
  """
  `shift_jis` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.shift_jis.StreamReader.codec`.
  """

class StreamWriter(Codec):
  """
  `shift_jis` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.shift_jis.StreamWriter.codec`.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `shift_jis` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
