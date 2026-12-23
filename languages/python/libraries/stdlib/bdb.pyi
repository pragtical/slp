"""
Debugger basics
"""

GENERATOR_AND_COROUTINE_FLAGS: int
"""
Reference `bdb.GENERATOR_AND_COROUTINE_FLAGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(bdb, 'GENERATOR_AND_COROUTINE_FLAGS')` on other platforms.
"""

class BdbQuit(Exception):
  """
  Exception to give up completely.
  """

class Bdb:
  """
  Generic Python debugger base class.
  """

  skip: set[str] | None
  """
  Read `value.skip` on a `Bdb` instance. Handle `None` before using the value.
  """

  breaks: dict[str, list[int]]
  """
  Read `value.breaks` on a `Bdb` instance. The annotated type is `dict[str, list[int]]`.
  """

  fncache: dict[str, str]
  """
  Read `value.fncache` on a `Bdb` instance. The annotated type is `dict[str, str]`.
  """

  frame_returning: FrameType | None
  """
  Read `value.frame_returning` on a `Bdb` instance. Handle `None` before using the value.
  """

  botframe: FrameType | None
  """
  Read `value.botframe` on a `Bdb` instance. Handle `None` before using the value.
  """

  quitting: bool
  """
  Read `value.quitting` on a `Bdb` instance. The annotated type is `bool`.
  """

  stopframe: FrameType | None
  """
  Read `value.stopframe` on a `Bdb` instance. Handle `None` before using the value.
  """

  returnframe: FrameType | None
  """
  Read `value.returnframe` on a `Bdb` instance. Handle `None` before using the value.
  """

  stoplineno: int
  """
  Read `value.stoplineno` on a `Bdb` instance. The annotated type is `int`.
  """

  backend: _Backend
  """
  Read `value.backend` on a `Bdb` instance. The annotated type is `_Backend`.
  """

  def canonic(self, filename: str) -> str:
    """
    Return canonical form of filename.
    """
    ...

  def reset(self) -> None:
    """
    Set values of attributes as ready to start debugging.
    """
    ...

  def set_enterframe(self, frame: FrameType) -> Iterator[None]:
    """
    Set enterframe for `Bdb`.
    """
    ...

  def trace_dispatch(self, frame: FrameType, event: str, arg: Any) -> TraceFunction:
    """
    Dispatch a trace function for debugged frames based on the event.
    """
    ...

  def dispatch_line(self, frame: FrameType) -> TraceFunction:
    """
    Invoke user function and return trace function for line event.
    """
    ...

  def dispatch_call(self, frame: FrameType, arg: None) -> TraceFunction:
    """
    Invoke user function and return trace function for call event.
    """
    ...

  def dispatch_return(self, frame: FrameType, arg: Any) -> TraceFunction:
    """
    Invoke user function and return trace function for return event.
    """
    ...

  def dispatch_exception(self, frame: FrameType, arg: ExcInfo) -> TraceFunction:
    """
    Invoke user function and return trace function for exception event.
    """
    ...

  def dispatch_opcode(self, frame: FrameType, arg: Unused) -> Callable[[FrameType, str, Any], TraceFunction]:
    """
    Invoke user function and return trace function for opcode event. If the debugger stops on the current opcode, invoke self.user_opcode(). Raise BdbQuit if self.quitting is set. Return self.trace_dispatch to continue tracing in this scope.
    """
    ...

  def is_skipped_module(self, module_name: str) -> bool:
    """
    Return True if module_name matches any skip pattern.
    """
    ...

  def stop_here(self, frame: FrameType) -> bool:
    """
    Return True if frame is below the starting frame in the stack.
    """
    ...

  def break_here(self, frame: FrameType) -> bool:
    """
    Return True if there is an effective breakpoint for this line.
    """
    ...

  def do_clear(self, arg: Any) -> bool | None:
    """
    Remove temporary breakpoint.
    """
    ...

  def break_anywhere(self, frame: FrameType) -> bool:
    """
    Return True if there is any breakpoint in that frame
    """
    ...

  def user_call(self, frame: FrameType, argument_list: None) -> None:
    """
    Called if we might stop in a function.
    """
    ...

  def user_line(self, frame: FrameType) -> None:
    """
    Called when we stop or break at a line.
    """
    ...

  def user_return(self, frame: FrameType, return_value: Any) -> None:
    """
    Called when a return trap is set here.
    """
    ...

  def user_exception(self, frame: FrameType, exc_info: ExcInfo) -> None:
    """
    Called when we stop on an exception.
    """
    ...

  def set_until(self, frame: FrameType, lineno: int | None=None) -> None:
    """
    Stop when the line with the lineno greater than the current one is reached or when returning from current frame.
    """
    ...

  def user_opcode(self, frame: FrameType) -> None:
    """
    Called when we are about to execute an opcode.
    """
    ...

  def set_step(self) -> None:
    """
    Stop after one line of code.
    """
    ...

  def set_stepinstr(self) -> None:
    """
    Stop before the next instruction.
    """
    ...

  def set_next(self, frame: FrameType) -> None:
    """
    Stop on the next line in or below the given frame.
    """
    ...

  def set_return(self, frame: FrameType) -> None:
    """
    Stop when returning from the given frame.
    """
    ...

  def set_trace(self, frame: FrameType | None=None) -> None:
    """
    Start debugging from frame.
    """
    ...

  def set_continue(self) -> None:
    """
    Stop only at breakpoints or when finished.
    """
    ...

  def set_quit(self) -> None:
    """
    Set quitting attribute to True.
    """
    ...

  def set_break(self, filename: str, lineno: int, temporary: bool=False, cond: str | None=None, funcname: str | None=None) -> str | None:
    """
    Set a new breakpoint for filename:lineno.
    """
    ...

  def clear_break(self, filename: str, lineno: int) -> str | None:
    """
    Delete breakpoints for filename:lineno.
    """
    ...

  def clear_bpbynumber(self, arg: SupportsInt) -> str | None:
    """
    Delete a breakpoint by its index in Breakpoint.bpbynumber.
    """
    ...

  def clear_all_file_breaks(self, filename: str) -> str | None:
    """
    Delete all breakpoints in filename.
    """
    ...

  def clear_all_breaks(self) -> str | None:
    """
    Delete all existing breakpoints.
    """
    ...

  def get_bpbynumber(self, arg: SupportsInt) -> Breakpoint:
    """
    Return a breakpoint by its index in Breakpoint.bybpnumber.
    """
    ...

  def get_break(self, filename: str, lineno: int) -> bool:
    """
    Return True if there is a breakpoint for filename:lineno.
    """
    ...

  def get_breaks(self, filename: str, lineno: int) -> list[Breakpoint]:
    """
    Return all breakpoints for filename:lineno.
    """
    ...

  def get_file_breaks(self, filename: str) -> list[int]:
    """
    Return all lines with breakpoints for filename.
    """
    ...

  def get_all_breaks(self) -> dict[str, list[int]]:
    """
    Return all breakpoints that are set.
    """
    ...

  def get_stack(self, f: FrameType | None, t: TracebackType | None) -> tuple[list[tuple[FrameType, int]], int]:
    """
    Return a list of (frame, lineno) in a stack trace and a size.
    """
    ...

  def format_stack_entry(self, frame_lineno: tuple[FrameType, int], lprefix: str=': ') -> str:
    """
    Return a string with information about a stack entry.
    """
    ...

  def run(self, cmd: str | ReadableBuffer | CodeType, globals: dict[str, Any] | None=None, locals: Mapping[str, object] | None=None) -> None:
    """
    Debug a statement executed via the exec() function.
    """
    ...

  def runctx(self, cmd: str | ReadableBuffer | CodeType, globals: dict[str, Any] | None, locals: Mapping[str, object] | None) -> None:
    """
    For backwards-compatibility. Defers to run().
    """
    ...

  def runeval(self, expr: str | ReadableBuffer | CodeType, globals: dict[str, Any] | None=None, locals: Mapping[str, object] | None=None) -> Any:
    """
    Debug an expression executed via the eval() function.
    """
    ...

  def runcall(self, func: Callable[_P, _T], /, *args: _P.args, **kwds: _P.kwargs) -> _T | None:
    """
    Debug a single function call.
    """
    ...

  def start_trace(self) -> None:
    """
    Start tracing. For `'settrace'` backend, this method is equivalent to `sys.settrace(self.trace_dispatch)`
    """
    ...

  def stop_trace(self) -> None:
    """
    Stop tracing. For `'settrace'` backend, this method is equivalent to `sys.settrace(None)`
    """
    ...

  def disable_current_event(self) -> None:
    """
    Disable the current event.
    """
    ...

  def restart_events(self) -> None:
    """
    Restart all events.
    """
    ...

