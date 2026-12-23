"""
Tool for measuring execution time of small code snippets.
"""

default_timer: _Timer
"""
The default timer, which is always time.perf_counter(), returns float seconds. An alternative, time.perf_counter_ns, returns integer nanoseconds.
"""

class Timer:
  """
  Class for timing execution speed of small code snippets.
  """

  def print_exc(self, file: IO[str] | None=None) -> None:
    """
    Helper to print a traceback from the timed code.
    """
    ...

  def timeit(self, number: int=1000000) -> float:
    """
    Time 'number' executions of the main statement.
    """
    ...

  def repeat(self, repeat: int=5, number: int=1000000) -> list[float]:
    """
    Call timeit() a few times.
    """
    ...

  def autorange(self, callback: Callable[[int, float], object] | None=None, target_time: float=0.2) -> tuple[int, float]:
    """
    Return the number of loops and time taken so that total time >= 0.2.
    """
    ...

  def autorange(self, callback: Callable[[int, float], object] | None=None) -> tuple[int, float]:
    """
    Return the number of loops and time taken so that total time >= 0.2.
    """
    ...

def timeit(stmt: _Stmt='pass', setup: _Stmt='pass', timer: _Timer=time.perf_counter, number: int=1000000, globals: dict[str, Any] | None=None) -> float:
  """
  Convenience function to create Timer object and call timeit method.
  """
  ...

def repeat(stmt: _Stmt='pass', setup: _Stmt='pass', timer: _Timer=time.perf_counter, repeat: int=5, number: int=1000000, globals: dict[str, Any] | None=None) -> list[float]:
  """
  Convenience function to create Timer object and call repeat method.
  """
  ...

def main(args: Sequence[str] | None=None, *, _wrap_timer: Callable[[_Timer], _Timer] | None=None) -> None:
  """
  Main program, used when run as a script.
  """
  ...
