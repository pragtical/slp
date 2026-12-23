"""
Import `multiprocessing.popen_fork` for popen fork support. Its public interface includes `Popen`.
"""

class Popen:
  """
  Represents popen in `multiprocessing.popen_fork`. Pass to `context.set_spawning_popen()`.
  """

  finalizer: Finalize | None
  """
  Read `value.finalizer` on a `Popen` instance. Handle `None` before using the value.
  """

  method: ClassVar[str]
  """
  Class attribute. Access it on the class with `multiprocessing.popen_fork.Popen.method`.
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

  def duplicate_for_child(self, fd: int) -> int:
    """
    Duplicate for child for `Popen`. For a `Popen` instance, call `obj.duplicate_for_child(fd)`.
    """
    ...

  def poll(self, flag: int=1) -> int | None:
    """
    Return whether there is any data available to be read.
    """
    ...

  def wait(self, timeout: float | None=None) -> int | None:
    """
    Wait until the result is available or until *timeout* seconds pass.
    """
    ...

  def interrupt(self) -> None:
    """
    Delegates to `self._send_signal(signal.SIGINT)`.
    """
    ...

  def terminate(self) -> None:
    """
    Delegates to `self._send_signal(signal.SIGTERM)`.
    """
    ...

  def kill(self) -> None:
    """
    Delegates to `self._send_signal(signal.SIGKILL)`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `Popen` and release the resources associated with this instance.
    """
    ...
