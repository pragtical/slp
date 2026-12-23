"""
Import `unittest.signals` for signals support. Its public interface includes `installHandler`, `registerResult`, `removeResult` and `removeHandler`.
"""

def installHandler() -> None:
  """
  Install handler using `signals`. Use `signals.installHandler` from `unittest.signals`.
  """
  ...

def registerResult(result: unittest.result.TestResult) -> None:
  """
  Register result for `signals`.
  """
  ...

def removeResult(result: unittest.result.TestResult) -> bool:
  """
  Returns `bool(_results.pop(result, None))`.
  """
  ...

def removeHandler(method: None=None) -> None:
  """
  Remove handler from `signals`.
  """
  ...

def removeHandler(method: Callable[_P, _T]) -> Callable[_P, _T]:
  """
  Remove handler from `signals`.
  """
  ...
