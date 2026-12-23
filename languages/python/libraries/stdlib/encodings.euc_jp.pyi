"""
Codec support for `euc_jp`. Use `codecs.lookup("euc_jp")` to obtain the registered conversion functions.
"""

codec: mbc._MultibyteCodec
"""
Access `encodings.euc_jp.codec` as a `mbc._MultibyteCodec` value after importing `encodings.euc_jp`.
"""

class Codec:
  """
  `euc_jp` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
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
  `euc_jp` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.euc_jp.IncrementalEncoder.codec`.
  """

class IncrementalDecoder:
  """
  `euc_jp` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.euc_jp.IncrementalDecoder.codec`.
  """

class StreamReader(Codec):
  """
  `euc_jp` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.euc_jp.StreamReader.codec`.
  """

class StreamWriter(Codec):
  """
  `euc_jp` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  codec: ClassVar[mbc._MultibyteCodec]
  """
  Class attribute. Access it on the class with `encodings.euc_jp.StreamWriter.codec`.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `euc_jp` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
