"""
Import `profiling.sampling.pstats_collector` for pstats collector support. Its public interface includes `PstatsCollector`.
"""

class PstatsCollector(Collector):
  """
  Extends `Collector` for pstats collector. Use `collect`, `export`, `create_stats` and `print_stats` to work with an instance.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Collect for `PstatsCollector`. For a `PstatsCollector` instance, call `obj.collect(stack_frames, timestamps_us)`.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Export for `PstatsCollector`. For a `PstatsCollector` instance, call `obj.export(filename)`.
    """
    ...

  def create_stats(self) -> None:
    """
    Create stats for `PstatsCollector`.
    """
    ...

  def print_stats(self, sort: int=-1, limit: int | None=None, show_summary: bool=True, mode: int | None=None) -> None:
    """
    Display stats for `PstatsCollector`.
    """
    ...
