"""
Codec support for `gbk`. Use `codecs.lookup("gbk")` to obtain the registered conversion functions.
"""

codec: mbc._MultibyteCodec
"""
Access `encodings.gbk.codec` as a `mbc._MultibyteCodec` value after importing `encodings.gbk`.
"""

class Codec:
  """
  `gbk` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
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
  `gbk` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.gbk.IncrementalEncoder.codec`.
  """

class IncrementalDecoder:
  """
  `gbk` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.gbk.IncrementalDecoder.codec`.
  """

class StreamReader(Codec):
  """
  `gbk` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.gbk.StreamReader.codec`.
  """

class StreamWriter(Codec):
  """
  `gbk` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.gbk.StreamWriter.codec`.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `gbk` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
