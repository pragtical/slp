"""
Removed in Python 3.12. Import `distutils.cygwinccompiler` for cygwinccompiler support. Its public interface includes `get_msvcr`, `CygwinCCompiler`, `Mingw32CCompiler` and `check_config_h`.
"""

def get_msvcr() -> list[str] | None:
  """
  Include the appropriate MSVC runtime library if Python was built with MSVC 7.0 or later.
  """
  ...

class CygwinCCompiler(UnixCCompiler):
  """
  Handles the Cygwin port of the GNU C compiler to Windows.
  """

class Mingw32CCompiler(CygwinCCompiler):
  """
  Handles the Mingw32 port of the GNU C compiler to Windows.
  """

CONFIG_H_OK: str
"""
Declared as `CONFIG_H_OK = 'ok'`. Use the symbolic name because values can differ between platforms or releases.
"""

CONFIG_H_NOTOK: str
"""
Declared as `CONFIG_H_NOTOK = 'not ok'`. Use the symbolic name because values can differ between platforms or releases.
"""

CONFIG_H_UNCERTAIN: str
"""
Declared as `CONFIG_H_UNCERTAIN = 'uncertain'`. Use the symbolic name because values can differ between platforms or releases.
"""

def check_config_h() -> tuple[Literal['ok', 'not ok', 'uncertain'], str]:
  """
  Check if the current Python installation appears amenable to building extensions with GCC.
  """
  ...

RE_VERSION: Pattern[bytes]
"""
Reference `distutils.cygwinccompiler.RE_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.cygwinccompiler, 'RE_VERSION')` on other platforms.
"""

def get_versions() -> tuple[LooseVersion | None, ...]:
  """
  Try to find out the versions of gcc, ld and dllwrap.
  """
  ...

def is_cygwingcc() -> bool:
  """
  Try to determine if the gcc that would be used is from cygwin.
  """
  ...
