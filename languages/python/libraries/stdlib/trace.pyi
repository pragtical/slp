"""
program/module to trace Python program or function execution
"""

class CoverageResults:
  """
  A container for coverage results, created by `Trace.results`.  Should not be created directly by the user.
  """

  counts: dict[tuple[str, int], int]
  """
  Read `value.counts` on a `CoverageResults` instance. The annotated type is `dict[tuple[str, int], int]`.
  """

  counter: dict[tuple[str, int], int]
  """
  Read `value.counter` on a `CoverageResults` instance. The annotated type is `dict[tuple[str, int], int]`.
  """

  calledfuncs: dict[_FileModuleFunction, int]
  """
  Read `value.calledfuncs` on a `CoverageResults` instance. The annotated type is `dict[_FileModuleFunction, int]`.
  """

  callers: dict[tuple[_FileModuleFunction, _FileModuleFunction], int]
  """
  Read `value.callers` on a `CoverageResults` instance. The annotated type is `dict[tuple[_FileModuleFunction, _FileModuleFunction], int]`.
  """

  inifile: StrPath | None
  """
  Read `value.inifile` on a `CoverageResults` instance. Handle `None` before using the value.
  """

  outfile: StrPath | None
  """
  Read `value.outfile` on a `CoverageResults` instance. Handle `None` before using the value.
  """

  def update(self, other: CoverageResults) -> None:
    """
    Merge in the data from another CoverageResults
    """
    ...

  def write_results(self, show_missing: bool=True, summary: bool=False, coverdir: StrPath | None=None, *, ignore_missing_files: bool=False) -> None:
    """
    Write the coverage results.
    """
    ...

  def write_results(self, show_missing: bool=True, summary: bool=False, coverdir: StrPath | None=None) -> None:
    """
    Write the coverage results.
    """
    ...

  def write_results_file(self, path: StrPath, lines: Sequence[str], lnotab: Any, lines_hit: Mapping[int, int], encoding: str | None=None) -> tuple[int, int]:
    """
    Return a coverage results file in path.
    """
    ...

  def is_ignored_filename(self, filename: str) -> bool:
    """
    Return True if the filename does not refer to a file we want to have reported.
    """
    ...

class Trace:
  """
  Create an object to trace execution of a single statement or expression.  All parameters are optional.  *count* enables counting of line numbers.  *trace* enables line execution tracing.  *countfuncs* enables listing of the functions called during the run.  *countcallers* enables call relationship tracking.  *ignoremods* is a list of modules or packages to ignore. *ignoredirs* is a list of directories whose modules or packages should be ignored.
  """

  inifile: StrPath | None
  """
  Read `value.inifile` on a `Trace` instance. Handle `None` before using the value.
  """

  outfile: StrPath | None
  """
  Read `value.outfile` on a `Trace` instance. Handle `None` before using the value.
  """

  ignore: _Ignore
  """
  Read `value.ignore` on a `Trace` instance. The annotated type is `_Ignore`.
  """

  counts: dict[str, int]
  """
  Read `value.counts` on a `Trace` instance. The annotated type is `dict[str, int]`.
  """

  pathtobasename: dict[Incomplete, Incomplete]
  """
  Read `value.pathtobasename` on a `Trace` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  donothing: int
  """
  Read `value.donothing` on a `Trace` instance. The annotated type is `int`.
  """

  trace: int
  """
  Read `value.trace` on a `Trace` instance. The annotated type is `int`.
  """

  start_time: int | None
  """
  Read `value.start_time` on a `Trace` instance. Handle `None` before using the value.
  """

  globaltrace: TraceFunction
  """
  Read `value.globaltrace` on a `Trace` instance. The annotated type is `TraceFunction`.
  """

  localtrace: TraceFunction
  """
  Read `value.localtrace` on a `Trace` instance. The annotated type is `TraceFunction`.
  """

  def run(self, cmd: str | types.CodeType) -> None:
    """
    Execute the command and gather statistics from the execution with the current tracing parameters.  *cmd* must be a string or code object, suitable for passing into `exec`.
    """
    ...

  def runctx(self, cmd: str | types.CodeType, globals: Mapping[str, Any] | None=None, locals: Mapping[str, Any] | None=None) -> None:
    """
    Execute the command and gather statistics from the execution with the current tracing parameters, in the defined global and local environments.  If not defined, *globals* and *locals* default to empty dictionaries.
    """
    ...

  def runfunc(self, func: Callable[_P, _T], /, *args: _P.args, **kw: _P.kwargs) -> _T:
    """
    Call *func* with the given arguments under control of the `Trace` object with the current tracing parameters.
    """
    ...

  def file_module_function_of(self, frame: types.FrameType) -> _FileModuleFunction:
    """
    File module function of for `Trace`. For a `Trace` instance, call `obj.file_module_function_of(frame)`.
    """
    ...

  def globaltrace_trackcallers(self, frame: types.FrameType, why: str, arg: Any) -> None:
    """
    Handler for call events.
    """
    ...

  def globaltrace_countfuncs(self, frame: types.FrameType, why: str, arg: Any) -> None:
    """
    Handler for call events.
    """
    ...

  def globaltrace_lt(self, frame: types.FrameType, why: str, arg: Any) -> None:
    """
    Handler for call events.
    """
    ...

  def localtrace_trace_and_count(self, frame: types.FrameType, why: str, arg: Any) -> TraceFunction:
    """
    Localtrace trace and count for `Trace`. For a `Trace` instance, call `obj.localtrace_trace_and_count(frame, why, arg)`.
    """
    ...

  def localtrace_trace(self, frame: types.FrameType, why: str, arg: Any) -> TraceFunction:
    """
    Localtrace trace for `Trace`. For a `Trace` instance, call `obj.localtrace_trace(frame, why, arg)`.
    """
    ...

  def localtrace_count(self, frame: types.FrameType, why: str, arg: Any) -> TraceFunction:
    """
    Localtrace count for `Trace`. For a `Trace` instance, call `obj.localtrace_count(frame, why, arg)`.
    """
    ...

  def results(self) -> CoverageResults:
    """
    Return a `CoverageResults` object that contains the cumulative results of all previous calls to `run`, `runctx` and `runfunc` for the given `Trace` instance.  Does not reset the accumulated trace results.
    """
    ...
