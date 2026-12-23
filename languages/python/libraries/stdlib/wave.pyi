"""
Stuff to parse WAVE files.
"""

class Error(Exception):
  """
  An error raised when something is impossible because it violates the WAV specification or hits an implementation deficiency.
  """

WAVE_FORMAT_PCM: Any
"""
Declared as `WAVE_FORMAT_PCM = 0x0001`. Use the symbolic name because values can differ between platforms or releases.
"""

WAVE_FORMAT_IEEE_FLOAT: Any
"""
Declared as `WAVE_FORMAT_IEEE_FLOAT = 0x0003`. Use the symbolic name because values can differ between platforms or releases.
"""

WAVE_FORMAT_EXTENSIBLE: Any
"""
Declared as `WAVE_FORMAT_EXTENSIBLE = 0xFFFE`. Use the symbolic name because values can differ between platforms or releases.
"""

class Wave_read:
  """
  These variables are used internally only: _fmt_chunk_read -- 1 iff the FMT chunk has been read _data_seek_needed -- 1 iff positioned correctly in audio file for readframes() _data_chunk -- instantiation of a chunk class for the DATA chunk _framesize -- size of one frame in the file
  """

  def getfp(self) -> BinaryIO | None:
    """
    Returns `self._file`.
    """
    ...

  def rewind(self) -> None:
    """
    Rewind the file pointer to the beginning of the audio stream.
    """
    ...

  def close(self) -> None:
    """
    Close the stream if it was opened by `!wave`, and make the instance unusable.  This is called automatically on object collection.
    """
    ...

  def tell(self) -> int:
    """
    Return current file pointer position.
    """
    ...

  def getnchannels(self) -> int:
    """
    Returns number of audio channels (`1` for mono, `2` for stereo).
    """
    ...

  def getnframes(self) -> int:
    """
    Returns number of audio frames.
    """
    ...

  def getsampwidth(self) -> int:
    """
    Returns sample width in bytes.
    """
    ...

  def getframerate(self) -> int:
    """
    Returns sampling frequency.
    """
    ...

  def getformat(self) -> int:
    """
    Getformat using `Wave_read`. The result is returned as `int`.
    """
    ...

  def getcomptype(self) -> str:
    """
    Returns compression type (`'NONE'` is the only supported type).
    """
    ...

  def getcompname(self) -> str:
    """
    Human-readable version of `getcomptype`. Usually `'not compressed'` parallels `'NONE'`.
    """
    ...

  def getparams(self) -> _wave_params:
    """
    Returns a `collections.namedtuple` `(nchannels, sampwidth, framerate, nframes, comptype, compname)`, equivalent to output of the `get*()` methods.
    """
    ...

  def getmarkers(self) -> None:
    """
    Returns `None`.
    """
    ...

  def getmark(self, id: Any) -> NoReturn:
    """
    Raise an error.
    """
    ...

  def setpos(self, pos: int) -> None:
    """
    Set the file pointer to the specified position.
    """
    ...

  def readframes(self, nframes: int) -> bytes:
    """
    Reads and returns at most *n* frames of audio, as a `bytes` object.
    """
    ...

class Wave_write:
  """
  These variables are used internally only: _datalength -- the size of the audio samples written to the header _nframeswritten -- the number of frames actually written _datawritten -- the size of the audio samples actually written
  """

  def setnchannels(self, nchannels: int) -> None:
    """
    Set the number of channels.
    """
    ...

  def getnchannels(self) -> int:
    """
    Return the number of channels.
    """
    ...

  def setsampwidth(self, sampwidth: int) -> None:
    """
    Set the sample width to *n* bytes.
    """
    ...

  def getsampwidth(self) -> int:
    """
    Return the sample width in bytes.
    """
    ...

  def setframerate(self, framerate: float) -> None:
    """
    Set the frame rate to *n*.
    """
    ...

  def getframerate(self) -> int:
    """
    Return the frame rate.
    """
    ...

  def setformat(self, format: int) -> None:
    """
    Setformat for `Wave_write`. For a `Wave_write` instance, call `obj.setformat(format)`.
    """
    ...

  def getformat(self) -> int:
    """
    Getformat using `Wave_write`. The result is returned as `int`.
    """
    ...

  def setnframes(self, nframes: int) -> None:
    """
    Set the number of frames to *n*.  This will be changed later if the number of frames actually written is different (this update attempt will raise an error if the output stream is not seekable).
    """
    ...

  def getnframes(self) -> int:
    """
    Return the number of audio frames written so far.
    """
    ...

  def setcomptype(self, comptype: str, compname: str) -> None:
    """
    Set the compression type and description. At the moment, only compression type `NONE` is supported, meaning no compression.
    """
    ...

  def getcomptype(self) -> str:
    """
    Return the compression type (`'NONE'`).
    """
    ...

  def getcompname(self) -> str:
    """
    Return the human-readable compression type name.
    """
    ...

  def setparams(self, params: _wave_params | tuple[int, int, int, int, str, str] | tuple[int, int, int, int, str, str, int]) -> None:
    """
    The *tuple* should be `(nchannels, sampwidth, framerate, nframes, comptype, compname)`, with values valid for the `set*()` methods.  Sets all parameters.
    """
    ...

  def setparams(self, params: _wave_params | tuple[int, int, int, int, str, str]) -> None:
    """
    The *tuple* should be `(nchannels, sampwidth, framerate, nframes, comptype, compname)`, with values valid for the `set*()` methods.  Sets all parameters.
    """
    ...

  def getparams(self) -> _wave_params:
    """
    Return a `collections.namedtuple` `(nchannels, sampwidth, framerate, nframes, comptype, compname)` containing the current output parameters.
    """
    ...

  def setmark(self, id: Any, pos: Any, name: Any) -> NoReturn:
    """
    Setmark for `Wave_write`. For a `Wave_write` instance, call `obj.setmark(id, pos, name)`.
    """
    ...

  def getmark(self, id: Any) -> NoReturn:
    """
    This audio format implementation does not expose named markers. Requesting a marker raises the module’s `Error`.
    """
    ...

  def getmarkers(self) -> None:
    """
    Getmarkers using `Wave_write`. Use `wave.Wave_write.getmarkers` from `wave`.
    """
    ...

  def tell(self) -> int:
    """
    Return current position in the file, with the same disclaimer for the
    """
    ...

  def writeframesraw(self, data: ReadableBuffer) -> None:
    """
    Write audio frames, without correcting *nframes*.
    """
    ...

  def writeframes(self, data: ReadableBuffer) -> None:
    """
    Write audio frames and make sure *nframes* is correct.  It will raise an error if the output stream is not seekable and the total number of frames that have been written after *data* has been written does not match the previously set value for *nframes*.
    """
    ...

  def close(self) -> None:
    """
    Make sure *nframes* is correct, and close the file if it was opened by
    """
    ...

def open(f: _File, mode: Literal['r', 'rb']) -> Wave_read:
  """
  Open a resource for use with `wave`.
  """
  ...

def open(f: _File, mode: Literal['w', 'wb']) -> Wave_write:
  """
  Open a resource for use with `wave`.
  """
  ...

def open(f: _File, mode: str | None=None) -> Any:
  """
  Open a resource for use with `wave`.
  """
  ...
