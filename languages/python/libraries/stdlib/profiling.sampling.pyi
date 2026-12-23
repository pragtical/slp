"""
Re-exported from `.`. Import `sampling` from this public module.
"""

class Collector(ABC):
  """
  Use `profiling.sampling.Collector` in annotations or in `isinstance(value, profiling.sampling.Collector)` for runtime classes. Base types: `ABC`.
  """

  aggregating: ClassVar[bool]
  """
  Class attribute. Access it on the class with `profiling.sampling.Collector.aggregating`.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Call `obj.collect(stack_frames, timestamps_us)` on a `Collector` instance. The operation returns no value.
    """
    ...

  def collect_failed_sample(self) -> None:
    """
    Call `obj.collect_failed_sample()` on a `Collector` instance. The operation returns no value.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Call `obj.export(filename)` on a `Collector` instance. The operation returns no value.
    """
    ...

class GeckoCollector(Collector):
  """
  Use `profiling.sampling.GeckoCollector` in annotations or in `isinstance(value, profiling.sampling.GeckoCollector)` for runtime classes. Base types: `Collector`.
  """

  aggregating: ClassVar[bool]
  """
  Class attribute. Access it on the class with `profiling.sampling.GeckoCollector.aggregating`.
  """

  sample_interval_usec: int
  """
  Read `value.sample_interval_usec` on a `GeckoCollector` instance. The annotated type is `int`.
  """

  skip_idle: bool
  """
  Read `value.skip_idle` on a `GeckoCollector` instance. The annotated type is `bool`.
  """

  opcodes_enabled: bool
  """
  Read `value.opcodes_enabled` on a `GeckoCollector` instance. The annotated type is `bool`.
  """

  start_time: float
  """
  Read `value.start_time` on a `GeckoCollector` instance. The annotated type is `float`.
  """

  global_strings: list[str]
  """
  Read `value.global_strings` on a `GeckoCollector` instance. The annotated type is `list[str]`.
  """

  global_string_map: dict[str, int]
  """
  Read `value.global_string_map` on a `GeckoCollector` instance. The annotated type is `dict[str, int]`.
  """

  threads: dict[int, dict[str, Any]]
  """
  Read `value.threads` on a `GeckoCollector` instance. The annotated type is `dict[int, dict[str, Any]]`.
  """

  spill_dir: TemporaryDirectory[str] | None
  """
  Read `value.spill_dir` on a `GeckoCollector` instance. Handle `None` before using the value.
  """

  exported: bool
  """
  Read `value.exported` on a `GeckoCollector` instance. The annotated type is `bool`.
  """

  libs: list[Incomplete]
  """
  Read `value.libs` on a `GeckoCollector` instance. The annotated type is `list[Incomplete]`.
  """

  sample_count: int
  """
  Read `value.sample_count` on a `GeckoCollector` instance. The annotated type is `int`.
  """

  last_sample_time: float
  """
  Read `value.last_sample_time` on a `GeckoCollector` instance. The annotated type is `float`.
  """

  interval: float
  """
  Read `value.interval` on a `GeckoCollector` instance. The annotated type is `float`.
  """

  has_gil_start: dict[Incomplete, Incomplete]
  """
  Read `value.has_gil_start` on a `GeckoCollector` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  no_gil_start: dict[Incomplete, Incomplete]
  """
  Read `value.no_gil_start` on a `GeckoCollector` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  on_cpu_start: dict[Incomplete, Incomplete]
  """
  Read `value.on_cpu_start` on a `GeckoCollector` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  off_cpu_start: dict[Incomplete, Incomplete]
  """
  Read `value.off_cpu_start` on a `GeckoCollector` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  python_code_start: dict[Incomplete, Incomplete]
  """
  Read `value.python_code_start` on a `GeckoCollector` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  native_code_start: dict[Incomplete, Incomplete]
  """
  Read `value.native_code_start` on a `GeckoCollector` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  gil_wait_start: dict[Incomplete, Incomplete]
  """
  Read `value.gil_wait_start` on a `GeckoCollector` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  exception_start: dict[Incomplete, Incomplete]
  """
  Read `value.exception_start` on a `GeckoCollector` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  no_exception_start: dict[Incomplete, Incomplete]
  """
  Read `value.no_exception_start` on a `GeckoCollector` instance. The annotated type is `dict[Incomplete, Incomplete]`.
  """

  gc_start_per_thread: dict[int, float]
  """
  Read `value.gc_start_per_thread` on a `GeckoCollector` instance. The annotated type is `dict[int, float]`.
  """

  initialized_threads: set[Incomplete]
  """
  Read `value.initialized_threads` on a `GeckoCollector` instance. The annotated type is `set[Incomplete]`.
  """

  opcode_state: dict[int, tuple[Incomplete, int, int, str, str, float]]
  """
  Read `value.opcode_state` on a `GeckoCollector` instance. The annotated type is `dict[int, tuple[Incomplete, int, int, str, str, float]]`.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Call `obj.collect(stack_frames, timestamps_us)` on a `GeckoCollector` instance. The operation returns no value.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Call `obj.export(filename)` on a `GeckoCollector` instance. The operation returns no value.
    """
    ...

