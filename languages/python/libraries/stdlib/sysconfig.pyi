"""
Access to Python's configuration information.
"""

def get_config_var(name: Literal['SO']) -> Any:
  """
  Return the value of a single variable using the dictionary returned by 'get_config_vars()'.
  """
  ...

def get_config_var(name: str) -> Any:
  """
  Return the value of a single variable using the dictionary returned by 'get_config_vars()'.
  """
  ...

def get_config_vars() -> dict[str, Any]:
  """
  With no arguments, return a dictionary of all configuration variables relevant for the current platform.
  """
  ...

def get_config_vars(arg: str, /, *args: str) -> list[Any]:
  """
  With no arguments, return a dictionary of all configuration variables relevant for the current platform.
  """
  ...

def get_scheme_names() -> tuple[str, ...]:
  """
  Return a tuple containing the schemes names.
  """
  ...

def get_default_scheme() -> LiteralString:
  """
  Return the default scheme name for the current platform.
  """
  ...

def get_preferred_scheme(key: Literal['prefix', 'home', 'user']) -> LiteralString:
  """
  Return a preferred scheme name for an installation layout specified by *key*.
  """
  ...

def get_path_names() -> tuple[str, ...]:
  """
  Return a tuple containing the paths names.
  """
  ...

def get_path(name: str, scheme: str=..., vars: dict[str, Any] | None=None, expand: bool=True) -> str:
  """
  Return a path corresponding to the scheme.
  """
  ...

def get_paths(scheme: str=..., vars: dict[str, Any] | None=None, expand: bool=True) -> dict[str, str]:
  """
  Return a mapping containing an install scheme.
  """
  ...

def get_python_version() -> str:
  """
  Return the `MAJOR.MINOR` Python version number as a string.  Similar to `'%d.%d' % sys.version_info[:2]`.
  """
  ...

def get_platform() -> str:
  """
  Return a string that identifies the current platform.
  """
  ...

def is_python_build() -> bool:
  """
  Return `True` if the running Python interpreter was built from source and is being run from its built location, and not from a location resulting from e.g. running `make install` or installing via a binary installer.
  """
  ...

def is_python_build() -> bool:
  """
  Return `True` if the running Python interpreter was built from source and is being run from its built location, and not from a location resulting from e.g. running `make install` or installing via a binary installer.
  """
  ...

def is_python_build(check_home: object=None) -> bool:
  """
  Return `True` if the running Python interpreter was built from source and is being run from its built location, and not from a location resulting from e.g. running `make install` or installing via a binary installer.
  """
  ...

def is_python_build() -> bool:
  """
  Return `True` if the running Python interpreter was built from source and is being run from its built location, and not from a location resulting from e.g. running `make install` or installing via a binary installer.
  """
  ...

def is_python_build(check_home: bool=False) -> bool:
  """
  Return `True` if the running Python interpreter was built from source and is being run from its built location, and not from a location resulting from e.g. running `make install` or installing via a binary installer.
  """
  ...

def parse_config_h(fp: IO[Any], vars: dict[str, Any] | None=None) -> dict[str, Any]:
  """
  Parse a config.h-style file.
  """
  ...

def get_config_h_filename() -> str:
  """
  Return the path of pyconfig.h.
  """
  ...

def get_makefile_filename() -> str:
  """
  Return the path of the Makefile.
  """
  ...
