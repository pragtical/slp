"""
Implements ProcessPoolExecutor.
"""

EXTRA_QUEUED_CALLS: int
"""
Declared as `EXTRA_QUEUED_CALLS = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

class BrokenProcessPool(BrokenExecutor):
  """
  Raised when a process in a ProcessPoolExecutor terminated abruptly while a future was in the running state.
  """

class ProcessPoolExecutor(Executor):
  """
  Extends `Executor` for process pool executor. Use `kill_workers` and `terminate_workers` to work with an instance.
  """

  def kill_workers(self) -> None:
    """
    Attempts to kill the executor's workers. Iterates through all of the current worker processes and kills each one that is still alive.
    """
    ...

  def terminate_workers(self) -> None:
    """
    Attempts to terminate the executor's workers. Iterates through all of the current worker processes and terminates each one that is still alive.
    """
    ...
