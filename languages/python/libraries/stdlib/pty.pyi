"""
Pseudo terminal utilities.
"""

STDIN_FILENO: int
"""
Declared as `STDIN_FILENO = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

STDOUT_FILENO: int
"""
Declared as `STDOUT_FILENO = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

STDERR_FILENO: int
"""
Declared as `STDERR_FILENO = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

CHILD: int
"""
Declared as `CHILD = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

def openpty() -> tuple[int, int]:
  """
  Open a new pseudo-terminal pair, using `os.openpty` if possible, or emulation code for generic Unix systems. Return a pair of file descriptors `(master, slave)`, for the master and the slave end, respectively.
  """
  ...

def master_open() -> tuple[int, str]:
  """
  Open a pty master and return the fd, and the filename of the slave end. Deprecated, use openpty() instead.
  """
  ...

def slave_open(tty_name: str) -> int:
  """
  Open the pty slave and acquire the controlling terminal, returning opened filedescriptor. Deprecated, use openpty() instead.
  """
  ...

def fork() -> tuple[int, int]:
  """
  Fork. Connect the child's controlling terminal to a pseudo-terminal. Return value is `(pid, fd)`. Note that the child  gets *pid* 0, and the *fd* is *invalid*. The parent's return value is the *pid* of the child, and *fd* is a file descriptor connected to the child's controlling terminal (and also to the child's standard input and output).
  """
  ...

def spawn(argv: str | Iterable[str], master_read: _Reader=..., stdin_read: _Reader=...) -> int:
  """
  Create a spawned process.
  """
  ...
