"""
Utilities for comparing files and directories.
"""

DEFAULT_IGNORES: list[str]
"""
Reference `filecmp.DEFAULT_IGNORES` by name instead of assuming a particular numeric value. Check availability with `hasattr(filecmp, 'DEFAULT_IGNORES')` on other platforms.
"""

BUFSIZE: int
"""
Declared as `BUFSIZE = 8192`. Use the symbolic name because values can differ between platforms or releases.
"""

def cmp(f1: StrOrBytesPath, f2: StrOrBytesPath, shallow: bool | Literal[0, 1]=True) -> bool:
  """
  Compare two files.
  """
  ...

def cmpfiles(a: GenericPath[AnyStr], b: GenericPath[AnyStr], common: Iterable[GenericPath[AnyStr]], shallow: bool | Literal[0, 1]=True) -> tuple[list[AnyStr], list[AnyStr], list[AnyStr]]:
  """
  Compare common files in two directories.
  """
  ...

class dircmp:
  """
  A class that manages the comparison of 2 directories.
  """

  left: AnyStr
  """
  The directory *a*.
  """

  right: AnyStr
  """
  The directory *b*.
  """

  hide: Sequence[AnyStr]
  """
  Read `value.hide` on a `dircmp` instance. The annotated type is `Sequence[AnyStr]`.
  """

  ignore: Sequence[AnyStr]
  """
  Read `value.ignore` on a `dircmp` instance. The annotated type is `Sequence[AnyStr]`.
  """

  subdirs: dict[AnyStr, dircmp[AnyStr]]
  """
  A dictionary mapping names in `common_dirs` to `dircmp` instances (or MyDirCmp instances if this instance is of type MyDirCmp, a subclass of `dircmp`).
  """

  same_files: list[AnyStr]
  """
  Files which are identical in both *a* and *b*, using the class's file comparison operator.
  """

  diff_files: list[AnyStr]
  """
  Files which are in both *a* and *b*, whose contents differ according to the class's file comparison operator.
  """

  funny_files: list[AnyStr]
  """
  Files which are in both *a* and *b*, but could not be compared.
  """

  common_dirs: list[AnyStr]
  """
  Subdirectories in both *a* and *b*.
  """

  common_files: list[AnyStr]
  """
  Files in both *a* and *b*.
  """

  common_funny: list[AnyStr]
  """
  Names in both *a* and *b*, such that the type differs between the directories, or names for which `os.stat` reports an error.
  """

  common: list[AnyStr]
  """
  Files and subdirectories in both *a* and *b*.
  """

  left_only: list[AnyStr]
  """
  Files and subdirectories only in *a*.
  """

  right_only: list[AnyStr]
  """
  Files and subdirectories only in *b*.
  """

  left_list: list[AnyStr]
  """
  Files and subdirectories in *a*, filtered by *hide* and *ignore*.
  """

  right_list: list[AnyStr]
  """
  Files and subdirectories in *b*, filtered by *hide* and *ignore*.
  """

  def report(self) -> None:
    """
    Print (to `sys.stdout`) a comparison between *a* and *b*.
    """
    ...

  def report_partial_closure(self) -> None:
    """
    Print a comparison between *a* and *b* and common immediate subdirectories.
    """
    ...

  def report_full_closure(self) -> None:
    """
    Print a comparison between *a* and *b* and common subdirectories (recursively).
    """
    ...

  methodmap: dict[str, Callable[[], None]]
  """
  Read `value.methodmap` on a `dircmp` instance. Handle `None` before using the value.
  """

  def phase0(self) -> None:
    """
    Phase0 using `dircmp`. Use `filecmp.dircmp.phase0` from `filecmp`.
    """
    ...

  def phase1(self) -> None:
    """
    Phase1 using `dircmp`. Use `filecmp.dircmp.phase1` from `filecmp`.
    """
    ...

  def phase2(self) -> None:
    """
    Phase2 using `dircmp`. Use `filecmp.dircmp.phase2` from `filecmp`.
    """
    ...

  def phase3(self) -> None:
    """
    Phase3 using `dircmp`. Use `filecmp.dircmp.phase3` from `filecmp`.
    """
    ...

  def phase4(self) -> None:
    """
    Phase4 using `dircmp`. Use `filecmp.dircmp.phase4` from `filecmp`.
    """
    ...

  def phase4_closure(self) -> None:
    """
    Phase4 closure using `dircmp`. Use `filecmp.dircmp.phase4_closure` from `filecmp`.
    """
    ...

def clear_cache() -> None:
  """
  Clear the filecmp cache.
  """
  ...
