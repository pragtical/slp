"""
Import `profiling.tracing` for tracing support. Its public interface includes `label`.
"""

def label(code: str | CodeType) -> _Label:
  """
  Label for `tracing`. For a `tracing` instance, call `obj.label(code)`.
  """
  ...

class Profile:
  """
  Use `profiling.tracing.Profile` in annotations or in `isinstance(value, profiling.tracing.Profile)` for runtime classes.
  """

  stats: dict[_Label, tuple[int, int, int, int, dict[_Label, tuple[int, int, int, int]]]]
  """
  Read `value.stats` on a `Profile` instance. The annotated type is `dict[_Label, tuple[int, int, int, int, dict[_Label, tuple[int, int, int, int]]]]`.
  """

  def print_stats(self, sort: str | int=-1) -> None:
    """
    Call `obj.print_stats(sort)` on a `Profile` instance. The operation returns no value.
    """
    ...

  def dump_stats(self, file: StrOrBytesPath) -> None:
    """
    Call `obj.dump_stats(file)` on a `Profile` instance. The operation returns no value.
    """
    ...

  def create_stats(self) -> None:
    """
    Call `obj.create_stats()` on a `Profile` instance. The operation returns no value.
    """
    ...

  def snapshot_stats(self) -> None:
    """
    Call `obj.snapshot_stats()` on a `Profile` instance. The operation returns no value.
    """
    ...

  def run(self, cmd: str) -> Profile:
    """
    Call `obj.run(cmd)` on a `Profile` instance. The annotated result is `Profile`.
    """
    ...

  def runctx(self, cmd: str, globals: dict[str, Any], locals: Mapping[str, Any]) -> Profile:
    """
    Call `obj.runctx(cmd, globals, locals)` on a `Profile` instance. The annotated result is `Profile`.
    """
    ...

  def runcall(self, func: Callable[_P, _T], /, *args: _P.args, **kw: _P.kwargs) -> _T:
    """
    Call `obj.runcall(func)` on a `Profile` instance. The annotated result is `_T`.
    """
    ...

def run(statement: str, filename: str | None=None, sort: str | int=-1) -> None:
  """
  Call `profiling.tracing.run(statement, filename, sort)`. The operation returns no value.
  """
  ...

def runctx(statement: str, globals: dict[str, Any], locals: Mapping[str, Any], filename: str | None=None, sort: str | int=-1) -> None:
  """
  Call `profiling.tracing.runctx(statement, globals, locals, filename, sort)`. The operation returns no value.
  """
  ...
