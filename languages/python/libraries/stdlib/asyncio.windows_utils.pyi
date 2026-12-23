"""
Various Windows specific bits and pieces.
"""

BUFSIZE: int
"""
Declared as `BUFSIZE = 8192`. Use the symbolic name because values can differ between platforms or releases.
"""

PIPE: subprocess.PIPE
"""
Declared as `PIPE = subprocess.PIPE`. Use the symbolic name because values can differ between platforms or releases.
"""

STDOUT: subprocess.STDOUT
"""
Declared as `STDOUT = subprocess.STDOUT`. Use the symbolic name because values can differ between platforms or releases.
"""

def pipe(*, duplex: bool=False, overlapped: tuple[bool, bool]=(True, True), bufsize: int=8192) -> tuple[int, int]:
  """
  Like os.pipe() but with overlapped support and using handles not fds.
  """
  ...

class PipeHandle:
  """
  Wrapper for an overlapped pipe handle which is vaguely file-object like.
  """

  handle: int
  """
  Returns `self._handle`.
  """

  def fileno(self) -> int:
    """
    Return the integer file descriptor used by the underlying resource. It remains owned by the object.
    """
    ...

  def close(self, *, CloseHandle: Callable[[int], object]=...) -> None:
    """
    Finish using `PipeHandle` and release the resources associated with this instance.
    """
    ...

class Popen:
  """
  Replacement for subprocess.Popen using overlapped pipe handles.
  """

  stdin: PipeHandle | None
  """
  Read `value.stdin` on a `Popen` instance. Handle `None` before using the value.
  """

  stdout: PipeHandle | None
  """
  Read `value.stdout` on a `Popen` instance. Handle `None` before using the value.
  """

  stderr: PipeHandle | None
  """
  Read `value.stderr` on a `Popen` instance. Handle `None` before using the value.
  """