class Breakpoint:
  """
  Breakpoint class.
  """

  next: int
  """
  Read `value.next` on a `Breakpoint` instance. The annotated type is `int`.
  """

  bplist: dict[tuple[str, int], list[Breakpoint]]
  """
  Dictionary of `Breakpoint` instances indexed by (`file`, `line`) tuples.
  """

  bpbynumber: list[Breakpoint | None]
  """
  Numeric index for a single instance of a `Breakpoint`.
  """

  funcname: str | None
  """
  Function name that defines whether a `Breakpoint` is hit upon entering the function.
  """

  func_first_executable_line: int | None
  """
  Read `value.func_first_executable_line` on a `Breakpoint` instance. Handle `None` before using the value.
  """

  file: str
  """
  File name of the `Breakpoint`.
  """

  line: int
  """
  Line number of the `Breakpoint` within `file`.
  """

  temporary: bool
  """
  `True` if a `Breakpoint` at (file, line) is temporary.
  """

  cond: str | None
  """
  Condition for evaluating a `Breakpoint` at (file, line).
  """

  enabled: bool
  """
  `True` if `Breakpoint` is enabled.
  """

  ignore: int
  """
  Number of times to ignore a `Breakpoint`.
  """

  hits: int
  """
  Count of the number of times a `Breakpoint` has been hit.
  """

  number: int
  """
  Read `value.number` on a `Breakpoint` instance. The annotated type is `int`.
  """

  def clearBreakpoints(self) -> None:
    """
    Clear breakpoints using `Breakpoint`. Use `bdb.Breakpoint.clearBreakpoints` from `bdb`.
    """
    ...

  def deleteMe(self) -> None:
    """
    Delete the breakpoint from the list associated to a file:line.
    """
    ...

  def enable(self) -> None:
    """
    Mark the breakpoint as enabled.
    """
    ...

  def disable(self) -> None:
    """
    Mark the breakpoint as disabled.
    """
    ...

  def bpprint(self, out: IO[str] | None=None) -> None:
    """
    Print the output of bpformat().
    """
    ...

  def bpformat(self) -> str:
    """
    Return a string with information about the breakpoint.
    """
    ...

def checkfuncname(b: Breakpoint, frame: FrameType) -> bool:
  """
  Return True if break should happen here.
  """
  ...

def effective(file: str, line: int, frame: FrameType) -> tuple[Breakpoint, bool] | tuple[None, None]:
  """
  Return (active breakpoint, delete temporary flag) or (None, None) as breakpoint to act upon.
  """
  ...

def set_trace() -> None:
  """
  Start debugging with a Bdb instance from the caller's frame.
  """
  ...
