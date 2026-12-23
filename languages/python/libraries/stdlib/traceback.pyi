"""
Extract, format and print information about Python stack traces.
"""

def print_tb(tb: TracebackType | None, limit: int | None=None, file: SupportsWrite[str] | None=None) -> None:
  """
  Print up to 'limit' stack trace entries from the traceback 'tb'.
  """
  ...

def print_exception(exc: type[BaseException] | None, /, value: BaseException | None=..., tb: TracebackType | None=..., limit: int | None=None, file: SupportsWrite[str] | None=None, chain: bool=True) -> None:
  """
  Print exception up to 'limit' stack trace entries from 'tb' to 'file'.
  """
  ...

def print_exception(exc: BaseException, /, *, limit: int | None=None, file: SupportsWrite[str] | None=None, chain: bool=True) -> None:
  """
  Print exception up to 'limit' stack trace entries from 'tb' to 'file'.
  """
  ...

def format_exception(exc: type[BaseException] | None, /, value: BaseException | None=..., tb: TracebackType | None=..., limit: int | None=None, chain: bool=True) -> list[str]:
  """
  Format a stack trace and the exception information.
  """
  ...

def format_exception(exc: BaseException, /, *, limit: int | None=None, chain: bool=True) -> list[str]:
  """
  Format a stack trace and the exception information.
  """
  ...

def print_exc(limit: int | None=None, file: SupportsWrite[str] | None=None, chain: bool=True) -> None:
  """
  Shorthand for 'print_exception(sys.exception(), limit=limit, file=file, chain=chain)'.
  """
  ...

def print_last(limit: int | None=None, file: SupportsWrite[str] | None=None, chain: bool=True) -> None:
  """
  This is a shorthand for 'print_exception(sys.last_exc, limit=limit, file=file, chain=chain)'.
  """
  ...

def print_stack(f: FrameType | None=None, limit: int | None=None, file: SupportsWrite[str] | None=None) -> None:
  """
  Print a stack trace from its invocation point.
  """
  ...

def extract_tb(tb: TracebackType | None, limit: int | None=None) -> StackSummary:
  """
  Return a StackSummary object representing a list of pre-processed entries from traceback.
  """
  ...

def extract_stack(f: FrameType | None=None, limit: int | None=None) -> StackSummary:
  """
  Extract the raw traceback from the current stack frame.
  """
  ...

def format_list(extracted_list: Iterable[FrameSummary | _FrameSummaryTuple]) -> list[str]:
  """
  Format a list of tuples or FrameSummary objects for printing.
  """
  ...

def print_list(extracted_list: Iterable[FrameSummary | _FrameSummaryTuple], file: SupportsWrite[str] | None=None) -> None:
  """
  Print the list of tuples as returned by extract_tb() or extract_stack() as a formatted stack trace to the given file.
  """
  ...

def format_exception_only(exc: BaseException | None, /, *, show_group: bool=False) -> list[str]:
  """
  Format the exception part of a traceback.
  """
  ...

def format_exception_only(exc: Unused, /, value: BaseException | None, *, show_group: bool=False) -> list[str]:
  """
  Format the exception part of a traceback.
  """
  ...

def format_exception_only(exc: BaseException | None, /) -> list[str]:
  """
  Format the exception part of a traceback.
  """
  ...

def format_exception_only(exc: Unused, /, value: BaseException | None) -> list[str]:
  """
  Format the exception part of a traceback.
  """
  ...

def format_exc(limit: int | None=None, chain: bool=True) -> str:
  """
  Like print_exc() but return a string.
  """
  ...

def format_tb(tb: TracebackType | None, limit: int | None=None) -> list[str]:
  """
  A shorthand for 'format_list(extract_tb(tb, limit))'.
  """
  ...

def format_stack(f: FrameType | None=None, limit: int | None=None) -> list[str]:
  """
  Shorthand for 'format_list(extract_stack(f, limit))'.
  """
  ...

def clear_frames(tb: TracebackType | None) -> None:
  """
  Clear all references to local variables in the frames of a traceback.
  """
  ...

def walk_stack(f: FrameType | None) -> Iterator[tuple[FrameType, int]]:
  """
  Walk a stack yielding the frame and line number for each frame.
  """
  ...

