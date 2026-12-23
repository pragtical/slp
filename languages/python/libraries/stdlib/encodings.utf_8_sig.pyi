"""
* On encoding/writing a UTF-8 encoded BOM will be prepended/written as the first three bytes.
"""

class IncrementalEncoder:
  """
  `utf_8_sig` codec. Encode text in chunks, keeping any partial state between calls. Pass `final=True` when processing the last chunk.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Convert input to the `utf_8_sig` representation. Set `final=True` to finish the conversion and flush pending data.
    """
    ...

  def getstate(self) -> int:
    """
    Returns `self.first`.
    """
    ...

  def setstate(self, state: int) -> None:
    """
    Setstate for `IncrementalEncoder`. For a `IncrementalEncoder` instance, call `obj.setstate(state)`.
    """
    ...

class IncrementalDecoder:
  """
  `utf_8_sig` codec. Decode input incrementally. Set `final=True` on the last call to flush buffered input and check incomplete sequences.
  """

class StreamWriter:
  """
  `utf_8_sig` codec. Wrap a binary output stream to encode data as it is written. Supply an error policy such as `'strict'` when opening it.
  """

  def encode(self, input: str, errors: str | None='strict') -> tuple[bytes, int]:
    """
    Convert input to the `utf_8_sig` representation. Returns the output together with the amount of input consumed.
    """
    ...

class StreamReader:
  """
  `utf_8_sig` codec. Wrap a binary input stream to decode data as it is read. The `errors` policy controls recovery from invalid sequences.
  """

  def decode(self, input: ReadableBuffer, errors: str | None='strict') -> tuple[str, int]:
    """
    Convert input from the `utf_8_sig` representation. Returns the output together with the amount of input consumed.
    """
    ...

def getregentry() -> codecs.CodecInfo:
  """
  `utf_8_sig` codec. Build the `CodecInfo` record used by the codec registry. Applications can retrieve the registered codec with `codecs.lookup()`.
  """
  ...

def encode(input: str, errors: str | None='strict') -> tuple[bytes, int]:
  """
  Convert input to the `utf_8_sig` representation. Returns the output together with the amount of input consumed.
  """
  ...

def decode(input: ReadableBuffer, errors: str | None='strict') -> tuple[str, int]:
  """
  Convert input from the `utf_8_sig` representation. Returns the output together with the amount of input consumed.
  """
  ...
