"""
Removed in Python 3.13. Stuff to parse Sun and NeXT audio files.
"""

class Error(Exception):
  """
  An error raised when something is impossible because of Sun AU specs or implementation deficiency.
  """

AUDIO_FILE_MAGIC: Any
"""
Declared as `AUDIO_FILE_MAGIC = 0x2E736E64`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_MULAW_8: int
"""
Declared as `AUDIO_FILE_ENCODING_MULAW_8 = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_LINEAR_8: int
"""
Declared as `AUDIO_FILE_ENCODING_LINEAR_8 = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_LINEAR_16: int
"""
Declared as `AUDIO_FILE_ENCODING_LINEAR_16 = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_LINEAR_24: int
"""
Declared as `AUDIO_FILE_ENCODING_LINEAR_24 = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_LINEAR_32: int
"""
Declared as `AUDIO_FILE_ENCODING_LINEAR_32 = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_FLOAT: int
"""
Declared as `AUDIO_FILE_ENCODING_FLOAT = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_DOUBLE: int
"""
Declared as `AUDIO_FILE_ENCODING_DOUBLE = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_ADPCM_G721: int
"""
Declared as `AUDIO_FILE_ENCODING_ADPCM_G721 = 23`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_ADPCM_G722: int
"""
Declared as `AUDIO_FILE_ENCODING_ADPCM_G722 = 24`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_ADPCM_G723_3: int
"""
Declared as `AUDIO_FILE_ENCODING_ADPCM_G723_3 = 25`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_ADPCM_G723_5: int
"""
Declared as `AUDIO_FILE_ENCODING_ADPCM_G723_5 = 26`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_FILE_ENCODING_ALAW_8: int
"""
Declared as `AUDIO_FILE_ENCODING_ALAW_8 = 27`. Use the symbolic name because values can differ between platforms or releases.
"""

AUDIO_UNKNOWN_SIZE: Any
"""
Declared as `AUDIO_UNKNOWN_SIZE = 0xFFFFFFFF`. Use the symbolic name because values can differ between platforms or releases.
"""

class Au_read:
  """
  Represents au read in `sunau`. Returned by `sunau.open()`.
  """

  def getfp(self) -> IO[bytes] | None:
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
    Close the stream, and make the instance unusable. (This is called automatically on deletion.)
    """
    ...

  def tell(self) -> int:
    """
    Returns `self._soundpos`.
    """
    ...

  def getnchannels(self) -> int:
    """
    Returns `self._nchannels`.
    """
    ...

  def getnframes(self) -> int:
    """
    Returns number of audio frames.
    """
    ...

  def getsampwidth(self) -> int:
    """
    Returns `self._sampwidth`.
    """
    ...

  def getframerate(self) -> int:
    """
    Returns `self._framerate`.
    """
    ...

  def getcomptype(self) -> str:
    """
    Returns compression type. Supported compression types are `'ULAW'`, `'ALAW'` and `'NONE'`.
    """
    ...

  def getcompname(self) -> str:
    """
    Human-readable version of `getcomptype`. The supported types have the respective names `'CCITT G.711 u-law'`, `'CCITT G.711 A-law'` and `'not compressed'`.
    """
    ...

  def getparams(self) -> _sunau_params:
    """
    Returns `_sunau_params(self.getnchannels(), self.getsampwidth(), self.getframerate(), self.getnframes(), self.getcomptype(), self.getcompname())`.
    """
    ...

  def getmarkers(self) -> None:
    """
    Getmarkers using `Au_read`. Use `sunau.Au_read.getmarkers` from `sunau`.
    """
    ...

  def getmark(self, id: Any) -> NoReturn:
    """
    This audio format implementation does not expose named markers. Requesting a marker raises the module’s `Error`.
    """
    ...

  def setpos(self, pos: int) -> None:
    """
    Set the file pointer to the specified position. Only values returned from `tell` should be used for *pos*.
    """
    ...

  def readframes(self, nframes: int) -> bytes | None:
    """
    Reads and returns at most *n* frames of audio, as a `bytes` object. The data will be returned in linear format. If the original data is in u-LAW format, it will be converted.
    """
    ...

class Au_write:
  """
  Represents au write in `sunau`. Returned by `sunau.open()`.
  """

  def setnchannels(self, nchannels: int) -> None:
    """
    Set the number of channels.
    """
    ...

  def getnchannels(self) -> int:
    """
    Returns number of audio channels (1 for mono, 2 for stereo).
    """
    ...

  def setsampwidth(self, sampwidth: int) -> None:
    """
    Set the sample width (in bytes.)
    """
    ...

  def getsampwidth(self) -> int:
    """
    Returns sample width in bytes.
    """
    ...

  def setframerate(self, framerate: float) -> None:
    """
    Set the frame rate.
    """
    ...

  def getframerate(self) -> int:
    """
    Returns sampling frequency.
    """
    ...

  def setnframes(self, nframes: int) -> None:
    """
    Set the number of frames. This can be later changed, when and if more frames are written.
    """
    ...

  def getnframes(self) -> int:
    """
    Returns `self._nframeswritten`.
    """
    ...

  def setcomptype(self, type: str, name: str) -> None:
    """
    Set the compression type and description. Only `'NONE'` and `'ULAW'` are supported on output.
    """
    ...

  def getcomptype(self) -> str:
    """
    Returns `self._comptype`.
    """
    ...

  def getcompname(self) -> str:
    """
    Human-readable version of `getcomptype`. The supported types have the respective names `'CCITT G.711 u-law'`, `'CCITT G.711 A-law'` and `'not compressed'`.
    """
    ...

  def setparams(self, params: _sunau_params) -> None:
    """
    The *tuple* should be `(nchannels, sampwidth, framerate, nframes, comptype, compname)`, with values valid for the `set\\*` methods. Set all parameters.
    """
    ...

  def getparams(self) -> _sunau_params:
    """
    Returns `_sunau_params(self.getnchannels(), self.getsampwidth(), self.getframerate(), self.getnframes(), self.getcomptype(), self.getcompname())`.
    """
    ...

  def tell(self) -> int:
    """
    Returns `self._nframeswritten`.
    """
    ...

  def writeframesraw(self, data: bytes) -> None:
    """
    Write audio frames, without correcting *nframes*.
    """
    ...

  def writeframes(self, data: bytes) -> None:
    """
    Write audio frames and make sure *nframes* is correct.
    """
    ...

  def close(self) -> None:
    """
    Close the stream, and make the instance unusable. (This is called automatically on deletion.)
    """
    ...

def open(f: _File, mode: Literal['r', 'rb']) -> Au_read:
  """
  If *file* is a string, open the file by that name, otherwise treat it as a seekable file-like object. *mode* can be any of
  """
  ...

def open(f: _File, mode: Literal['w', 'wb']) -> Au_write:
  """
  If *file* is a string, open the file by that name, otherwise treat it as a seekable file-like object. *mode* can be any of
  """
  ...

def open(f: _File, mode: str | None=None) -> Any:
  """
  If *file* is a string, open the file by that name, otherwise treat it as a seekable file-like object. *mode* can be any of
  """
  ...
