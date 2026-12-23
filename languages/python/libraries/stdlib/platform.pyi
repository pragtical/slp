"""
This module tries to retrieve as much platform-identifying data as possible. It makes this information available via function APIs.
"""

def libc_ver(executable: str | None=None, lib: str='', version: str='', chunksize: int=16384) -> tuple[str, str]:
  """
  Tries to determine the libc version that the file executable (which defaults to the Python interpreter) is linked against.
  """
  ...

def win32_ver(release: str='', version: str='', csd: str='', ptype: str='') -> tuple[str, str, str, str]:
  """
  Get additional version information from the Windows Registry and return a tuple `(release, version, csd, ptype)` referring to OS release, version number, CSD level (service pack) and OS type (multi/single processor). Values which cannot be determined are set to the defaults given as parameters (which all default to an empty string).
  """
  ...

def win32_edition() -> str:
  """
  Returns a string representing the current Windows edition, or `None` if the value cannot be determined.  Possible values include but are not limited to `'Enterprise'`, `'IoTUAP'`, `'ServerStandard'`, and `'nanoserver'`.
  """
  ...

def win32_is_iot() -> bool:
  """
  Return `True` if the Windows edition returned by `win32_edition` is recognized as an IoT edition.
  """
  ...

def mac_ver(release: str='', versioninfo: tuple[str, str, str]=('', '', ''), machine: str='') -> tuple[str, tuple[str, str, str], str]:
  """
  Get macOS version information and return it as tuple (release, versioninfo, machine) with versioninfo being a tuple (version, dev_stage, non_release_version).
  """
  ...

def java_ver(release: str='', vendor: str='', vminfo: tuple[str, str, str]=('', '', ''), osinfo: tuple[str, str, str]=('', '', '')) -> tuple[str, str, tuple[str, str, str], tuple[str, str, str]]:
  """
  Version interface for Jython.
  """
  ...

def system_alias(system: str, release: str, version: str) -> tuple[str, str, str]:
  """
  Returns (system, release, version) aliased to common marketing names used for some systems.
  """
  ...

def architecture(executable: str=sys.executable, bits: str='', linkage: str='') -> tuple[str, str]:
  """
  Queries the given executable (defaults to the Python interpreter binary) for various architecture information.
  """
  ...

class uname_result:
  """
  A uname_result that's largely compatible with a simple namedtuple except that 'processor' is resolved late and cached to avoid calling "uname" except when needed.
  """

  processor: str
  """
  Returns `_unknown_as_blank(_Processor.get())`.
  """

  system: str
  """
  Read `value.system` on a `uname_result` instance. The annotated type is `str`.
  """

  node: str
  """
  Read `value.node` on a `uname_result` instance. The annotated type is `str`.
  """

  release: str
  """
  Read `value.release` on a `uname_result` instance. The annotated type is `str`.
  """

  version: str
  """
  Read `value.version` on a `uname_result` instance. The annotated type is `str`.
  """

  machine: str
  """
  Read `value.machine` on a `uname_result` instance. The annotated type is `str`.
  """

class uname_result:
  """
  A uname_result that's largely compatible with a simple namedtuple except that 'processor' is resolved late and cached to avoid calling "uname" except when needed.
  """

  processor: str
  """
  Returns `_unknown_as_blank(_Processor.get())`.
  """

  system: str
  """
  Read `value.system` on a `uname_result` instance. The annotated type is `str`.
  """

  node: str
  """
  Read `value.node` on a `uname_result` instance. The annotated type is `str`.
  """

  release: str
  """
  Read `value.release` on a `uname_result` instance. The annotated type is `str`.
  """

  version: str
  """
  Read `value.version` on a `uname_result` instance. The annotated type is `str`.
  """

  machine: str
  """
  Read `value.machine` on a `uname_result` instance. The annotated type is `str`.
  """

def uname() -> uname_result:
  """
  Fairly portable uname interface. Returns a tuple of strings (system, node, release, version, machine, processor) identifying the underlying platform.
  """
  ...

