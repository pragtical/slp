"""
Tools to analyze tasks running in asyncio programs.
"""

class NodeType(Enum):
  """
  Create a collection of name/value pairs.
  """

  COROUTINE: int
  """
  Declared as `COROUTINE = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  TASK: int
  """
  Declared as `TASK = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

class CycleFoundException(Exception):
  """
  Raised when there is a cycle when drawing the call tree.
  """

  cycles: list[list[int]]
  """
  Read `value.cycles` on a `CycleFoundException` instance. The annotated type is `list[list[int]]`.
  """

  id2name: dict[int, str]
  """
  Read `value.id2name` on a `CycleFoundException` instance. The annotated type is `dict[int, str]`.
  """

def get_all_awaited_by(pid: SupportsIndex) -> list[_AwaitedInfo]:
  """
  Read all awaited by from `tools`.
  """
  ...

def build_async_tree(result: Iterable[_AwaitedInfo], task_emoji: str='(T)', cor_emoji: str='') -> list[list[str]]:
  """
  Build a list of strings for pretty-print an async call tree.
  """
  ...

def build_task_table(result: Iterable[_AwaitedInfo]) -> list[list[int | str]]:
  """
  Build task table for `tools`.
  """
  ...

def exit_with_permission_help_text() -> None:
  """
  Prints a message pointing to platform-specific permission help text and exits the program. This function is called when a PermissionError is encountered while trying to attach to a process.
  """
  ...

def display_awaited_by_tasks_table(pid: SupportsIndex, retries: SupportsIndex=3) -> None:
  """
  Build and print a table of all pending tasks under `pid`.
  """
  ...

def display_awaited_by_tasks_tree(pid: SupportsIndex, retries: SupportsIndex=3) -> None:
  """
  Build and print a tree of all pending tasks under `pid`.
  """
  ...

def display_awaited_by_tasks_table(pid: SupportsIndex) -> None:
  """
  Build and print a table of all pending tasks under `pid`.
  """
  ...

def display_awaited_by_tasks_tree(pid: SupportsIndex) -> None:
  """
  Build and print a tree of all pending tasks under `pid`.
  """
  ...
