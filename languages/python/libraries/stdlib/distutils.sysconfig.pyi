"""
Removed in Python 3.12. Provide access to Python's configuration information. The specific configuration variables available depend heavily on the platform and configuration. The values may be retrieved using get_config_var(name), and the list of variables is available via get_config_vars().keys(). Additional convenience functions are also available.
"""

PREFIX: str
"""
Reference `distutils.sysconfig.PREFIX` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.sysconfig, 'PREFIX')` on other platforms.
"""

EXEC_PREFIX: str
"""
Reference `distutils.sysconfig.EXEC_PREFIX` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.sysconfig, 'EXEC_PREFIX')` on other platforms.
"""

BASE_PREFIX: str
"""
Reference `distutils.sysconfig.BASE_PREFIX` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.sysconfig, 'BASE_PREFIX')` on other platforms.
"""

BASE_EXEC_PREFIX: str
"""
Reference `distutils.sysconfig.BASE_EXEC_PREFIX` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.sysconfig, 'BASE_EXEC_PREFIX')` on other platforms.
"""

project_base: str
"""
Access `distutils.sysconfig.project_base` as a `str` value after importing `distutils.sysconfig`.
"""

python_build: bool
"""
Access `distutils.sysconfig.python_build` as a `bool` value after importing `distutils.sysconfig`.
"""

def expand_makefile_vars(s: str, vars: Mapping[str, str]) -> str:
  """
  Expand makefile vars for `sysconfig`. For a `sysconfig` instance, call `obj.expand_makefile_vars(s, vars)`.
  """
  ...

def get_config_var(name: Literal['SO']) -> int | str | None:
  """
  Read config var from `sysconfig`.
  """
  ...

def get_config_var(name: str) -> int | str | None:
  """
  Read config var from `sysconfig`.
  """
  ...

def get_config_vars() -> dict[str, str | int]:
  """
  Read config vars from `sysconfig`.
  """
  ...

def get_config_vars(arg: str, /, *args: str) -> list[str | int]:
  """
  Read config vars from `sysconfig`.
  """
  ...

def get_config_h_filename() -> str:
  """
  Read config h filename from `sysconfig`.
  """
  ...

def get_makefile_filename() -> str:
  """
  Read makefile filename from `sysconfig`.
  """
  ...

def get_python_inc(plat_specific: bool | Literal[0, 1]=0, prefix: str | None=None) -> str:
  """
  Return the directory containing installed Python header files.
  """
  ...

def get_python_lib(plat_specific: bool | Literal[0, 1]=0, standard_lib: bool | Literal[0, 1]=0, prefix: str | None=None) -> str:
  """
  Return the directory containing the Python library (standard or site additions).
  """
  ...

def customize_compiler(compiler: CCompiler) -> None:
  """
  Do any platform-specific customization of a CCompiler instance.
  """
  ...
