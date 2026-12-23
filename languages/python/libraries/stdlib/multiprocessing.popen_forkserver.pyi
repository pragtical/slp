"""
Import `multiprocessing.popen_forkserver` for popen forkserver support. Its public interface includes `Popen`.
"""

class Popen:
  """
  Represents popen in `multiprocessing.popen_forkserver`. Pass to `context.set_spawning_popen()`.
  """

  DupFd: ClassVar[type[_DupFd]]
  """
  Class attribute. Access it on the class with `multiprocessing.popen_forkserver.Popen.DupFd`.
  """

  finalizer: Finalize
  """
  Read `value.finalizer` on a `Popen` instance. The annotated type is `Finalize`.
  """
