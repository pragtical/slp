"""
Python interface for the 'lsprof' profiler. Compatible with the 'profile' module.
"""

def run(statement: str, filename: str | None=None, sort: str | int=-1) -> None:
  """
  Returns `_pyprofile._Utils(Profile).run(statement, filename, sort)`.
  """
  ...

def runctx(statement: str, globals: dict[str, Any], locals: Mapping[str, Any], filename: str | None=None, sort: str | int=-1) -> None:
  """
  Returns `_pyprofile._Utils(Profile).runctx(statement, globals, locals, filename, sort)`.
  """
  ...

class Profile:
  """
  Builds a profiler object using the specified timer function. The default timer is a fast built-in one based on real time. For custom timer functions returning integers, timeunit can be a float specifying a scale (i.e. how long each integer unit is, in seconds).
  """

  stats: dict[_Label, tuple[int, int, int, int, dict[_Label, tuple[int, int, int, int]]]]
  """
  Read `value.stats` on a `Profile` instance. The annotated type is `dict[_Label, tuple[int, int, int, int, dict[_Label, tuple[int, int, int, int]]]]`.
  """

  def print_stats(self, sort: str | int=-1) -> None:
    """
    Display stats for `Profile`.
    """
    ...

  def dump_stats(self, file: StrOrBytesPath) -> None:
    """
    Serialize stats for `Profile`.
    """
    ...

  def create_stats(self) -> None:
    """
    Create stats for `Profile`.
    """
    ...

  def snapshot_stats(self) -> None:
    """
    Snapshot stats using `Profile`. Use `cProfile.Profile.snapshot_stats` from `cProfile`.
    """
    ...

  def run(self, cmd: str) -> Profile:
    """
    Execute the operation configured on `Profile`.
    """
    ...

  def runctx(self, cmd: str, globals: dict[str, Any], locals: Mapping[str, Any]) -> Profile:
    """
    Runctx for `Profile`. For a `Profile` instance, call `obj.runctx(cmd, globals, locals)`.
    """
    ...

  def runcall(self, func: Callable[_P, _T], /, *args: _P.args, **kw: _P.kwargs) -> _T:
    """
    Runcall using `Profile`. The result is returned as `_T`.
    """
    ...

def label(code: str | CodeType) -> _Label:
  """
  Label for `cProfile`. Call `cProfile.label(code)`.
  """
  ...
