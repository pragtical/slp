"""
Import `multiprocessing.context` for context support. Its public interface includes `ProcessError`, `BufferTooShort`, `TimeoutError` and `AuthenticationError`.
"""

class ProcessError(Exception):
  """
  The base class of all `!multiprocessing` exceptions.
  """

class BufferTooShort(ProcessError):
  """
  Exception raised by `Connection.recv_bytes_into` when the supplied buffer object is too small for the message read.
  """

class TimeoutError(ProcessError):
  """
  Raised by methods with a timeout when the timeout expires.
  """

class AuthenticationError(ProcessError):
  """
  Raised when there is an authentication error.
  """

class BaseContext:
  """
  Represents base context in `multiprocessing.context`. Pass to `sharedctypes.Value()` and `sharedctypes.Array()`.
  """

  ProcessError: ClassVar[type[ProcessError]]
  """
  Class attribute. Access it on the class with `multiprocessing.context.BaseContext.ProcessError`.
  """

  BufferTooShort: ClassVar[type[BufferTooShort]]
  """
  Class attribute. Access it on the class with `multiprocessing.context.BaseContext.BufferTooShort`.
  """

  TimeoutError: ClassVar[type[TimeoutError]]
  """
  Class attribute. Access it on the class with `multiprocessing.context.BaseContext.TimeoutError`.
  """

  AuthenticationError: ClassVar[type[AuthenticationError]]
  """
  Class attribute. Access it on the class with `multiprocessing.context.BaseContext.AuthenticationError`.
  """

  def current_process(self) -> BaseProcess:
    """
    Return process object representing the current process
    """
    ...

  def parent_process(self) -> BaseProcess | None:
    """
    Return process object representing the parent process
    """
    ...

  def active_children(self) -> list[BaseProcess]:
    """
    Return list of process objects corresponding to live child processes
    """
    ...

  def cpu_count(self) -> int:
    """
    Returns the number of CPUs in the system
    """
    ...

  def Manager(self) -> SyncManager:
    """
    Returns a manager associated with a running server process
    """
    ...

  def Pipe(self, duplex: bool=True) -> tuple[Connection[Any, Any], Connection[Any, Any]]:
    """
    Returns two connection object connected by a pipe
    """
    ...

  def Pipe(self, duplex: bool=True) -> tuple[PipeConnection[Any, Any], PipeConnection[Any, Any]]:
    """
    Returns two connection object connected by a pipe
    """
    ...

  def Barrier(self, parties: int, action: Callable[..., object] | None=None, timeout: float | None=None) -> synchronize.Barrier:
    """
    Returns a barrier object
    """
    ...

  def BoundedSemaphore(self, value: int=1) -> synchronize.BoundedSemaphore:
    """
    Returns a bounded semaphore object
    """
    ...

  def Condition(self, lock: _LockLike | None=None) -> synchronize.Condition:
    """
    Returns a condition object
    """
    ...

  def Event(self) -> synchronize.Event:
    """
    Returns an event object
    """
    ...

  def Lock(self) -> synchronize.Lock:
    """
    Returns a non-recursive lock object
    """
    ...

  def RLock(self) -> synchronize.RLock:
    """
    Returns a recursive lock object
    """
    ...

  def Semaphore(self, value: int=1) -> synchronize.Semaphore:
    """
    Returns a semaphore object
    """
    ...

  def Queue(self, maxsize: int=0) -> queues.Queue[Any]:
    """
    Returns a queue object
    """
    ...

  def JoinableQueue(self, maxsize: int=0) -> queues.JoinableQueue[Any]:
    """
    Returns a queue object
    """
    ...

  def SimpleQueue(self) -> queues.SimpleQueue[Any]:
    """
    Returns a queue object
    """
    ...

  def Pool(self, processes: int | None=None, initializer: Callable[..., object] | None=None, initargs: Iterable[Any]=(), maxtasksperchild: int | None=None) -> _Pool:
    """
    Returns a process pool object
    """
    ...

  def RawValue(self, typecode_or_type: type[_CT], *args: Any) -> _CT:
    """
    Returns a shared object
    """
    ...

  def RawValue(self, typecode_or_type: str, *args: Any) -> Any:
    """
    Returns a shared object
    """
    ...

  def RawArray(self, typecode_or_type: type[_CT], size_or_initializer: int | Sequence[Any]) -> ctypes.Array[_CT]:
    """
    Returns a shared array
    """
    ...

  def RawArray(self, typecode_or_type: str, size_or_initializer: int | Sequence[Any]) -> Any:
    """
    Returns a shared array
    """
    ...

  def Value(self, typecode_or_type: type[_SimpleCData[_T]], *args: Any, lock: Literal[True] | _LockLike=True) -> Synchronized[_T]:
    """
    Returns a synchronized shared object
    """
    ...

  def Value(self, typecode_or_type: type[_CT], *args: Any, lock: Literal[False]) -> Synchronized[_CT]:
    """
    Returns a synchronized shared object
    """
    ...

  def Value(self, typecode_or_type: type[_CT], *args: Any, lock: Literal[True] | _LockLike=True) -> Synchronized[_CT]:
    """
    Returns a synchronized shared object
    """
    ...

  def Value(self, typecode_or_type: str, *args: Any, lock: Literal[True] | _LockLike=True) -> Synchronized[Any]:
    """
    Returns a synchronized shared object
    """
    ...

  def Value(self, typecode_or_type: str | type[_CData], *args: Any, lock: bool | _LockLike=True) -> Any:
    """
    Returns a synchronized shared object
    """
    ...

  def Array(self, typecode_or_type: type[_SimpleCData[_T]], size_or_initializer: int | Sequence[Any], *, lock: Literal[False]) -> SynchronizedArray[_T]:
    """
    Returns a synchronized shared array
    """
    ...

  def Array(self, typecode_or_type: type[c_char], size_or_initializer: int | Sequence[Any], *, lock: Literal[True] | _LockLike=True) -> SynchronizedString:
    """
    Returns a synchronized shared array
    """
    ...

  def Array(self, typecode_or_type: type[_SimpleCData[_T]], size_or_initializer: int | Sequence[Any], *, lock: Literal[True] | _LockLike=True) -> SynchronizedArray[_T]:
    """
    Returns a synchronized shared array
    """
    ...

  def Array(self, typecode_or_type: str, size_or_initializer: int | Sequence[Any], *, lock: Literal[True] | _LockLike=True) -> SynchronizedArray[Any]:
    """
    Returns a synchronized shared array
    """
    ...

  def Array(self, typecode_or_type: str | type[_CData], size_or_initializer: int | Sequence[Any], *, lock: bool | _LockLike=True) -> Any:
    """
    Returns a synchronized shared array
    """
    ...

  def freeze_support(self) -> None:
    """
    Check whether this is a fake forked process in a frozen executable. If so then run code specified by commandline and exit.
    """
    ...

  def get_logger(self) -> Logger:
    """
    Return package logger -- if it does not already exist then it is created.
    """
    ...

  def log_to_stderr(self, level: _LoggingLevel | None=None) -> Logger:
    """
    Turn on logging and add a handler which prints to stderr
    """
    ...

  def allow_connection_pickling(self) -> None:
    """
    Install support for sending connections and sockets between processes
    """
    ...

  def set_executable(self, executable: str) -> None:
    """
    Sets the path to a python.exe or pythonw.exe binary used to run child processes instead of sys.executable when using the 'spawn' start method. Useful for people embedding Python.
    """
    ...

  def set_forkserver_preload(self, module_names: list[str], *, on_error: Literal['ignore', 'warn', 'fail']='ignore') -> None:
    """
    Set list of module names to try to load in forkserver process. This is really just a hint.
    """
    ...

  def set_forkserver_preload(self, module_names: list[str]) -> None:
    """
    Set list of module names to try to load in forkserver process. This is really just a hint.
    """
    ...

  def get_context(self, method: None=None) -> DefaultContext:
    """
    Return a context object which has the same attributes as the `!multiprocessing` module.
    """
    ...

  def get_context(self, method: Literal['spawn']) -> SpawnContext:
    """
    Return a context object which has the same attributes as the `!multiprocessing` module.
    """
    ...

  def get_context(self, method: Literal['fork']) -> ForkContext:
    """
    Return a context object which has the same attributes as the `!multiprocessing` module.
    """
    ...

  def get_context(self, method: Literal['forkserver']) -> ForkServerContext:
    """
    Return a context object which has the same attributes as the `!multiprocessing` module.
    """
    ...

  def get_context(self, method: str) -> BaseContext:
    """
    Return a context object which has the same attributes as the `!multiprocessing` module.
    """
    ...

  def get_start_method(self, allow_none: Literal[False]=False) -> str:
    """
    Returns `self._name`.
    """
    ...

  def get_start_method(self, allow_none: bool) -> str | None:
    """
    Returns `self._name`.
    """
    ...

  def set_start_method(self, method: str | None, force: bool=False) -> None:
    """
    Set the method which should be used to start child processes. The *method* argument can be `'fork'`, `'spawn'` or `'forkserver'`. Raises `RuntimeError` if the start method has already been set and *force* is not `True`. If *method* is `None` and *force* is `True` then the start method is set to `None`. If *method* is `None` and *force* is `False` then the context is set to the default context.
    """
    ...

  reducer: str
  """
  Controls how objects will be reduced to a form that can be shared with other processes.
  """

  def reducer(self, reduction: str) -> None:
    """
    Controls how objects will be reduced to a form that can be shared with other processes.
    """
    ...

