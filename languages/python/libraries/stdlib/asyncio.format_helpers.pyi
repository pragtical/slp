"""
Import `asyncio.format_helpers` for format helpers support. Its public interface includes `extract_stack`.
"""

def extract_stack(f: FrameType | None=None, limit: int | None=None) -> traceback.StackSummary:
  """
  Replacement for traceback.extract_stack() that only does the necessary work for asyncio debug mode.
  """
  ...
