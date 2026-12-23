"""
Class for profiling Python code.
"""

def run(statement: str, filename: str | None=None, sort: str | int=-1) -> None:
  """
  Run statement under profiler optionally saving results in filename
  """
  ...

def runctx(statement: str, globals: dict[str, Any], locals: Mapping[str, Any], filename: str | None=None, sort: str | int=-1) -> None:
  """
  Run statement under profiler, supplying your own globals and locals, optionally saving results in filename.
  """
  ...

class Profile:
  """
  Profiler class.
  """

  bias: int
  """
  Read `value.bias` on a `Profile` instance. The annotated type is `int`.
  """

  stats: dict[_Label, tuple[int, int, int, int, dict[_Label, tuple[int, int, int, int]]]]
  """
  Read `value.stats` on a `Profile` instance. The annotated type is `dict[_Label, tuple[int, int, int, int, dict[_Label, tuple[int, int, int, int]]]]`.
  """

  def set_cmd(self, cmd: str) -> None:
    """
    Set command for `Profile`.
    """
    ...

  def simulate_call(self, name: str) -> None:
    """
    Simulate call for `Profile`. For a `Profile` instance, call `obj.simulate_call(name)`.
    """
    ...

  def simulate_cmd_complete(self) -> None:
    """
    Simulate command complete using `Profile`. Use `profile.Profile.simulate_cmd_complete` from `profile`.
    """
    ...

  def print_stats(self, sort: str | int=-1) -> None:
    """
    Create a `pstats.Stats` object based on the current profile and print the results to stdout.
    """
    ...

  def dump_stats(self, file: StrOrBytesPath) -> None:
    """
    Write the results of the current profile to *filename*.
    """
    ...

  def create_stats(self) -> None:
    """
    Stop collecting profiling data and record the results internally as the current profile.
    """
    ...

  def snapshot_stats(self) -> None:
    """
    Snapshot stats using `Profile`. Use `profile.Profile.snapshot_stats` from `profile`.
    """
    ...

  def run(self, cmd: str) -> Profile:
    """
    Profile the cmd via `exec`.
    """
    ...

  def runctx(self, cmd: str, globals: dict[str, Any], locals: Mapping[str, Any]) -> Profile:
    """
    Profile the cmd via `exec` with the specified global and local environment.
    """
    ...

  def runcall(self, func: Callable[_P, _T], /, *args: _P.args, **kw: _P.kwargs) -> _T:
    """
    Profile `func(*args, **kwargs)`
    """
    ...

  def calibrate(self, m: int, verbose: int=0) -> float:
    """
    Calibrate for `Profile`. For a `Profile` instance, call `obj.calibrate(m, verbose)`.
    """
    ...
