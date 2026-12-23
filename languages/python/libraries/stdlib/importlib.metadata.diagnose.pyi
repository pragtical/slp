"""
Import `importlib.metadata.diagnose` for diagnose support. Its public interface includes `inspect` and `run`.
"""

def inspect(path: str) -> None:
  """
  Inspect for `diagnose`. For a `diagnose` instance, call `obj.inspect(path)`.
  """
  ...

def run() -> None:
  """
  Execute the operation configured on `diagnose`.
  """
  ...
