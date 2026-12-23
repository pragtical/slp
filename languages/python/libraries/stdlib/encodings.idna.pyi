"""
Codec support for `idna`. Use `codecs.lookup("idna")` to obtain the registered conversion functions.
"""

dots: re.Pattern[str]
"""
Access `encodings.idna.dots` as a `re.Pattern[str]` value after importing `encodings.idna`.
"""

ace_prefix: bytes
"""
Access `encodings.idna.ace_prefix` as a `bytes` value after importing `encodings.idna`.
"""

sace_prefix: str
"""
Access `encodings.idna.sace_prefix` as a `str` value after importing `encodings.idna`.
"""

def nameprep(label: str) -> str:
  """
  Return the nameprepped version of *label*. The implementation currently assumes query strings, so `AllowUnassigned` is true.
  """
  ...

def ToASCII(label: str) -> bytes:
  """
  Convert a label to ASCII, as specified in `3490`. `UseSTD3ASCIIRules` is assumed to be false.
  """
  ...

def ToUnicode(label: bytes | str) -> str:
  """
  Convert a label to Unicode, as specified in `3490`.
  """
  ...

class Codec:
  """
  `idna` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, input: str, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input to the `idna` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, input: ReadableBuffer | str, errors: str='strict') -> tuple[str, int]:
    """
    Convert input from the `idna` representation. Returns the output together with the amount of input consumed.
    """
    ...

class IncrementalEncoder:
  """
  `idna` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

class IncrementalDecoder:
  """
  `idna` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

class StreamWriter(Codec):
  """
  `idna` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

class StreamReader(Codec):
  """
  `idna` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `idna` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
