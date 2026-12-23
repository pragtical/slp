"""
Codec support for `big5hkscs`. Use `codecs.lookup("big5hkscs")` to obtain the registered conversion functions.
"""

codec: mbc._MultibyteCodec
"""
Access `encodings.big5hkscs.codec` as a `mbc._MultibyteCodec` value after importing `encodings.big5hkscs`.
"""

class Codec:
  """
  `big5hkscs` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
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
  `big5hkscs` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.big5hkscs.IncrementalEncoder.codec`.
  """

class IncrementalDecoder:
  """
  `big5hkscs` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.big5hkscs.IncrementalDecoder.codec`.
  """

class StreamReader(Codec):
  """
  `big5hkscs` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.big5hkscs.StreamReader.codec`.
  """

class StreamWriter(Codec):
  """
  `big5hkscs` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.big5hkscs.StreamWriter.codec`.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `big5hkscs` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
