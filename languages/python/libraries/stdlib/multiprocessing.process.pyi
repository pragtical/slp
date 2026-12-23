"""
Import `multiprocessing.process` for process support. Its public interface includes `BaseProcess`, `current_process`, `active_children` and `parent_process`.
"""

class BaseProcess:
  """
  Process objects represent activity that is run in a separate process
  """

  name: str
  """
  Read `value.name` on a `BaseProcess` instance. The annotated type is `str`.
  """

  daemon: bool
  """
  Read `value.daemon` on a `BaseProcess` instance. The annotated type is `bool`.
  """

  authkey: bytes
  """
  Read `value.authkey` on a `BaseProcess` instance. The annotated type is `bytes`.
  """

  def run(self) -> None:
    """
    Method to be run in sub-process; can be overridden in sub-class
    """
    ...

  def start(self) -> None:
    """
    Start child process
    """
    ...

  def interrupt(self) -> None:
    """
    Terminate process; sends SIGINT signal
    """
    ...

  def terminate(self) -> None:
    """
    Terminate process; sends SIGTERM signal or uses TerminateProcess()
    """
    ...

  def kill(self) -> None:
    """
    Terminate process; sends SIGKILL signal or uses TerminateProcess()
    """
    ...

  def close(self) -> None:
    """
    Close the Process object.
    """
    ...

  def join(self, timeout: float | None=None) -> None:
    """
    Wait until child process terminates
    """
    ...

  def is_alive(self) -> bool:
    """
    Return whether process is alive
    """
    ...

  exitcode: int | None
  """
  Return exit code of process or `None` if it has yet to stop
  """

  ident: int | None
  """
  Return identifier (PID) of process or `None` if it has yet to start
  """

  pid: int | None
  """
  Return identifier (PID) of process or `None` if it has yet to start
  """

  sentinel: int
  """
  Return a file descriptor (Unix) or handle (Windows) suitable for waiting for process termination.
  """

def current_process() -> BaseProcess:
  """
  Return process object representing the current process
  """
  ...

def active_children() -> list[BaseProcess]:
  """
  Return list of process objects corresponding to live child processes
  """
  ...

def parent_process() -> BaseProcess | None:
  """
  Return process object representing the parent process
  """
  ...
