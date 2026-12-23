"""
Removed in Python 3.12. A simple log mechanism styled after PEP 282.
"""

DEBUG: int
"""
Declared as `DEBUG = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

INFO: int
"""
Declared as `INFO = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

WARN: int
"""
Declared as `WARN = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

ERROR: int
"""
Declared as `ERROR = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

FATAL: int
"""
Declared as `FATAL = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

class Log:
  """
  Represents log in `distutils.log`. Use `log`, `debug`, `info` and `warn` to work with an instance.
  """

  def log(self, level: int, msg: str, *args: Any) -> None:
    """
    Delegates to `self._log(level, msg, args)`.
    """
    ...

  def debug(self, msg: str, *args: Any) -> None:
    """
    Delegates to `self._log(DEBUG, msg, args)`.
    """
    ...

  def info(self, msg: str, *args: Any) -> None:
    """
    Delegates to `self._log(INFO, msg, args)`.
    """
    ...

  def warn(self, msg: str, *args: Any) -> None:
    """
    Delegates to `self._log(WARN, msg, args)`.
    """
    ...

  def error(self, msg: str, *args: Any) -> None:
    """
    Delegates to `self._log(ERROR, msg, args)`.
    """
    ...

  def fatal(self, msg: str, *args: Any) -> None:
    """
    Delegates to `self._log(FATAL, msg, args)`.
    """
    ...

def log(level: int, msg: str, *args: Any) -> None:
  """
  Log using `log`. Supply `level` and `msg` to select the input.
  """
  ...

def debug(msg: str, *args: Any) -> None:
  """
  Debug using `log`. Supply `msg` to select the input.
  """
  ...

def info(msg: str, *args: Any) -> None:
  """
  Info using `log`. Supply `msg` to select the input.
  """
  ...

def warn(msg: str, *args: Any) -> None:
  """
  Warn using `log`. Supply `msg` to select the input.
  """
  ...

def error(msg: str, *args: Any) -> None:
  """
  Handle an error encountered while processing input in `log`.
  """
  ...

def fatal(msg: str, *args: Any) -> None:
  """
  Fatal using `log`. Supply `msg` to select the input.
  """
  ...

def set_threshold(level: int) -> int:
  """
  Set threshold for `log`.
  """
  ...

def set_verbosity(v: int) -> None:
  """
  Set verbosity for `log`.
  """
  ...
