"""
Codec support for `cp932`. Use `codecs.lookup("cp932")` to obtain the registered conversion functions.
"""

codec: mbc._MultibyteCodec
"""
Access `encodings.cp932.codec` as a `mbc._MultibyteCodec` value after importing `encodings.cp932`.
"""

class Codec:
  """
  `cp932` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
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
  `cp932` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.cp932.IncrementalEncoder.codec`.
  """

class IncrementalDecoder:
  """
  `cp932` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.cp932.IncrementalDecoder.codec`.
  """

class StreamReader(Codec):
  """
  `cp932` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.cp932.StreamReader.codec`.
  """

class StreamWriter(Codec):
  """
  `cp932` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.cp932.StreamWriter.codec`.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `cp932` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
