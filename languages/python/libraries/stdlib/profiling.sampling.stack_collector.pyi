"""
Import `profiling.sampling.stack_collector` for stack collector support. Its public interface includes `StackTraceCollector`, `CollapsedStackCollector`, `FlamegraphCollector` and `DiffFlamegraphCollector`.
"""

class StackTraceCollector(Collector):
  """
  Extends `Collector` for stack trace collector. Use `collect` and `process_frames` to work with an instance.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Collect for `StackTraceCollector`. For a `StackTraceCollector` instance, call `obj.collect(stack_frames, timestamps_us)`.
    """
    ...

  def process_frames(self, frames: Sequence[_Frame], thread_id: int, weight: int=1) -> None:
    """
    Process frames for `StackTraceCollector`. For a `StackTraceCollector` instance, call `obj.process_frames(frames, thread_id, weight)`.
    """
    ...

class CollapsedStackCollector(StackTraceCollector):
  """
  Extends `StackTraceCollector` for collapsed stack collector. Use `process_frames` and `export` to work with an instance.
  """

  def process_frames(self, frames: Sequence[_Frame], thread_id: int, weight: int=1) -> None:
    """
    Process frames for `CollapsedStackCollector`. For a `CollapsedStackCollector` instance, call `obj.process_frames(frames, thread_id, weight)`.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Export for `CollapsedStackCollector`. For a `CollapsedStackCollector` instance, call `obj.export(filename)`.
    """
    ...

class FlamegraphCollector(StackTraceCollector):
  """
  Extends `StackTraceCollector` for flamegraph collector. Use `collect`, `set_stats`, `export` and `process_frames` to work with an instance.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Collect for `FlamegraphCollector`. For a `FlamegraphCollector` instance, call `obj.collect(stack_frames, timestamps_us)`.
    """
    ...

  def set_stats(self, sample_interval_usec: int, duration_sec: float, sample_rate: float, error_rate: float | None=None, missed_samples: float | None=None, mode: int | None=None) -> None:
    """
    Set stats for `FlamegraphCollector`.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Export for `FlamegraphCollector`. For a `FlamegraphCollector` instance, call `obj.export(filename)`.
    """
    ...

  def process_frames(self, frames: Sequence[_Frame], thread_id: int, weight: int=1) -> None:
    """
    Process frames for `FlamegraphCollector`. For a `FlamegraphCollector` instance, call `obj.process_frames(frames, thread_id, weight)`.
    """
    ...

class DiffFlamegraphCollector(FlamegraphCollector):
  """
  Extends `FlamegraphCollector` for diff flamegraph collector. Refer to it as `profiling.sampling.stack_collector.DiffFlamegraphCollector` in annotations and type checks.
  """
