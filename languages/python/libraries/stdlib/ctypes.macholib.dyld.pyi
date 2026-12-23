"""
dyld emulation
"""

def dyld_find(name: str, executable_path: str | None=None, env: Mapping[str, str] | None=None) -> str:
  """
  Find a library or framework using dyld semantics
  """
  ...

def framework_find(fn: str, executable_path: str | None=None, env: Mapping[str, str] | None=None) -> str:
  """
  Find a framework using dyld semantics in a very loose manner.
  """
  ...

def dylib_info(filename: str) -> _DylibInfo | None:
  """
  Call `ctypes.macholib.dyld.dylib_info(filename)`. Check for `None` before using the result.
  """
  ...

def framework_info(filename: str) -> _FrameworkInfo | None:
  """
  Call `ctypes.macholib.dyld.framework_info(filename)`. Check for `None` before using the result.
  """
  ...
