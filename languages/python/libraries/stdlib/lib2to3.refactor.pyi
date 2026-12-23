"""
Removed in Python 3.13. Refactoring framework.
"""

def get_all_fix_names(fixer_pkg: str, remove_prefix: bool=True) -> list[str]:
  """
  Return a sorted list of all available fix names in the given package.
  """
  ...

def get_fixers_from_package(pkg_name: str) -> list[str]:
  """
  Return the fully qualified names for fixers in the package pkg_name.
  """
  ...

class FixerError(Exception):
  """
  A fixer could not be loaded.
  """

class RefactoringTool:
  """
  Represents refactoring tool in `lib2to3.refactor`. Use `get_fixers`, `log_error`, `log_message` and `log_debug` to work with an instance.
  """

  CLASS_PREFIX: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.refactor.RefactoringTool.CLASS_PREFIX`.
  """

  FILE_PREFIX: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.refactor.RefactoringTool.FILE_PREFIX`.
  """

  fixers: Iterable[str]
  """
  Read `value.fixers` on a `RefactoringTool` instance. The annotated type is `Iterable[str]`.
  """

  explicit: Container[str]
  """
  Read `value.explicit` on a `RefactoringTool` instance. The annotated type is `Container[str]`.
  """

  options: dict[str, Any]
  """
  Read `value.options` on a `RefactoringTool` instance. The annotated type is `dict[str, Any]`.
  """

  grammar: Grammar
  """
  Read `value.grammar` on a `RefactoringTool` instance. The annotated type is `Grammar`.
  """

  write_unchanged_files: bool
  """
  Read `value.write_unchanged_files` on a `RefactoringTool` instance. The annotated type is `bool`.
  """

  errors: list[tuple[str, Iterable[str], dict[str, _ExcInfoType]]]
  """
  Read `value.errors` on a `RefactoringTool` instance. The annotated type is `list[tuple[str, Iterable[str], dict[str, _ExcInfoType]]]`.
  """

  logger: Logger
  """
  Read `value.logger` on a `RefactoringTool` instance. The annotated type is `Logger`.
  """

  fixer_log: list[str]
  """
  Read `value.fixer_log` on a `RefactoringTool` instance. The annotated type is `list[str]`.
  """

  wrote: bool
  """
  Read `value.wrote` on a `RefactoringTool` instance. The annotated type is `bool`.
  """

  driver: Driver
  """
  Read `value.driver` on a `RefactoringTool` instance. The annotated type is `Driver`.
  """

  pre_order: list[BaseFix]
  """
  Read `value.pre_order` on a `RefactoringTool` instance. The annotated type is `list[BaseFix]`.
  """

  post_order: list[BaseFix]
  """
  Read `value.post_order` on a `RefactoringTool` instance. The annotated type is `list[BaseFix]`.
  """

  files: list[StrPath]
  """
  Read `value.files` on a `RefactoringTool` instance. The annotated type is `list[StrPath]`.
  """

  BM: BottomMatcher
  """
  Read `value.BM` on a `RefactoringTool` instance. The annotated type is `BottomMatcher`.
  """

  bmi_pre_order: list[BaseFix]
  """
  Read `value.bmi_pre_order` on a `RefactoringTool` instance. The annotated type is `list[BaseFix]`.
  """

  bmi_post_order: list[BaseFix]
  """
  Read `value.bmi_post_order` on a `RefactoringTool` instance. The annotated type is `list[BaseFix]`.
  """

  def get_fixers(self) -> tuple[list[BaseFix], list[BaseFix]]:
    """
    Inspects the options to load the requested patterns and handlers.
    """
    ...

  def log_error(self, msg: str, *args: Iterable[str], **kwargs: _ExcInfoType) -> NoReturn:
    """
    Called when an error occurs.
    """
    ...

  def log_message(self, msg: object) -> None:
    """
    Hook to log a message.
    """
    ...

  def log_message(self, msg: str, *args: object) -> None:
    """
    Hook to log a message.
    """
    ...

  def log_debug(self, msg: object) -> None:
    """
    Log debug for `RefactoringTool`. For a `RefactoringTool` instance, call `obj.log_debug(msg)`.
    """
    ...

  def log_debug(self, msg: str, *args: object) -> None:
    """
    Log debug using `RefactoringTool`. Supply `msg` to select the input.
    """
    ...

  def print_output(self, old_text: str, new_text: str, filename: StrPath, equal: bool) -> None:
    """
    Called with the old version, new version, and filename of a refactored file.
    """
    ...

  def refactor(self, items: Iterable[str], write: bool=False, doctests_only: bool=False) -> None:
    """
    Refactor a list of files and directories.
    """
    ...

  def refactor_dir(self, dir_name: str, write: bool=False, doctests_only: bool=False) -> None:
    """
    Descends down a directory and refactor every Python file found.
    """
    ...

  def refactor_file(self, filename: StrPath, write: bool=False, doctests_only: bool=False) -> None:
    """
    Refactors a file.
    """
    ...

  def refactor_string(self, data: str, name: str) -> Node | None:
    """
    Refactor a given input string.
    """
    ...

  def refactor_stdin(self, doctests_only: bool=False) -> None:
    """
    Refactor stdin for `RefactoringTool`. For a `RefactoringTool` instance, call `obj.refactor_stdin(doctests_only)`.
    """
    ...

  def refactor_tree(self, tree: Node, name: str) -> bool:
    """
    Refactors a parse tree (modifying the tree in place).
    """
    ...

  def traverse_by(self, fixers: SupportsGetItem[int, Iterable[BaseFix]] | None, traversal: Iterable[Node]) -> None:
    """
    Traverse an AST, applying a set of fixers to each node.
    """
    ...

  def processed_file(self, new_text: str, filename: StrPath, old_text: str | None=None, write: bool=False, encoding: str | None=None) -> None:
    """
    Called when a file has been refactored and there may be changes.
    """
    ...

  def write_file(self, new_text: str, filename: FileDescriptorOrPath, old_text: str, encoding: str | None=None) -> None:
    """
    Writes a string to a file.
    """
    ...

  PS1: str
  """
  Declared as `PS1 = '>>> '`. Use the symbolic name because values can differ between platforms or releases.
  """

  PS2: str
  """
  Declared as `PS2 = '... '`. Use the symbolic name because values can differ between platforms or releases.
  """

  def refactor_docstring(self, input: str, filename: StrPath) -> str:
    """
    Refactors a docstring, looking for doctests.
    """
    ...

  def refactor_doctest(self, block: list[str], lineno: int, indent: int, filename: StrPath) -> list[str]:
    """
    Refactors one doctest.
    """
    ...

  def summarize(self) -> None:
    """
    Summarize using `RefactoringTool`. Use `refactor.RefactoringTool.summarize` from `lib2to3.refactor`.
    """
    ...

  def parse_block(self, block: Iterable[str], lineno: int, indent: int) -> Node:
    """
    Parses a block into a tree.
    """
    ...

  def wrap_toks(self, block: Iterable[str], lineno: int, indent: int) -> Generator[tuple[int, str, tuple[int, int], tuple[int, int], str]]:
    """
    Wraps a tokenize stream to systematically modify start/end.
    """
    ...

  def gen_lines(self, block: Iterable[str], indent: int) -> Generator[str]:
    """
    Generates lines as expected by tokenize from a list of lines.
    """
    ...

class MultiprocessingUnsupported(Exception):
  """
  Extends `Exception` for multiprocessing unsupported. Refer to it as `lib2to3.refactor.MultiprocessingUnsupported` in annotations and type checks.
  """

class MultiprocessRefactoringTool(RefactoringTool):
  """
  Extends `RefactoringTool` for multiprocess refactoring tool. Use `refactor` to work with an instance.
  """

  queue: JoinableQueue[None | tuple[Iterable[str], bool | int]] | None
  """
  Read `value.queue` on a `MultiprocessRefactoringTool` instance. Handle `None` before using the value.
  """

  output_lock: Lock | None
  """
  Read `value.output_lock` on a `MultiprocessRefactoringTool` instance. Handle `None` before using the value.
  """

  def refactor(self, items: Iterable[str], write: bool=False, doctests_only: bool=False, num_processes: int=1) -> None:
    """
    Refactor a list of files and directories.
    """
    ...
