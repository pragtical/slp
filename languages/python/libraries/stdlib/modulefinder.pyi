"""
Find modules used by a script, using introspection.
"""

LOAD_CONST: int
"""
Reference `modulefinder.LOAD_CONST` by name instead of assuming a particular numeric value. Check availability with `hasattr(modulefinder, 'LOAD_CONST')` on other platforms.
"""

IMPORT_NAME: int
"""
Reference `modulefinder.IMPORT_NAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(modulefinder, 'IMPORT_NAME')` on other platforms.
"""

STORE_NAME: int
"""
Reference `modulefinder.STORE_NAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(modulefinder, 'STORE_NAME')` on other platforms.
"""

STORE_GLOBAL: int
"""
Reference `modulefinder.STORE_GLOBAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(modulefinder, 'STORE_GLOBAL')` on other platforms.
"""

STORE_OPS: tuple[int, int]
"""
Reference `modulefinder.STORE_OPS` by name instead of assuming a particular numeric value. Check availability with `hasattr(modulefinder, 'STORE_OPS')` on other platforms.
"""

EXTENDED_ARG: int
"""
Reference `modulefinder.EXTENDED_ARG` by name instead of assuming a particular numeric value. Check availability with `hasattr(modulefinder, 'EXTENDED_ARG')` on other platforms.
"""

packagePathMap: dict[str, list[str]]
"""
Access `modulefinder.packagePathMap` as a `dict[str, list[str]]` value after importing `modulefinder`.
"""

def AddPackagePath(packagename: str, path: str) -> None:
  """
  Record that the package named *pkg_name* can be found in the specified *path*.
  """
  ...

replacePackageMap: dict[str, str]
"""
Access `modulefinder.replacePackageMap` as a `dict[str, str]` value after importing `modulefinder`.
"""

def ReplacePackage(oldname: str, newname: str) -> None:
  """
  Allows specifying that the module named *oldname* is in fact the package named *newname*.
  """
  ...

class Module:
  """
  Represents module in `modulefinder`. Pass to `modulefinder.ModuleFinder.import_hook()` and `modulefinder.ModuleFinder.determine_parent()`.
  """

