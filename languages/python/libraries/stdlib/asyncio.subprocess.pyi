"""
Subprocesses with accessible I/O streams
"""

PIPE: int
"""
Can be passed to the *stdin*, *stdout* or *stderr* parameters.
"""

STDOUT: int
"""
Special value that can be used as the *stderr* argument and indicates that standard error should be redirected into standard output.
"""

DEVNULL: int
"""
Special value that can be used as the *stdin*, *stdout* or *stderr* argument to process creation functions.  It indicates that the special file
"""

class SubprocessStreamProtocol:
  """
  Like StreamReaderProtocol, but for a subprocess.
  """

  stdin: streams.StreamWriter | None
  """
  Read `value.stdin` on a `SubprocessStreamProtocol` instance. Handle `None` before using the value.
  """

  stdout: streams.StreamReader | None
  """
  Read `value.stdout` on a `SubprocessStreamProtocol` instance. Handle `None` before using the value.
  """

  stderr: streams.StreamReader | None
  """
  Read `value.stderr` on a `SubprocessStreamProtocol` instance. Handle `None` before using the value.
  """

  def pipe_data_received(self, fd: int, data: bytes | str) -> None:
    """
    Called when the subprocess writes data into stdout/stderr pipe.
    """
    ...

class Process:
  """
  An object that wraps OS processes created by the
  """

  stdin: streams.StreamWriter | None
  """
  Standard input stream (`asyncio.StreamWriter`) or `None` if the process was created with `stdin=None`.
  """

  stdout: streams.StreamReader | None
  """
  Standard output stream (`asyncio.StreamReader`) or `None` if the process was created with `stdout=None`.
  """

  stderr: streams.StreamReader | None
  """
  Standard error stream (`asyncio.StreamReader`) or `None` if the process was created with `stderr=None`.
  """

  pid: int
  """
  Process identification number (PID).
  """

  returncode: int | None
  """
  Return code of the process when it exits.
  """

  async def wait(self) -> int:
    """Wait for the child process to terminate."""
    ...

  def send_signal(self, signal: int) -> None:
    """
    Sends the signal *signal* to the child process.
    """
    ...

  def terminate(self) -> None:
    """
    Stop the child process.
    """
    ...

  def kill(self) -> None:
    """
    Kill the child process.
    """
    ...

  async def communicate(self, input: bytes | bytearray | memoryview | None=None) -> tuple[bytes, bytes]:
    """Call `await obj.communicate(input)` on a `Process` instance. The annotated result is `tuple[bytes, bytes]`."""
    ...

async def create_subprocess_shell(cmd: str | bytes, stdin: int | IO[Any] | None=None, stdout: int | IO[Any] | None=None, stderr: int | IO[Any] | None=None, limit: int=65536, *, universal_newlines: Literal[False]=False, shell: Literal[True]=True, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, executable: StrOrBytesPath | None=None, preexec_fn: Callable[[], Any] | None=None, close_fds: bool=True, cwd: StrOrBytesPath | None=None, env: subprocess._ENV | None=None, startupinfo: Any | None=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), group: None | str | int=None, extra_groups: None | Collection[str | int]=None, user: None | str | int=None, umask: int=-1, process_group: int | None=None, pipesize: int=-1) -> Process:
  """
  Run the *cmd* shell command.
  """
  ...

async def create_subprocess_exec(program: StrOrBytesPath, *args: StrOrBytesPath, stdin: int | IO[Any] | None=None, stdout: int | IO[Any] | None=None, stderr: int | IO[Any] | None=None, limit: int=65536, universal_newlines: Literal[False]=False, shell: Literal[False]=False, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, executable: StrOrBytesPath | None=None, preexec_fn: Callable[[], Any] | None=None, close_fds: bool=True, cwd: StrOrBytesPath | None=None, env: subprocess._ENV | None=None, startupinfo: Any | None=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), group: None | str | int=None, extra_groups: None | Collection[str | int]=None, user: None | str | int=None, umask: int=-1, process_group: int | None=None, pipesize: int=-1) -> Process:
  """
  Create a subprocess.
  """
  ...

async def create_subprocess_shell(cmd: str | bytes, stdin: int | IO[Any] | None=None, stdout: int | IO[Any] | None=None, stderr: int | IO[Any] | None=None, limit: int=65536, *, universal_newlines: Literal[False]=False, shell: Literal[True]=True, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, executable: StrOrBytesPath | None=None, preexec_fn: Callable[[], Any] | None=None, close_fds: bool=True, cwd: StrOrBytesPath | None=None, env: subprocess._ENV | None=None, startupinfo: Any | None=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), group: None | str | int=None, extra_groups: None | Collection[str | int]=None, user: None | str | int=None, umask: int=-1, pipesize: int=-1) -> Process:
  """
  Run the *cmd* shell command.
  """
  ...

async def create_subprocess_exec(program: StrOrBytesPath, *args: StrOrBytesPath, stdin: int | IO[Any] | None=None, stdout: int | IO[Any] | None=None, stderr: int | IO[Any] | None=None, limit: int=65536, universal_newlines: Literal[False]=False, shell: Literal[False]=False, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, executable: StrOrBytesPath | None=None, preexec_fn: Callable[[], Any] | None=None, close_fds: bool=True, cwd: StrOrBytesPath | None=None, env: subprocess._ENV | None=None, startupinfo: Any | None=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), group: None | str | int=None, extra_groups: None | Collection[str | int]=None, user: None | str | int=None, umask: int=-1, pipesize: int=-1) -> Process:
  """
  Create a subprocess.
  """
  ...
