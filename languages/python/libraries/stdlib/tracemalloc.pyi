"""
Trace memory allocations.
"""

def get_object_traceback(obj: object) -> Traceback | None:
  """
  Get the traceback where the Python object *obj* was allocated. Return a Traceback instance.
  """
  ...

def take_snapshot() -> Snapshot:
  """
  Take a snapshot of traces of memory blocks allocated by Python.
  """
  ...

class BaseFilter:
  """
  Represents base filter in `tracemalloc`. Refer to it as `tracemalloc.BaseFilter` in annotations and type checks.
  """

  inclusive: bool
  """
  Read `value.inclusive` on a `BaseFilter` instance. The annotated type is `bool`.
  """

class DomainFilter(BaseFilter):
  """
  Filter traces of memory blocks by their address space (domain).
  """

  domain: int
  """
  Address space of a memory block (`int`). Read-only property.
  """

class Filter(BaseFilter):
  """
  Filter on traces of memory blocks.
  """

  domain: int | None
  """
  Address space of a memory block (`int` or `None`).
  """

  lineno: int | None
  """
  Line number (`int`) of the filter. If *lineno* is `None`, the filter matches any line number.
  """

  filename_pattern: str
  """
  Filename pattern of the filter (`str`). Read-only property.
  """

  all_frames: bool
  """
  If *all_frames* is `True`, all frames of the traceback are checked. If *all_frames* is `False`, only the most recent frame is checked.
  """

class Statistic:
  """
  Statistic difference on memory allocations between two Snapshot instance.
  """

  count: int
  """
  Number of memory blocks (`int`).
  """

  size: int
  """
  Total size of memory blocks in bytes (`int`).
  """

  traceback: Traceback
  """
  Traceback where the memory block was allocated, `Traceback` instance.
  """

class StatisticDiff:
  """
  Statistic difference on memory allocations between an old and a new Snapshot instance.
  """

  count: int
  """
  Number of memory blocks in the new snapshot (`int`): `0` if the memory blocks have been released in the new snapshot.
  """

  count_diff: int
  """
  Difference of number of memory blocks between the old and the new snapshots (`int`): `0` if the memory blocks have been allocated in the new snapshot.
  """

  size: int
  """
  Total size of memory blocks in bytes in the new snapshot (`int`): `0` if the memory blocks have been released in the new snapshot.
  """

  size_diff: int
  """
  Difference of total size of memory blocks in bytes between the old and the new snapshots (`int`): `0` if the memory blocks have been allocated in the new snapshot.
  """

  traceback: Traceback
  """
  Traceback where the memory blocks were allocated, `Traceback` instance.
  """

class Frame:
  """
  Frame of a traceback.
  """

  filename: str
  """
  Filename (`str`).
  """

  lineno: int
  """
  Line number (`int`).
  """

class Trace:
  """
  Trace of a memory block.
  """

  domain: int
  """
  Address space of a memory block (`int`). Read-only property.
  """

  size: int
  """
  Size of the memory block in bytes (`int`).
  """

  traceback: Traceback
  """
  Traceback where the memory block was allocated, `Traceback` instance.
  """

class Traceback:
  """
  Sequence of Frame instances sorted from the oldest frame to the most recent frame.
  """

  total_nframe: int | None
  """
  Total number of frames that composed the traceback before truncation. This attribute can be set to `None` if the information is not available.
  """

  def format(self, limit: int | None=None, most_recent_first: bool=False) -> list[str]:
    """
    Format the traceback as a list of lines. Use the `linecache` module to retrieve lines from the source code. If *limit* is set, format the *limit* most recent frames if *limit* is positive. Otherwise, format the `abs(limit)` oldest frames. If *most_recent_first* is `True`, the order of the formatted frames is reversed, returning the most recent frame first instead of last.
    """
    ...

class Snapshot:
  """
  Snapshot of traces of memory blocks allocated by Python.
  """

  def compare_to(self, old_snapshot: Snapshot, key_type: str, cumulative: bool=False) -> list[StatisticDiff]:
    """
    Compute the differences with an old snapshot old_snapshot. Get statistics as a sorted list of StatisticDiff instances, grouped by group_by.
    """
    ...

  def dump(self, filename: str) -> None:
    """
    Write the snapshot into a file.
    """
    ...

  def filter_traces(self, filters: Sequence[DomainFilter | Filter]) -> Snapshot:
    """
    Create a new Snapshot instance with a filtered traces sequence, filters is a list of Filter or DomainFilter instances. If filters is an empty list, return a new Snapshot instance with a copy of the traces.
    """
    ...

  def load(self, filename: str) -> Snapshot:
    """
    Load a snapshot from a file.
    """
    ...

  def statistics(self, key_type: str, cumulative: bool=False) -> list[Statistic]:
    """
    Group statistics by key_type. Return a sorted list of Statistic instances.
    """
    ...

  traceback_limit: int
  """
  Maximum number of frames stored in the traceback of `traces`: result of the `get_traceback_limit` when the snapshot was taken.
  """

  traces: Sequence[Trace]
  """
  Traces of all memory blocks allocated by Python: sequence of
  """

def clear_traces() -> None:
  """
  Clear traces of memory blocks allocated by Python.
  """
  ...

def get_traceback_limit() -> int:
  """
  Get the maximum number of frames stored in the traceback of a trace.
  """
  ...

def get_traced_memory() -> tuple[int, int]:
  """
  Get the current size and peak size of memory blocks traced by the
  """
  ...

def get_tracemalloc_memory() -> int:
  """
  Get the memory usage in bytes of the `!tracemalloc` module used to store traces of memory blocks. Return an `int`.
  """
  ...

def is_tracing() -> bool:
  """
  `True` if the `!tracemalloc` module is tracing Python memory allocations, `False` otherwise.
  """
  ...

def reset_peak() -> None:
  """
  Set the peak size of memory blocks traced by the `!tracemalloc` module to the current size.
  """
  ...

def start(nframe: int=1, /) -> None:
  """
  Start tracing Python memory allocations: install hooks on Python memory allocators. Collected tracebacks of traces will be limited to *nframe* frames. By default, a trace of a memory block only stores the most recent frame: the limit is `1`. *nframe* must be greater or equal to `1`.
  """
  ...

def stop() -> None:
  """
  Stop tracing Python memory allocations: uninstall hooks on Python memory allocators. Also clears all previously collected traces of memory blocks allocated by Python.
  """
  ...
