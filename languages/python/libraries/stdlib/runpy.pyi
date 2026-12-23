"""
runpy.py - locating and running Python code using the module namespace
"""

def run_module(mod_name: str, init_globals: dict[str, Any] | None=None, run_name: str | None=None, alter_sys: bool=False) -> dict[str, Any]:
  """
  Execute a module's code without importing it.
  """
  ...

def run_path(path_name: str, init_globals: dict[str, Any] | None=None, run_name: str | None=None) -> dict[str, Any]:
  """
  Execute code located at the specified filesystem location.
  """
  ...