def walk_tb(tb: TracebackType | None) -> Iterator[tuple[FrameType, int]]:
  """
  Walk a traceback yielding the frame and line number for each frame.
  """
  ...

class TracebackException:
  """
  An exception ready for rendering.
  """

  exceptions: list[TracebackException] | None
  """
  If `self` represents an `ExceptionGroup`, this field holds a list of
  """

  stack: StackSummary
  """
  A `StackSummary` representing the traceback.
  """

  filename: str
  """
  For syntax errors - the file name where the error occurred.
  """

  lineno: str | None
  """
  For syntax errors - the line number where the error occurred.
  """

  end_lineno: str | None
  """
  For syntax errors - the end line number where the error occurred. Can be `None` if not present.
  """

  text: str
  """
  For syntax errors - the text where the error occurred.
  """

  offset: int
  """
  For syntax errors - the offset into the text where the error occurred.
  """

  end_offset: int | None
  """
  For syntax errors - the end offset into the text where the error occurred. Can be `None` if not present.
  """

  msg: str
  """
  For syntax errors - the compiler error message.
  """

  exc_type_str: str
  """
  String display of the class of the original exception.
  """

  exc_type: type[BaseException] | None
  """
  The class of the original exception.
  """

  exc_type: type[BaseException]
  """
  The class of the original exception.
  """

  def from_exception(self, exc: BaseException, *, limit: int | None=None, lookup_lines: bool=True, capture_locals: bool=False, compact: bool=False, max_group_width: int=15, max_group_depth: int=10) -> TracebackException:
    """
    Create a TracebackException from an exception.
    """
    ...

  def from_exception(self, exc: BaseException, *, limit: int | None=None, lookup_lines: bool=True, capture_locals: bool=False, compact: bool=False) -> TracebackException:
    """
    Create a TracebackException from an exception.
    """
    ...

  def format(self, *, chain: bool=True, _ctx: _ExceptionPrintContext | None=None) -> Generator[str]:
    """
    Format the exception.
    """
    ...

  def format(self, *, chain: bool=True) -> Generator[str]:
    """
    Format the exception.
    """
    ...

  def format_exception_only(self, *, show_group: bool=False, _depth: int=0) -> Generator[str]:
    """
    Format the exception part of the traceback.
    """
    ...

  def format_exception_only(self) -> Generator[str]:
    """
    Format the exception part of the traceback.
    """
    ...

  def print(self, *, file: SupportsWrite[str] | None=None, chain: bool=True) -> None:
    """
    Print the result of self.format(chain=chain) to 'file'.
    """
    ...

class FrameSummary:
  """
  Information about a single frame from a traceback.
  """

  end_lineno: int | None
  """
  The last line number of the source code for this frame. By default, it is set to `lineno` and indexation starts from 1.
  """

  colno: int | None
  """
  The column number of the source code for this frame. By default, it is `None` and indexation starts from 0.
  """

  end_colno: int | None
  """
  The last column number of the source code for this frame. By default, it is `None` and indexation starts from 0.
  """

  filename: str
  """
  The filename of the source code for this frame. Equivalent to accessing
  """

  lineno: int | None
  """
  The line number of the source code for this frame.
  """

  name: str
  """
  Equivalent to accessing f.f_code.co_name on a frame object *f*.
  """

  locals: dict[str, str] | None
  """
  Read `value.locals` on a `FrameSummary` instance. Handle `None` before using the value.
  """

  line: str | None
  """
  A string representing the source code for this frame, with leading and trailing whitespace stripped. If the source is not available, it is `None`.
  """

class StackSummary:
  """
  A list of FrameSummary objects, representing a stack of frames.
  """

  def extract(self, frame_gen: Iterable[tuple[FrameType, int]], *, limit: int | None=None, lookup_lines: bool=True, capture_locals: bool=False) -> StackSummary:
    """
    Create a StackSummary from a traceback or stack object.
    """
    ...

  def from_list(self, a_list: Iterable[FrameSummary | _FrameSummaryTuple]) -> StackSummary:
    """
    Create a StackSummary object from a supplied list of FrameSummary objects or old-style list of tuples.
    """
    ...

  def format_frame_summary(self, frame_summary: FrameSummary) -> str:
    """
    Format the lines for a single FrameSummary.
    """
    ...

  def format(self) -> list[str]:
    """
    Format the stack ready for printing.
    """
    ...