class Process(BaseProcess):
  """
  Process objects represent activity that is run in a separate process
  """

class DefaultContext(BaseContext):
  """
  Extends `BaseContext` for default context. Pass to `pool.Pool.Process()`.
  """

  Process: ClassVar[type[Process]]
  """
  Class attribute. Access it on the class with `multiprocessing.context.DefaultContext.Process`.
  """

  def get_start_method(self, allow_none: bool=False) -> str:
    """
    Return the name of start method used for starting processes.
    """
    ...

  def get_all_start_methods(self) -> list[str]:
    """
    Returns a list of the supported start methods, default first.
    """
    ...

class SpawnProcess(BaseProcess):
  """
  Process objects represent activity that is run in a separate process
  """

class SpawnContext(BaseContext):
  """
  Extends `BaseContext` for spawn context. Returned by `context.BaseContext.get_context()`.
  """

  Process: ClassVar[type[SpawnProcess]]
  """
  Class attribute. Access it on the class with `multiprocessing.context.SpawnContext.Process`.
  """

class ForkProcess(BaseProcess):
  """
  Process objects represent activity that is run in a separate process
  """

class ForkServerProcess(BaseProcess):
  """
  Process objects represent activity that is run in a separate process
  """

class ForkContext(BaseContext):
  """
  Extends `BaseContext` for fork context. Returned by `context.BaseContext.get_context()`.
  """

  Process: ClassVar[type[ForkProcess]]
  """
  Class attribute. Access it on the class with `multiprocessing.context.ForkContext.Process`.
  """

class ForkServerContext(BaseContext):
  """
  Extends `BaseContext` for fork server context. Returned by `context.BaseContext.get_context()`.
  """

  Process: ClassVar[type[ForkServerProcess]]
  """
  Class attribute. Access it on the class with `multiprocessing.context.ForkServerContext.Process`.
  """

def get_spawning_popen() -> popen_forkserver.Popen | popen_spawn_posix.Popen | None:
  """
  Returns `getattr(_tls, 'spawning_popen', None)`.
  """
  ...

def set_spawning_popen(popen: popen_forkserver.Popen | popen_spawn_posix.Popen | None) -> None:
  """
  Set spawning popen for `context`.
  """
  ...

def get_spawning_popen() -> popen_spawn_win32.Popen | None:
  """
  Returns `getattr(_tls, 'spawning_popen', None)`.
  """
  ...

def set_spawning_popen(popen: popen_spawn_win32.Popen | None) -> None:
  """
  Set spawning popen for `context`.
  """
  ...

def assert_spawning(obj: Any) -> None:
  """
  Assert spawning for `context`. For a `context` instance, call `obj.assert_spawning(obj)`.
  """
  ...
