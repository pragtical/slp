"""
Import `profiling.sampling.gecko_collector` for gecko collector support. Its public interface includes `SpillColumn`, `GeckoThreadSpill` and `GeckoCollector`.
"""

THREAD_STATUS_HAS_GIL: int
"""
Reference `profiling.sampling.gecko_collector.THREAD_STATUS_HAS_GIL` by name instead of assuming a particular numeric value. Check availability with `hasattr(profiling.sampling.gecko_collector, 'THREAD_STATUS_HAS_GIL')` on other platforms.
"""

THREAD_STATUS_ON_CPU: int
"""
Reference `profiling.sampling.gecko_collector.THREAD_STATUS_ON_CPU` by name instead of assuming a particular numeric value. Check availability with `hasattr(profiling.sampling.gecko_collector, 'THREAD_STATUS_ON_CPU')` on other platforms.
"""

THREAD_STATUS_UNKNOWN: int
"""
Reference `profiling.sampling.gecko_collector.THREAD_STATUS_UNKNOWN` by name instead of assuming a particular numeric value. Check availability with `hasattr(profiling.sampling.gecko_collector, 'THREAD_STATUS_UNKNOWN')` on other platforms.
"""

THREAD_STATUS_GIL_REQUESTED: int
"""
Reference `profiling.sampling.gecko_collector.THREAD_STATUS_GIL_REQUESTED` by name instead of assuming a particular numeric value. Check availability with `hasattr(profiling.sampling.gecko_collector, 'THREAD_STATUS_GIL_REQUESTED')` on other platforms.
"""

THREAD_STATUS_HAS_EXCEPTION: int
"""
Reference `profiling.sampling.gecko_collector.THREAD_STATUS_HAS_EXCEPTION` by name instead of assuming a particular numeric value. Check availability with `hasattr(profiling.sampling.gecko_collector, 'THREAD_STATUS_HAS_EXCEPTION')` on other platforms.
"""

THREAD_STATUS_MAIN_THREAD: int
"""
Reference `profiling.sampling.gecko_collector.THREAD_STATUS_MAIN_THREAD` by name instead of assuming a particular numeric value. Check availability with `hasattr(profiling.sampling.gecko_collector, 'THREAD_STATUS_MAIN_THREAD')` on other platforms.
"""

GECKO_CATEGORIES: list[_GeckoCategory]
"""
Reference `profiling.sampling.gecko_collector.GECKO_CATEGORIES` by name instead of assuming a particular numeric value. Check availability with `hasattr(profiling.sampling.gecko_collector, 'GECKO_CATEGORIES')` on other platforms.
"""

CATEGORY_OTHER: int
"""
Declared as `CATEGORY_OTHER = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

CATEGORY_PYTHON: int
"""
Declared as `CATEGORY_PYTHON = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

CATEGORY_NATIVE: int
"""
Declared as `CATEGORY_NATIVE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

CATEGORY_GC: int
"""
Declared as `CATEGORY_GC = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

CATEGORY_GIL: int
"""
Declared as `CATEGORY_GIL = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

CATEGORY_CPU: int
"""
Declared as `CATEGORY_CPU = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

CATEGORY_CODE_TYPE: int
"""
Declared as `CATEGORY_CODE_TYPE = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

CATEGORY_OPCODES: int
"""
Declared as `CATEGORY_OPCODES = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

CATEGORY_EXCEPTION: int
"""
Declared as `CATEGORY_EXCEPTION = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_SUBCATEGORY: int
"""
Declared as `DEFAULT_SUBCATEGORY = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

GECKO_FORMAT_VERSION: int
"""
Declared as `GECKO_FORMAT_VERSION = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

GECKO_PREPROCESSED_VERSION: int
"""
Declared as `GECKO_PREPROCESSED_VERSION = 57`. Use the symbolic name because values can differ between platforms or releases.
"""

RESOURCE_TYPE_LIBRARY: int
"""
Declared as `RESOURCE_TYPE_LIBRARY = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

FRAME_ADDRESS_NONE: int
"""
Declared as `FRAME_ADDRESS_NONE = -1`. Use the symbolic name because values can differ between platforms or releases.
"""

FRAME_INLINE_DEPTH_ROOT: int
"""
Declared as `FRAME_INLINE_DEPTH_ROOT = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

PROCESS_TYPE_MAIN: int
"""
Declared as `PROCESS_TYPE_MAIN = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

STACKWALK_DISABLED: int
"""
Declared as `STACKWALK_DISABLED = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_SPILL_BUFFER_BYTES: int
"""
Reference `profiling.sampling.gecko_collector.DEFAULT_SPILL_BUFFER_BYTES` by name instead of assuming a particular numeric value. Check availability with `hasattr(profiling.sampling.gecko_collector, 'DEFAULT_SPILL_BUFFER_BYTES')` on other platforms.
"""

class SpillColumn:
  """
  Represents spill column in `profiling.sampling.gecko_collector`. Use `append`, `flush` and `iter_tokens` to work with an instance.
  """

  path: str
  """
  Read `value.path` on a `SpillColumn` instance. The annotated type is `str`.
  """

  buffer: bytearray
  """
  Read `value.buffer` on a `SpillColumn` instance. The annotated type is `bytearray`.
  """

  def append(self, value: Any) -> None:
    """
    Append for `SpillColumn`. For a `SpillColumn` instance, call `obj.append(value)`.
    """
    ...

  def flush(self) -> None:
    """
    Push buffered data to the underlying destination before continuing.
    """
    ...

  def iter_tokens(self) -> Generator[str]:
    """
    Iter tokens using `SpillColumn`. The result is returned as `Generator[str]`.
    """
    ...

class GeckoThreadSpill:
  """
  Represents gecko thread spill in `profiling.sampling.gecko_collector`. Use `append_sample`, `append_marker` and `prepare_read` to work with an instance.
  """

  sample_count: int
  """
  Read `value.sample_count` on a `GeckoThreadSpill` instance. The annotated type is `int`.
  """

  marker_count: int
  """
  Read `value.marker_count` on a `GeckoThreadSpill` instance. The annotated type is `int`.
  """

  def append_sample(self, stack_index: int, time_ms: float) -> None:
    """
    Append sample for `GeckoThreadSpill`. For a `GeckoThreadSpill` instance, call `obj.append_sample(stack_index, time_ms)`.
    """
    ...

  def append_marker(self, name_idx: int, start_time: float, end_time: float, phase: int, category: int, data: dict[str, Any]) -> None:
    """
    Append marker using `GeckoThreadSpill`. Supply `name_idx`, `start_time` and `end_time` to select the input.
    """
    ...

  def prepare_read(self) -> None:
    """
    Prepare read using `GeckoThreadSpill`. Use `gecko_collector.GeckoThreadSpill.prepare_read` from `profiling.sampling.gecko_collector`.
    """
    ...

class GeckoCollector(Collector):
  """
  Extends `Collector` for gecko collector. Use `collect` and `export` to work with an instance.
  """

  aggregating: ClassVar[bool]
  """
  Class attribute. Access it on the class with `profiling.sampling.gecko_collector.GeckoCollector.aggregating`.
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
    Collect for `GeckoCollector`. For a `GeckoCollector` instance, call `obj.collect(stack_frames, timestamps_us)`.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Export for `GeckoCollector`. For a `GeckoCollector` instance, call `obj.export(filename)`.
    """
    ...