class ModuleFinder:
  """
  This class provides `run_script` and `report` methods to determine the set of modules imported by a script. *path* can be a list of directories to search for modules; if not specified, `sys.path` is used.  *debug* sets the debugging level; higher values make the class print debugging messages about what it's doing. *excludes* is a list of module names to exclude from the analysis. *replace_paths* is a list of `(oldpath, newpath)` tuples that will be replaced in module paths.
  """

  modules: dict[str, Module]
  """
  A dictionary mapping module names to modules. See
  """

  path: list[str]
  """
  Read `value.path` on a `ModuleFinder` instance. The annotated type is `list[str]`.
  """

  badmodules: dict[str, dict[str, int]]
  """
  Read `value.badmodules` on a `ModuleFinder` instance. The annotated type is `dict[str, dict[str, int]]`.
  """

  debug: int
  """
  Read `value.debug` on a `ModuleFinder` instance. The annotated type is `int`.
  """

  indent: int
  """
  Read `value.indent` on a `ModuleFinder` instance. The annotated type is `int`.
  """

  excludes: Container[str]
  """
  Read `value.excludes` on a `ModuleFinder` instance. The annotated type is `Container[str]`.
  """

  replace_paths: Sequence[tuple[str, str]]
  """
  Read `value.replace_paths` on a `ModuleFinder` instance. The annotated type is `Sequence[tuple[str, str]]`.
  """

  def msg(self, level: int, str: str, *args: Any) -> None:
    """
    Message using `ModuleFinder`. Supply `level` and `str` to select the input.
    """
    ...

  def msgin(self, *args: Any) -> None:
    """
    Msgin using `ModuleFinder`. Use `modulefinder.ModuleFinder.msgin` from `modulefinder`.
    """
    ...

  def msgout(self, *args: Any) -> None:
    """
    Msgout using `ModuleFinder`. Use `modulefinder.ModuleFinder.msgout` from `modulefinder`.
    """
    ...

  def run_script(self, pathname: str) -> None:
    """
    Analyze the contents of the *pathname* file, which must contain Python code.
    """
    ...

  def load_file(self, pathname: str) -> None:
    """
    Load file for `ModuleFinder`.
    """
    ...

  def import_hook(self, name: str, caller: Module | None=None, fromlist: list[str] | None=None, level: int=-1) -> Module | None:
    """
    Import hook for `ModuleFinder`. For a `ModuleFinder` instance, call `obj.import_hook(name, caller, fromlist, level)`.
    """
    ...

  def determine_parent(self, caller: Module | None, level: int=-1) -> Module | None:
    """
    Determine parent for `ModuleFinder`. For a `ModuleFinder` instance, call `obj.determine_parent(caller, level)`.
    """
    ...

  def find_head_package(self, parent: Module, name: str) -> tuple[Module, str]:
    """
    Locate head package for `ModuleFinder`.
    """
    ...

  def load_tail(self, q: Module, tail: str) -> Module:
    """
    Load tail for `ModuleFinder`.
    """
    ...

  def ensure_fromlist(self, m: Module, fromlist: Iterable[str], recursive: int=0) -> None:
    """
    Ensure fromlist for `ModuleFinder`. For a `ModuleFinder` instance, call `obj.ensure_fromlist(m, fromlist, recursive)`.
    """
    ...

  def find_all_submodules(self, m: Module) -> Iterable[str]:
    """
    Locate all submodules for `ModuleFinder`.
    """
    ...

  def import_module(self, partname: str, fqname: str, parent: Module) -> Module | None:
    """
    Import module for `ModuleFinder`. For a `ModuleFinder` instance, call `obj.import_module(partname, fqname, parent)`.
    """
    ...

  def load_module(self, fqname: str, fp: IO[str], pathname: str, file_info: tuple[str, str, str]) -> Module:
    """
    Load module for `ModuleFinder`.
    """
    ...

  def scan_opcodes(self, co: CodeType) -> Iterator[tuple[str, tuple[Any, ...]]]:
    """
    Scan opcodes for `ModuleFinder`. For a `ModuleFinder` instance, call `obj.scan_opcodes(co)`.
    """
    ...

  def scan_code(self, co: CodeType, m: Module) -> None:
    """
    Scan code for `ModuleFinder`. For a `ModuleFinder` instance, call `obj.scan_code(co, m)`.
    """
    ...

  def load_package(self, fqname: str, pathname: str) -> Module:
    """
    Load package for `ModuleFinder`.
    """
    ...

  def add_module(self, fqname: str) -> Module:
    """
    Register module for `ModuleFinder`.
    """
    ...

  def find_module(self, name: str, path: str | None, parent: Module | None=None) -> tuple[IO[Any] | None, str | None, tuple[str, str, int]]:
    """
    Locate module for `ModuleFinder`.
    """
    ...

  def report(self) -> None:
    """
    Print a report to stdout, listing the found modules with their paths, as well as modules that are missing, or seem to be missing.
    """
    ...

  def any_missing(self) -> list[str]:
    """
    Return a list of modules that appear to be missing. Use any_missing_maybe() if you want to know which modules are certain to be missing, and which *may* be missing.
    """
    ...

  def any_missing_maybe(self) -> tuple[list[str], list[str]]:
    """
    Return two lists, one with modules that are certainly missing and one with modules that *may* be missing. The latter names could either be submodules *or* just global names in the package.
    """
    ...

  def replace_paths_in_code(self, co: CodeType) -> CodeType:
    """
    Replace paths in code for `ModuleFinder`. For a `ModuleFinder` instance, call `obj.replace_paths_in_code(co)`.
    """
    ...

def test() -> ModuleFinder | None:
  """
  Test using `modulefinder`. The result is returned as `ModuleFinder | None`.
  """
  ...
