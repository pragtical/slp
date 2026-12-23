"""
Introspection utils for tasks call graphs.
"""

class FrameCallGraphEntry:
  """
  Represents frame call graph entry in `asyncio.graph`. Refer to it as `asyncio.graph.FrameCallGraphEntry` in annotations and type checks.
  """

  frame: FrameType
  """
  Read `value.frame` on a `FrameCallGraphEntry` instance. The annotated type is `FrameType`.
  """

class FutureCallGraph:
  """
  Represents future call graph in `asyncio.graph`. Returned by `graph.capture_call_graph()`.
  """

  future: Future[Any]
  """
  Read `value.future` on a `FutureCallGraph` instance. The annotated type is `Future[Any]`.
  """

  call_stack: tuple[FrameCallGraphEntry, ...]
  """
  Read `value.call_stack` on a `FutureCallGraph` instance. The annotated type is `tuple[FrameCallGraphEntry, ...]`.
  """

  awaited_by: tuple[FutureCallGraph, ...]
  """
  Read `value.awaited_by` on a `FutureCallGraph` instance. The annotated type is `tuple[FutureCallGraph, ...]`.
  """

def capture_call_graph(future: None=None, /, *, depth: int=1, limit: int | None=None) -> FutureCallGraph | None:
  """
  Capture the async call graph for the current task or the provided Future.
  """
  ...

def capture_call_graph(future: Future[Any], /, *, depth: int=1, limit: int | None=None) -> FutureCallGraph | None:
  """
  Capture the async call graph for the current task or the provided Future.
  """
  ...

def format_call_graph(future: Future[Any] | None=None, /, *, depth: int=1, limit: int | None=None) -> str:
  """
  Return the async call graph as a string for `future`.
  """
  ...

def print_call_graph(future: Future[Any] | None=None, /, *, file: SupportsWrite[str] | None=None, depth: int=1, limit: int | None=None) -> None:
  """
  Print the async call graph for the current task or the provided Future.
  """
  ...
