"""
Import `multiprocessing.heap` for heap support. Its public interface includes `Arena`, `reduce_arena`, `rebuild_arena` and `Heap`.
"""

class Arena:
  """
  A shared memory area backed by a temporary file (POSIX).
  """

  size: int
  """
  Read `value.size` on a `Arena` instance. The annotated type is `int`.
  """

  buffer: mmap
  """
  Read `value.buffer` on a `Arena` instance. The annotated type is `mmap`.
  """

  name: str
  """
  Read `value.name` on a `Arena` instance. The annotated type is `str`.
  """

  fd: int
  """
  Read `value.fd` on a `Arena` instance. The annotated type is `int`.
  """

def reduce_arena(a: Arena) -> tuple[Callable[[int, _SupportsDetach], Arena], tuple[int, popen_forkserver._DupFd | popen_spawn_posix._DupFd | resource_sharer.DupFd]]:
  """
  Reduce arena for `heap`. For a `heap` instance, call `obj.reduce_arena(a)`.
  """
  ...

def rebuild_arena(size: int, dupfd: _SupportsDetach) -> Arena:
  """
  Rebuild arena for `heap`. For a `heap` instance, call `obj.rebuild_arena(size, dupfd)`.
  """
  ...

class Heap:
  """
  Represents heap in `multiprocessing.heap`. Use `free` and `malloc` to work with an instance.
  """

  def free(self, block: _Block) -> None:
    """
    Free for `Heap`. For a `Heap` instance, call `obj.free(block)`.
    """
    ...

  def malloc(self, size: int) -> _Block:
    """
    Malloc for `Heap`. For a `Heap` instance, call `obj.malloc(size)`.
    """
    ...

class BufferWrapper:
  """
  Represents buffer wrapper in `multiprocessing.heap`. Use `create_memoryview` to work with an instance.
  """

  def create_memoryview(self) -> memoryview:
    """
    Create memoryview for `BufferWrapper`.
    """
    ...