def system() -> str:
  """
  Returns the system/OS name, e.g. 'Linux', 'Windows' or 'Java'.
  """
  ...

def node() -> str:
  """
  Returns the computer's network name (which may not be fully qualified)
  """
  ...

def release() -> str:
  """
  Returns the system's release, e.g. '2.2.0' or 'NT'
  """
  ...

def version() -> str:
  """
  Returns the system's release version, e.g. '#3 on degas'
  """
  ...

def machine() -> str:
  """
  Returns the machine type, e.g. 'i386'
  """
  ...

def processor() -> str:
  """
  Returns the (true) processor name, e.g. 'amdk6'
  """
  ...

def python_implementation() -> str:
  """
  Returns a string identifying the Python implementation.
  """
  ...

def python_version() -> str:
  """
  Returns the Python version as string 'major.minor.patchlevel'
  """
  ...

def python_version_tuple() -> tuple[str, str, str]:
  """
  Returns the Python version as tuple (major, minor, patchlevel) of strings.
  """
  ...

def python_branch() -> str:
  """
  Returns a string identifying the Python implementation branch.
  """
  ...

def python_revision() -> str:
  """
  Returns a string identifying the Python implementation revision.
  """
  ...

def python_build() -> tuple[str, str]:
  """
  Returns a tuple (buildno, builddate) stating the Python build number and date as strings.
  """
  ...

def python_compiler() -> str:
  """
  Returns a string identifying the compiler used for compiling Python.
  """
  ...

def platform(aliased: bool=False, terse: bool=False) -> str:
  """
  Returns a single string identifying the underlying platform with as much useful information as possible (but no more :).
  """
  ...

def freedesktop_os_release() -> dict[str, str]:
  """
  Return operation system identification from freedesktop.org os-release
  """
  ...

class AndroidVer(NamedTuple):
  """
  Extends `NamedTuple` for android ver. Returned by `platform.android_ver()`.
  """

  release: str
  """
  Read `value.release` on a `AndroidVer` instance. The annotated type is `str`.
  """

  api_level: int
  """
  Read `value.api_level` on a `AndroidVer` instance. The annotated type is `int`.
  """

  manufacturer: str
  """
  Read `value.manufacturer` on a `AndroidVer` instance. The annotated type is `str`.
  """

  model: str
  """
  Read `value.model` on a `AndroidVer` instance. The annotated type is `str`.
  """

  device: str
  """
  Read `value.device` on a `AndroidVer` instance. The annotated type is `str`.
  """

  is_emulator: bool
  """
  Read `value.is_emulator` on a `AndroidVer` instance. The annotated type is `bool`.
  """

class IOSVersionInfo(NamedTuple):
  """
  Extends `NamedTuple` for ios version info. Returned by `platform.ios_ver()`.
  """

  system: str
  """
  Read `value.system` on a `IOSVersionInfo` instance. The annotated type is `str`.
  """

  release: str
  """
  Read `value.release` on a `IOSVersionInfo` instance. The annotated type is `str`.
  """

  model: str
  """
  Read `value.model` on a `IOSVersionInfo` instance. The annotated type is `str`.
  """

  is_simulator: bool
  """
  Read `value.is_simulator` on a `IOSVersionInfo` instance. The annotated type is `bool`.
  """

def android_ver(release: str='', api_level: int=0, manufacturer: str='', model: str='', device: str='', is_emulator: bool=False) -> AndroidVer:
  """
  Get Android device information. Returns a `collections.namedtuple` with the following attributes. Values which cannot be determined are set to the defaults given as parameters.
  """
  ...

def ios_ver(system: str='', release: str='', model: str='', is_simulator: bool=False) -> IOSVersionInfo:
  """
  Get iOS version information, and return it as a namedtuple: (system, release, model, is_simulator).
  """
  ...

def invalidate_caches() -> None:
  """
  Invalidate the cached results.
  """
  ...
