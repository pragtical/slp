"""
Codec for the Punycode encoding, as specified in RFC 3492
"""

def segregate(str: str) -> tuple[bytes, list[int]]:
  """
  3.1 Basic code point segregation
  """
  ...

def selective_len(str: str, max: int) -> int:
  """
  Return the length of str, considering only characters below max.
  """
  ...

def selective_find(str: str, char: str, index: int, pos: int) -> tuple[int, int]:
  """
  Return a pair (index, pos), indicating the next occurrence of char in str. index is the position of the character considering only ordinals up to and including char, and pos is the position in the full string. index/pos is the starting position in the full string.
  """
  ...

def insertion_unsort(str: str, extended: list[int]) -> list[int]:
  """
  3.2 Insertion unsort coding
  """
  ...

def T(j: int, bias: int) -> int:
  """
  T for `punycode`. For a `punycode` instance, call `obj.T(j, bias)`.
  """
  ...

digits: Literal[b'abcdefghijklmnopqrstuvwxyz0123456789']
"""
Access `encodings.punycode.digits` as a `Literal[b'abcdefghijklmnopqrstuvwxyz0123456789']` value after importing `encodings.punycode`.
"""

def generate_generalized_integer(N: int, bias: int) -> bytes:
  """
  3.3 Generalized variable-length integers
  """
  ...

def adapt(delta: int, first: bool, numchars: int) -> int:
  """
  Adapt for `punycode`. For a `punycode` instance, call `obj.adapt(delta, first, numchars)`.
  """
  ...

def generate_integers(baselen: int, deltas: list[int]) -> bytes:
  """
  3.4 Bias adaptation
  """
  ...

def punycode_encode(text: str) -> bytes:
  """
  Punycode encode for `punycode`. For a `punycode` instance, call `obj.punycode_encode(text)`.
  """
  ...

def decode_generalized_number(extended: bytes, extpos: int, bias: int, errors: str) -> tuple[int, int | None]:
  """
  3.3 Generalized variable-length integers
  """
  ...

def insertion_sort(base: str, extended: bytes, errors: str) -> str:
  """
  3.2 Insertion sort coding
  """
  ...

def punycode_decode(text: memoryview | bytes | bytearray | str, errors: str) -> str:
  """
  Punycode decode for `punycode`. For a `punycode` instance, call `obj.punycode_decode(text, errors)`.
  """
  ...

class Codec:
  """
  `punycode` codec. Stateless conversion in both directions. The encoder and decoder return the converted data and the number of input units consumed.
  """

  def encode(self, input: str, errors: str='strict') -> tuple[bytes, int]:
    """
    Convert input to the `punycode` representation. Returns the output together with the amount of input consumed.
    """
    ...

  def decode(self, input: memoryview | bytes | bytearray | str, errors: str='strict') -> tuple[str, int]:
    """
    Convert input from the `punycode` representation. Returns the output together with the amount of input consumed.
    """
    ...

class IncrementalEncoder:
  """
  `punycode` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `punycode` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class IncrementalDecoder:
  """
  `punycode` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

  def decode(self, input: memoryview | bytes | bytearray | str, final: bool=False) -> str:
    """
    Convert input from the `punycode` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

class StreamWriter(Codec):
  """
  `punycode` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

class StreamReader(Codec):
  """
  `punycode` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

def getregentry() -> codecs.CodecInfo:
  """
  `punycode` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...
