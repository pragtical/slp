"""
Import `profiling.sampling.collector` for collector support. Its public interface includes `normalize_location`, `extract_lineno`, `filter_internal_frames` and `iter_async_frames`.
"""

def normalize_location(location: _Location) -> tuple[int, int, int, int]:
  """
  Normalize location for `collector`. For a `collector` instance, call `obj.normalize_location(location)`.
  """
  ...

def extract_lineno(location: _Location) -> int:
  """
  Extract lineno for `collector`. For a `collector` instance, call `obj.extract_lineno(location)`.
  """
  ...

def filter_internal_frames(frames: Sequence[_Frame]) -> list[_Frame]:
  """
  Filter internal frames for `collector`. For a `collector` instance, call `obj.filter_internal_frames(frames)`.
  """
  ...

def iter_async_frames(awaited_info_list: Sequence[AwaitedInfo]) -> object:
  """
  Iter async frames for `collector`. For a `collector` instance, call `obj.iter_async_frames(awaited_info_list)`.
  """
  ...

class Collector(ABC):
  """
  Extends `ABC` for collector. Use `collect`, `collect_failed_sample` and `export` to work with an instance.
  """

  aggregating: ClassVar[bool]
  """
  Class attribute. Access it on the class with `profiling.sampling.collector.Collector.aggregating`.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Collect for `Collector`. For a `Collector` instance, call `obj.collect(stack_frames, timestamps_us)`.
    """
    ...

  def collect_failed_sample(self) -> None:
    """
    Collect failed sample using `Collector`. Use `collector.Collector.collect_failed_sample` from `profiling.sampling.collector`.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Export for `Collector`. For a `Collector` instance, call `obj.export(filename)`.
    """
    ...