class HeatmapCollector(Collector):
  """
  Use `profiling.sampling.HeatmapCollector` in annotations or in `isinstance(value, profiling.sampling.HeatmapCollector)` for runtime classes. Base types: `Collector`.
  """

  FILE_INDEX_FORMAT: str
  """
  Read `value.FILE_INDEX_FORMAT` on a `HeatmapCollector` instance. The annotated type is `str`.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Call `obj.collect(stack_frames, timestamps_us)` on a `HeatmapCollector` instance. The operation returns no value.
    """
    ...

  def export(self, output_path: StrOrBytesPath) -> None:
    """
    Call `obj.export(output_path)` on a `HeatmapCollector` instance. The operation returns no value.
    """
    ...

  def process_frames(self, frames: Sequence[_Frame], thread_id: int, weight: int=1) -> None:
    """
    Call `obj.process_frames(frames, thread_id, weight)` on a `HeatmapCollector` instance. The operation returns no value.
    """
    ...

  def set_stats(self, sample_interval_usec: int, duration_sec: float, sample_rate: float, error_rate: float | None=None, missed_samples: float | None=None, **kwargs: object) -> None:
    """
    Call `obj.set_stats(sample_interval_usec, duration_sec, sample_rate, error_rate, missed_samples)` on a `HeatmapCollector` instance. The operation returns no value.
    """
    ...

class JsonlCollector(StackTraceCollector):
  """
  Use `profiling.sampling.JsonlCollector` in annotations or in `isinstance(value, profiling.sampling.JsonlCollector)` for runtime classes. Base types: `StackTraceCollector`.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Call `obj.collect(stack_frames, timestamps_us)` on a `JsonlCollector` instance. The operation returns no value.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Call `obj.export(filename)` on a `JsonlCollector` instance. The operation returns no value.
    """
    ...

  def process_frames(self, frames: Sequence[_Frame], _thread_id: int, weight: int=1) -> None:
    """
    Call `obj.process_frames(frames, _thread_id, weight)` on a `JsonlCollector` instance. The operation returns no value.
    """
    ...

class PstatsCollector(Collector):
  """
  Use `profiling.sampling.PstatsCollector` in annotations or in `isinstance(value, profiling.sampling.PstatsCollector)` for runtime classes. Base types: `Collector`.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Call `obj.collect(stack_frames, timestamps_us)` on a `PstatsCollector` instance. The operation returns no value.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Call `obj.export(filename)` on a `PstatsCollector` instance. The operation returns no value.
    """
    ...

  def create_stats(self) -> None:
    """
    Call `obj.create_stats()` on a `PstatsCollector` instance. The operation returns no value.
    """
    ...

  def print_stats(self, sort: int=-1, limit: int | None=None, show_summary: bool=True, mode: int | None=None) -> None:
    """
    Call `obj.print_stats(sort, limit, show_summary, mode)` on a `PstatsCollector` instance. The operation returns no value.
    """
    ...

class CollapsedStackCollector(StackTraceCollector):
  """
  Use `profiling.sampling.CollapsedStackCollector` in annotations or in `isinstance(value, profiling.sampling.CollapsedStackCollector)` for runtime classes. Base types: `StackTraceCollector`.
  """

  def process_frames(self, frames: Sequence[_Frame], thread_id: int, weight: int=1) -> None:
    """
    Call `obj.process_frames(frames, thread_id, weight)` on a `CollapsedStackCollector` instance. The operation returns no value.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Call `obj.export(filename)` on a `CollapsedStackCollector` instance. The operation returns no value.
    """
    ...

class StringTable:
  """
  Use `profiling.sampling.StringTable` in annotations or in `isinstance(value, profiling.sampling.StringTable)` for runtime classes.
  """

  def intern(self, string: object) -> int:
    """
    Call `obj.intern(string)` on a `StringTable` instance. The annotated result is `int`.
    """
    ...

  def get_string(self, index: int) -> str:
    """
    Call `obj.get_string(index)` on a `StringTable` instance. The annotated result is `str`.
    """
    ...

  def get_strings(self) -> list[str]:
    """
    Call `obj.get_strings()` on a `StringTable` instance. The annotated result is `list[str]`.
    """
    ...
