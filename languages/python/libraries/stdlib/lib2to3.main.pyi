"""
Removed in Python 3.13. Main program for 2to3.
"""

def diff_texts(a: str, b: str, filename: str) -> Iterator[str]:
  """
  Return a unified diff of two strings.
  """
  ...

class StdoutRefactoringTool:
  """
  A refactoring tool that can avoid overwriting its input files. Prints output to stdout.
  """

  nobackups: bool
  """
  Read `value.nobackups` on a `StdoutRefactoringTool` instance. The annotated type is `bool`.
  """

  show_diffs: bool
  """
  Read `value.show_diffs` on a `StdoutRefactoringTool` instance. The annotated type is `bool`.
  """

  def log_error(self, msg: str, *args: Iterable[str], exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
    """
    Log error using `StdoutRefactoringTool`. Supply `msg`, `exc_info` and `stack_info` to select the input.
    """
    ...

  def write_file(self, new_text: str, filename: FileDescriptorOrPath, old_text: str, encoding: str | None) -> None:
    """
    Write file for `StdoutRefactoringTool`.
    """
    ...

  def print_output(self, old: str, new: str, filename: str, equal: bool) -> None:
    """
    Display output for `StdoutRefactoringTool`.
    """
    ...

def warn(msg: object) -> None:
  """
  Delegates to `print('WARNING: %s' % (msg,), file=sys.stderr)`.
  """
  ...

def main(fixer_pkg: str, args: Sequence[AnyStr] | None=None) -> Literal[0, 1, 2]:
  """
  Main program.
  """
  ...

refactor: ..refactor
"""
Re-exported from `.`. Import `refactor` from this public module.
"""
