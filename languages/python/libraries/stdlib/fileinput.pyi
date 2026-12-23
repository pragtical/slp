"""
Helper class to quickly write a loop over all standard input files.
"""

def input(files: StrOrBytesPath | Iterable[StrOrBytesPath] | None=None, inplace: bool=False, backup: str='', *, mode: _TextMode='r', openhook: Callable[[StrOrBytesPath, str], _HasReadlineAndFileno[str]] | None=None, encoding: str | None=None, errors: str | None=None) -> FileInput[str]:
  """
  Return an instance of the FileInput class, which can be iterated.
  """
  ...

def input(files: StrOrBytesPath | Iterable[StrOrBytesPath] | None=None, inplace: bool=False, backup: str='', *, mode: Literal['rb'], openhook: Callable[[StrOrBytesPath, str], _HasReadlineAndFileno[bytes]] | None=None, encoding: None=None, errors: None=None) -> FileInput[bytes]:
  """
  Return an instance of the FileInput class, which can be iterated.
  """
  ...

def input(files: StrOrBytesPath | Iterable[StrOrBytesPath] | None=None, inplace: bool=False, backup: str='', *, mode: str, openhook: Callable[[StrOrBytesPath, str], _HasReadlineAndFileno[Any]] | None=None, encoding: str | None=None, errors: str | None=None) -> FileInput[Any]:
  """
  Return an instance of the FileInput class, which can be iterated.
  """
  ...

def close() -> None:
  """
  Close the sequence.
  """
  ...

def nextfile() -> None:
  """
  Close the current file so that the next iteration will read the first line from the next file (if any); lines not read from the file will not count towards the cumulative line count. The filename is not changed until after the first line of the next file has been read. Before the first line has been read, this function has no effect; it cannot be used to skip the first file.
  """
  ...

def filename() -> str:
  """
  Return the name of the file currently being read. Before the first line has been read, returns None.
  """
  ...

def lineno() -> int:
  """
  Return the cumulative line number of the line that has just been read. Before the first line has been read, returns 0. After the last line of the last file has been read, returns the line number of that line.
  """
  ...

def filelineno() -> int:
  """
  Return the line number in the current file. Before the first line has been read, returns 0. After the last line of the last file has been read, returns the line number of that line within the file.
  """
  ...

def fileno() -> int:
  """
  Return the file number of the current file. When no file is currently opened, returns -1.
  """
  ...

def isfirstline() -> bool:
  """
  Returns true the line just read is the first line of its file, otherwise returns false.
  """
  ...

def isstdin() -> bool:
  """
  Returns true if the last line was read from sys.stdin, otherwise returns false.
  """
  ...

class FileInput:
  """
  Class FileInput is the implementation of the module; its methods filename(), lineno(), fileline(), isfirstline(), isstdin(), fileno(), nextfile() and close() correspond to the functions of the same name in the module. In addition it has a readline() method which returns the next input line, and a __getitem__() method which implements the sequence behavior.
  """

  def close(self) -> None:
    """
    Close the sequence.
    """
    ...

  def nextfile(self) -> None:
    """
    Close the current file so that the next iteration will read the first line from the next file (if any); lines not read from the file will not count towards the cumulative line count. The filename is not changed until after the first line of the next file has been read. Before the first line has been read, this function has no effect; it cannot be used to skip the first file.
    """
    ...

  def readline(self) -> AnyStr:
    """
    Read up to the next line boundary or the supplied size limit.
    """
    ...

  def filename(self) -> str:
    """
    Returns `self._filename`.
    """
    ...

  def lineno(self) -> int:
    """
    Returns `self._startlineno + self._filelineno`.
    """
    ...

  def filelineno(self) -> int:
    """
    Returns `self._filelineno`.
    """
    ...

  def fileno(self) -> int:
    """
    Return the integer "file descriptor" for the current file. When no file is opened (before the first line and between files), returns `-1`.
    """
    ...

  def isfirstline(self) -> bool:
    """
    Returns `self._filelineno == 1`.
    """
    ...

  def isstdin(self) -> bool:
    """
    Returns `self._isstdin`.
    """
    ...

def hook_compressed(filename: StrOrBytesPath, mode: str, *, encoding: str | None=None, errors: str | None=None) -> IO[Any]:
  """
  Transparently opens files compressed with gzip and bzip2 (recognized by the extensions `'.gz'` and `'.bz2'`) using the `gzip` and `bz2` modules.  If the filename extension is not `'.gz'` or `'.bz2'`, the file is opened normally (ie, using `open` without any decompression).
  """
  ...

def hook_encoded(encoding: str, errors: str | None=None) -> Callable[[StrOrBytesPath, str], IO[Any]]:
  """
  Returns a hook which opens each file with `open`, using the given *encoding* and *errors* to read the file.
  """
  ...
