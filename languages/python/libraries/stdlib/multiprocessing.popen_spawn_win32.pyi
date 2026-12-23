"""
Import `multiprocessing.popen_spawn_win32` for popen spawn win32 support. Its public interface includes `Popen`.
"""

TERMINATE: int
"""
Reference `multiprocessing.popen_spawn_win32.TERMINATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.popen_spawn_win32, 'TERMINATE')` on other platforms.
"""

WINEXE: bool
"""
Reference `multiprocessing.popen_spawn_win32.WINEXE` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.popen_spawn_win32, 'WINEXE')` on other platforms.
"""

WINSERVICE: bool
"""
Reference `multiprocessing.popen_spawn_win32.WINSERVICE` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.popen_spawn_win32, 'WINSERVICE')` on other platforms.
"""

WINENV: bool
"""
Reference `multiprocessing.popen_spawn_win32.WINENV` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.popen_spawn_win32, 'WINENV')` on other platforms.
"""

class Popen:
  """
  Start a subprocess to run the code of a process object
  """

  finalizer: Finalize
  """
  Read `value.finalizer` on a `Popen` instance. The annotated type is `Finalize`.
  """

  method: ClassVar[str]
  """
  Class attribute. Access it on the class with `multiprocessing.popen_spawn_win32.Popen.method`.
  """

  pid: int
  """
  Read `value.pid` on a `Popen` instance. The annotated type is `int`.
  """

  returncode: int | None
  """
  Read `value.returncode` on a `Popen` instance. Handle `None` before using the value.
  """

  sentinel: int
  """
  Read `value.sentinel` on a `Popen` instance. The annotated type is `int`.
  """

  def duplicate_for_child(self, handle: int) -> int:
    """
    Duplicate for child for `Popen`. For a `Popen` instance, call `obj.duplicate_for_child(handle)`.
    """
    ...

  def wait(self, timeout: float | None=None) -> int | None:
    """
    Wait until the result is available or until *timeout* seconds pass.
    """
    ...

  def poll(self) -> int | None:
    """
    Returns `self.wait(timeout=0)`.
    """
    ...

  def terminate(self) -> None:
    """
    Terminate the process. On POSIX this is done using the `signal.SIGTERM` signal; on Windows `!TerminateProcess` is used. Note that exit handlers and finally clauses, etc., will not be executed.
    """
    ...

  kill: terminate
  """
  Declared as `kill = terminate`.
  """

  def close(self) -> None:
    """
    Delegates to `self.finalizer()`.
    """
    ...
