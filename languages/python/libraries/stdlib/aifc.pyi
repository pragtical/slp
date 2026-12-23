"""
Removed in Python 3.13. Stuff to parse AIFF-C and AIFF files.
"""

class Error(Exception):
  """
  Reports error conditions in `aifc`. Catch it as `Exception` to handle related failures together.
  """

class Aifc_read:
  """
  Represents aifc read in `aifc`. Returned by `aifc.open()`.
  """

  def initfp(self, file: IO[bytes]) -> None:
    """
    Initfp for `Aifc_read`. For a `Aifc_read` instance, call `obj.initfp(file)`.
    """
    ...

  def getfp(self) -> IO[bytes]:
    """
    Returns `self._file`.
    """
    ...

  def rewind(self) -> None:
    """
    Rewind the read pointer. The next `readframes` will start from the beginning.
    """
    ...

  def close(self) -> None:
    """
    Close the AIFF file. After calling this method, the object can no longer be used.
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
    Returns `self._nframes`.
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

  def getcomptype(self) -> bytes:
    """
    Returns `self._comptype`.
    """
    ...

  def getcompname(self) -> bytes:
    """
    Returns `self._compname`.
    """
    ...

  def getparams(self) -> _aifc_params:
    """
    Returns `_aifc_params(self.getnchannels(), self.getsampwidth(), self.getframerate(), self.getnframes(), self.getcomptype(), self.getcompname())`.
    """
    ...

  def getmarkers(self) -> list[_Marker] | None:
    """
    Return a list of markers in the audio file. A marker consists of a tuple of three elements. The first is the mark ID (an integer), the second is the mark position in frames from the beginning of the data (an integer), the third is the name of the mark (a string).
    """
    ...

  def getmark(self, id: int) -> _Marker:
    """
    Return the tuple as described in `getmarkers` for the mark with the given *id*.
    """
    ...

  def setpos(self, pos: int) -> None:
    """
    Seek to the specified frame number.
    """
    ...

  def readframes(self, nframes: int) -> bytes:
    """
    Read and return the next *nframes* frames from the audio file. The returned data is a string containing for each frame the uncompressed samples of all channels.
    """
    ...

class Aifc_write:
  """
  Represents aifc write in `aifc`. Returned by `aifc.open()`.
  """

  def initfp(self, file: IO[bytes]) -> None:
    """
    Initfp for `Aifc_write`. For a `Aifc_write` instance, call `obj.initfp(file)`.
    """
    ...

  def aiff(self) -> None:
    """
    Create an AIFF file. The default is that an AIFF-C file is created, unless the name of the file ends in `'.aiff'` in which case the default is an AIFF file.
    """
    ...

  def aifc(self) -> None:
    """
    Create an AIFF-C file. The default is that an AIFF-C file is created, unless the name of the file ends in `'.aiff'` in which case the default is an AIFF file.
    """
    ...

  def setnchannels(self, nchannels: int) -> None:
    """
    Specify the number of channels in the audio file.
    """
    ...

  def getnchannels(self) -> int:
    """
    Return the number of audio channels (1 for mono, 2 for stereo).
    """
    ...

  def setsampwidth(self, sampwidth: int) -> None:
    """
    Specify the size in bytes of audio samples.
    """
    ...

  def getsampwidth(self) -> int:
    """
    Return the size in bytes of individual samples.
    """
    ...

  def setframerate(self, framerate: int) -> None:
    """
    Specify the sampling frequency in frames per second.
    """
    ...

  def getframerate(self) -> int:
    """
    Return the sampling rate (number of audio frames per second).
    """
    ...

  def setnframes(self, nframes: int) -> None:
    """
    Specify the number of frames that are to be written to the audio file. If this parameter is not set, or not set correctly, the file needs to support seeking.
    """
    ...

  def getnframes(self) -> int:
    """
    Returns `self._nframeswritten`.
    """
    ...

  def setcomptype(self, comptype: bytes, compname: bytes) -> None:
    """
    Specify the compression type. If not specified, the audio data will not be compressed. In AIFF files, compression is not possible. The name parameter should be a human-readable description of the compression type as a bytes array, the type parameter should be a bytes array of length 4. Currently the following compression types are supported: `b'NONE'`, `b'ULAW'`, `b'ALAW'`, `b'G722'`.
    """
    ...

  def getcomptype(self) -> bytes:
    """
    Returns `self._comptype`.
    """
    ...

  def getcompname(self) -> bytes:
    """
    Returns `self._compname`.
    """
    ...

  def setparams(self, params: tuple[int, int, int, int, bytes, bytes]) -> None:
    """
    Set all the above parameters at once. The argument is a tuple consisting of the various parameters. This means that it is possible to use the result of a `getparams` call as argument to `setparams`.
    """
    ...

  def getparams(self) -> _aifc_params:
    """
    Returns a `collections.namedtuple` `(nchannels, sampwidth, framerate, nframes, comptype, compname)`, equivalent to output of the `get\\*` methods.
    """
    ...

  def setmark(self, id: int, pos: int, name: bytes) -> None:
    """
    Add a mark with the given id (larger than 0), and the given name at the given position. This method can be called at any time before `close`.
    """
    ...

  def getmark(self, id: int) -> _Marker:
    """
    Return the tuple as described in `getmarkers` for the mark with the given *id*.
    """
    ...

  def getmarkers(self) -> list[_Marker] | None:
    """
    Return a list of markers in the audio file. A marker consists of a tuple of three elements. The first is the mark ID (an integer), the second is the mark position in frames from the beginning of the data (an integer), the third is the name of the mark (a string).
    """
    ...

  def tell(self) -> int:
    """
    Returns `self._nframeswritten`.
    """
    ...

  def writeframesraw(self, data: Any) -> None:
    """
    Like `writeframes`, except that the header of the audio file is not updated.
    """
    ...

  def writeframes(self, data: Any) -> None:
    """
    Write data to the output file. This method can only be called after the audio file parameters have been set.
    """
    ...

  def close(self) -> None:
    """
    Close the AIFF file. After calling this method, the object can no longer be used.
    """
    ...

def open(f: _File, mode: Literal['r', 'rb']) -> Aifc_read:
  """
  Open an AIFF or AIFF-C file and return an object instance with methods that are described below. The argument *file* is either a string naming a file or a `file object`. *mode* must be `'r'` or `'rb'` when the file must be opened for reading, or `'w'` or `'wb'` when the file must be opened for writing. If omitted, `file.mode` is used if it exists, otherwise `'rb'` is used.
  """
  ...

def open(f: _File, mode: Literal['w', 'wb']) -> Aifc_write:
  """
  Open an AIFF or AIFF-C file and return an object instance with methods that are described below. The argument *file* is either a string naming a file or a `file object`. *mode* must be `'r'` or `'rb'` when the file must be opened for reading, or `'w'` or `'wb'` when the file must be opened for writing. If omitted, `file.mode` is used if it exists, otherwise `'rb'` is used.
  """
  ...

def open(f: _File, mode: str | None=None) -> Any:
  """
  Open an AIFF or AIFF-C file and return an object instance with methods that are described below. The argument *file* is either a string naming a file or a `file object`. *mode* must be `'r'` or `'rb'` when the file must be opened for reading, or `'w'` or `'wb'` when the file must be opened for writing. If omitted, `file.mode` is used if it exists, otherwise `'rb'` is used.
  """
  ...
