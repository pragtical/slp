"""
Import `multiprocessing.popen_spawn_posix` for popen spawn POSIX support. Its public interface includes `Popen`.
"""

class Popen:
  """
  Represents popen in `multiprocessing.popen_spawn_posix`. Pass to `context.set_spawning_popen()`.
  """

  DupFd: ClassVar[type[_DupFd]]
  """
  Class attribute. Access it on the class with `multiprocessing.popen_spawn_posix.Popen.DupFd`.
  """

  finalizer: Finalize
  """
  Read `value.finalizer` on a `Popen` instance. The annotated type is `Finalize`.
  """

  pid: int
  """
  Read `value.pid` on a `Popen` instance. The annotated type is `int`.
  """

  sentinel: int
  """
  Read `value.sentinel` on a `Popen` instance. The annotated type is `int`.
  """
