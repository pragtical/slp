"""
Import `profiling.sampling.heatmap_collector` for heatmap collector support. Its public interface includes `HeatmapCollector`.
"""

class HeatmapCollector(Collector):
  """
  Extends `Collector` for heatmap collector. Use `collect`, `export`, `process_frames` and `set_stats` to work with an instance.
  """

  FILE_INDEX_FORMAT: str
  """
  Read `value.FILE_INDEX_FORMAT` on a `HeatmapCollector` instance. The annotated type is `str`.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Collect for `HeatmapCollector`. For a `HeatmapCollector` instance, call `obj.collect(stack_frames, timestamps_us)`.
    """
    ...

  def export(self, output_path: StrOrBytesPath) -> None:
    """
    Export for `HeatmapCollector`. For a `HeatmapCollector` instance, call `obj.export(output_path)`.
    """
    ...

  def process_frames(self, frames: Sequence[_Frame], thread_id: int, weight: int=1) -> None:
    """
    Process frames for `HeatmapCollector`. For a `HeatmapCollector` instance, call `obj.process_frames(frames, thread_id, weight)`.
    """
    ...

  def set_stats(self, sample_interval_usec: int, duration_sec: float, sample_rate: float, error_rate: float | None=None, missed_samples: float | None=None, **kwargs: object) -> None:
    """
    Set stats for `HeatmapCollector`.
    """
    ...
