"""
Import `profiling.sampling.jsonl_collector` for jsonl collector support. Its public interface includes `JsonlCollector`.
"""

class JsonlCollector(StackTraceCollector):
  """
  Extends `StackTraceCollector` for jsonl collector. Use `collect`, `export` and `process_frames` to work with an instance.
  """

  def collect(self, stack_frames: Sequence[InterpreterInfo] | Sequence[AwaitedInfo], timestamps_us: _Timestamps=None) -> None:
    """
    Collect for `JsonlCollector`. For a `JsonlCollector` instance, call `obj.collect(stack_frames, timestamps_us)`.
    """
    ...

  def export(self, filename: StrOrBytesPath) -> None:
    """
    Export for `JsonlCollector`. For a `JsonlCollector` instance, call `obj.export(filename)`.
    """
    ...

  def process_frames(self, frames: Sequence[_Frame], _thread_id: int, weight: int=1) -> None:
    """
    Process frames for `JsonlCollector`. For a `JsonlCollector` instance, call `obj.process_frames(frames, _thread_id, weight)`.
    """
    ...
