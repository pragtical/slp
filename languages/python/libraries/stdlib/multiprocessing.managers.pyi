"""
Import `multiprocessing.managers` for managers support. Its public interface includes `Namespace`, `Token`, `BaseProxy` and `ValueProxy`.
"""

class Namespace:
  """
  A type that can register with `SyncManager`.
  """

class Token:
  """
  Type to uniquely identify a shared object
  """

  typeid: str | bytes | None
  """
  Read `value.typeid` on a `Token` instance. Handle `None` before using the value.
  """

  address: _Address | None
  """
  Read `value.address` on a `Token` instance. Handle `None` before using the value.
  """

  id: str | bytes | int | None
  """
  Read `value.id` on a `Token` instance. Handle `None` before using the value.
  """

class BaseProxy:
  """
  A base for proxies of shared objects
  """

class ValueProxy(BaseProxy):
  """
  A base for proxies of shared objects
  """

  def get(self) -> _T:
    """
    Returns `self._callmethod('get')`.
    """
    ...

  def set(self, value: _T) -> None:
    """
    Returns `self._callmethod('set', (value,))`.
    """
    ...

  value: _T
  """
  Read `value.value` on a `ValueProxy` instance. The annotated type is `_T`.
  """

class DictProxy:
  """
  A base for proxies of shared objects
  """

class DictProxy(BaseProxy):
  """
  A base for proxies of shared objects
  """

  def copy(self) -> dict[_KT, _VT]:
    """
    Return a shallow copy of the dict.
    """
    ...

  def get(self, key: _KT, /) -> _VT | None:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def get(self, key: _KT, default: _VT, /) -> _VT:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def get(self, key: _KT, default: _T, /) -> _VT | _T:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def pop(self, key: _KT, /) -> _VT:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value.
    """
    ...

  def pop(self, key: _KT, default: _VT, /) -> _VT:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value.
    """
    ...

  def pop(self, key: _KT, default: _T, /) -> _VT | _T:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value.
    """
    ...

  def keys(self) -> list[_KT]:
    """
    Return a set-like object providing a view on the dict's keys.
    """
    ...

  def items(self) -> list[tuple[_KT, _VT]]:
    """
    Return a set-like object providing a view on the dict's items.
    """
    ...

  def values(self) -> list[_VT]:
    """
    Return an object providing a view on the dict's values.
    """
    ...

class SetProxy:
  """
  A base for proxies of shared objects
  """

class BaseListProxy(BaseProxy):
  """
  A base for proxies of shared objects
  """

  def append(self, object: _T, /) -> None:
    """
    Append object to the end of the list.
    """
    ...

  def extend(self, iterable: Iterable[_T], /) -> None:
    """
    Extend list by appending elements from the iterable.
    """
    ...

  def pop(self, index: SupportsIndex=..., /) -> _T:
    """
    Remove and return item at index (default last).
    """
    ...

  def index(self, value: _T, start: SupportsIndex=..., stop: SupportsIndex=..., /) -> int:
    """
    Return first index of value.
    """
    ...

  def count(self, value: _T, /) -> int:
    """
    Return number of occurrences of value.
    """
    ...

  def insert(self, index: SupportsIndex, object: _T, /) -> None:
    """
    Insert object before index.
    """
    ...

  def remove(self, value: _T, /) -> None:
    """
    Remove first occurrence of value.
    """
    ...

  def clear(self) -> None:
    """
    Remove all items from list.
    """
    ...

  def copy(self) -> list[_T]:
    """
    Return a shallow copy of the list.
    """
    ...

  def sort(self, *, key: None=None, reverse: bool=...) -> None:
    """
    Sort the list in ascending order and return None.
    """
    ...

  def sort(self, *, key: Callable[[_T], SupportsRichComparison], reverse: bool=...) -> None:
    """
    Sort the list in ascending order and return None.
    """
    ...

class ListProxy:
  """
  A base for proxies of shared objects
  """

class Server:
  """
  Server class which runs in a process controlled by a manager object
  """

  address: _Address | None
  """
  Read `value.address` on a `Server` instance. Handle `None` before using the value.
  """

  id_to_obj: dict[str, tuple[Any, set[str], dict[str, str]]]
  """
  Read `value.id_to_obj` on a `Server` instance. The annotated type is `dict[str, tuple[Any, set[str], dict[str, str]]]`.
  """

  fallback_mapping: dict[str, Callable[[_ServerConnection, str, Any], Any]]
  """
  Read `value.fallback_mapping` on a `Server` instance. The annotated type is `dict[str, Callable[[_ServerConnection, str, Any], Any]]`.
  """

  public: list[str]
  """
  Read `value.public` on a `Server` instance. The annotated type is `list[str]`.
  """

  def serve_forever(self) -> None:
    """
    Run the server forever
    """
    ...

  def accepter(self) -> None:
    """
    Accepter using `Server`. Use `managers.Server.accepter` from `multiprocessing.managers`.
    """
    ...

  def handle_request(self, conn: _ServerConnection) -> None:
    """
    Handle a new connection
    """
    ...

  def serve_client(self, conn: _ServerConnection) -> None:
    """
    Handle requests from the proxies in a particular process/thread
    """
    ...

  def fallback_getvalue(self, conn: _ServerConnection, ident: str, obj: _T) -> _T:
    """
    Fallback getvalue for `Server`. For a `Server` instance, call `obj.fallback_getvalue(conn, ident, obj)`.
    """
    ...

  def fallback_str(self, conn: _ServerConnection, ident: str, obj: Any) -> str:
    """
    Returns `str(obj)`.
    """
    ...

  def fallback_repr(self, conn: _ServerConnection, ident: str, obj: Any) -> str:
    """
    Returns `repr(obj)`.
    """
    ...

  def dummy(self, c: _ServerConnection) -> None:
    """
    Dummy for `Server`. For a `Server` instance, call `obj.dummy(c)`.
    """
    ...

  def debug_info(self, c: _ServerConnection) -> str:
    """
    Return some info --- useful to spot problems with refcounting
    """
    ...

  def number_of_objects(self, c: _ServerConnection) -> int:
    """
    Number of shared objects
    """
    ...

  def shutdown(self, c: _ServerConnection) -> None:
    """
    Shutdown this process
    """
    ...

  def create(self, c: _ServerConnection, typeid: str, /, *args: Any, **kwds: Any) -> tuple[str, tuple[str, ...]]:
    """
    Create a new shared object and return its id
    """
    ...

  def get_methods(self, c: _ServerConnection, token: Token) -> set[str]:
    """
    Return the methods of the shared object indicated by token
    """
    ...

  def accept_connection(self, c: _ServerConnection, name: str) -> None:
    """
    Spawn a new thread to serve this connection
    """
    ...

  def incref(self, c: _ServerConnection, ident: str) -> None:
    """
    Incref for `Server`. For a `Server` instance, call `obj.incref(c, ident)`.
    """
    ...

  def decref(self, c: _ServerConnection, ident: str) -> None:
    """
    Decref for `Server`. For a `Server` instance, call `obj.decref(c, ident)`.
    """
    ...

class BaseManager:
  """
  Base class for managers
  """

  def get_server(self) -> Server:
    """
    Return server object with serve_forever() method and address attribute
    """
    ...

  def connect(self) -> None:
    """
    Connect manager object to the server process
    """
    ...

  def start(self, initializer: Callable[..., object] | None=None, initargs: Iterable[Any]=()) -> None:
    """
    Spawn a server process for this manager object
    """
    ...

  shutdown: _Finalize
  """
  Stop the process used by the manager.  This is only available if
  """

  def join(self, timeout: float | None=None) -> None:
    """
    Join the manager process (if it has been spawned)
    """
    ...

  address: _Address | None
  """
  The address used by the manager.
  """

  def register(self, typeid: str, callable: Callable[..., object] | None=None, proxytype: Any=None, exposed: Sequence[str] | None=None, method_to_typeid: Mapping[str, str] | None=None, create_method: bool=True) -> None:
    """
    Register a typeid with the manager type
    """
    ...

class SyncManager(BaseManager):
  """
  Subclass of `BaseManager` which supports a number of shared object types.
  """

  def Barrier(self, parties: int, action: Callable[[], None] | None=None, timeout: float | None=None) -> threading.Barrier:
    """
    Create a shared `threading.Barrier` object and return a proxy for it.
    """
    ...

  def BoundedSemaphore(self, value: int=1) -> threading.BoundedSemaphore:
    """
    Create a shared `threading.BoundedSemaphore` object and return a proxy for it.
    """
    ...

  def Condition(self, lock: threading.Lock | threading._RLock | None=None) -> threading.Condition:
    """
    Create a shared `threading.Condition` object and return a proxy for it.
    """
    ...

  def Event(self) -> threading.Event:
    """
    Create a shared `threading.Event` object and return a proxy for it.
    """
    ...

  def Lock(self) -> threading.Lock:
    """
    Create a shared `threading.Lock` object and return a proxy for it.
    """
    ...

  def Namespace(self) -> _Namespace:
    """
    Create a shared `Namespace` object and return a proxy for it.
    """
    ...

  def Pool(self, processes: int | None=None, initializer: Callable[..., object] | None=None, initargs: Iterable[Any]=(), maxtasksperchild: int | None=None, context: Any | None=None) -> pool.Pool:
    """
    A process pool object which controls a pool of worker processes to which jobs can be submitted. It supports asynchronous results with timeouts and callbacks and has a parallel map implementation.
    """
    ...

  def Queue(self, maxsize: int=...) -> queue.Queue[Any]:
    """
    Create a shared `queue.Queue` object and return a proxy for it.
    """
    ...

  def JoinableQueue(self, maxsize: int=...) -> queue.Queue[Any]:
    """
    Instantiating this class may set the global start method. See `global-start-method` for more details.
    """
    ...

  def RLock(self) -> threading.RLock:
    """
    Create a shared `threading.RLock` object and return a proxy for it.
    """
    ...

  def Semaphore(self, value: int=1) -> threading.Semaphore:
    """
    Create a shared `threading.Semaphore` object and return a proxy for it.
    """
    ...

  def Array(self, typecode: Any, sequence: Sequence[_T]) -> Sequence[_T]:
    """
    Create an array and return a proxy for it.
    """
    ...

  def Value(self, typecode: Any, value: _T) -> ValueProxy[_T]:
    """
    Create an object with a writable `value` attribute and return a proxy for it.
    """
    ...

  def dict(self) -> DictProxy[Any, Any]:
    """
    Create a shared `dict` object and return a proxy for it.
    """
    ...

  def dict(self, **kwargs: _VT) -> DictProxy[str, _VT]:
    """
    Create a shared `dict` object and return a proxy for it.
    """
    ...

  def dict(self, map: SupportsKeysAndGetItem[_KT, _VT], /) -> DictProxy[_KT, _VT]:
    """
    Create a shared `dict` object and return a proxy for it.
    """
    ...

  def dict(self, map: SupportsKeysAndGetItem[str, _VT], /, **kwargs: _VT) -> DictProxy[str, _VT]:
    """
    Create a shared `dict` object and return a proxy for it.
    """
    ...

  def dict(self, iterable: Iterable[tuple[_KT, _VT]], /) -> DictProxy[_KT, _VT]:
    """
    Create a shared `dict` object and return a proxy for it.
    """
    ...

  def dict(self, iterable: Iterable[tuple[str, _VT]], /, **kwargs: _VT) -> DictProxy[str, _VT]:
    """
    Create a shared `dict` object and return a proxy for it.
    """
    ...

  def dict(self, iterable: Iterable[list[str]], /) -> DictProxy[str, str]:
    """
    Create a shared `dict` object and return a proxy for it.
    """
    ...

  def dict(self, iterable: Iterable[list[bytes]], /) -> DictProxy[bytes, bytes]:
    """
    Create a shared `dict` object and return a proxy for it.
    """
    ...

  def list(self, iterable: Iterable[_T], /) -> ListProxy[_T]:
    """
    Create a shared `list` object and return a proxy for it.
    """
    ...

  def list(self) -> ListProxy[Any]:
    """
    Create a shared `list` object and return a proxy for it.
    """
    ...

  def set(self, iterable: Iterable[_T], /) -> SetProxy[_T]:
    """
    Create a shared `set` object and return a proxy for it.
    """
    ...

  def set(self) -> SetProxy[Any]:
    """
    Create a shared `set` object and return a proxy for it.
    """
    ...

class RemoteError(Exception):
  """
  Reports remote error conditions in `multiprocessing.managers`. Catch it as `Exception` to handle related failures together.
  """

class SharedMemoryServer(Server):
  """
  Server class which runs in a process controlled by a manager object
  """

  def track_segment(self, c: _ServerConnection, segment_name: str) -> None:
    """
    Adds the supplied shared memory block name to Server's tracker.
    """
    ...

  def release_segment(self, c: _ServerConnection, segment_name: str) -> None:
    """
    Calls unlink() on the shared memory block with the supplied name and removes it from the tracker instance inside the Server.
    """
    ...

  def list_segments(self, c: _ServerConnection) -> list[str]:
    """
    Returns a list of names of shared memory blocks that the Server is currently tracking.
    """
    ...

class SharedMemoryManager(BaseManager):
  """
  Like SyncManager but uses SharedMemoryServer instead of Server.
  """

  def get_server(self) -> SharedMemoryServer:
    """
    Better than monkeypatching for now; merge into Server ultimately
    """
    ...

  def SharedMemory(self, size: int) -> _SharedMemory:
    """
    Returns a new SharedMemory instance with the specified size in bytes, to be tracked by the manager.
    """
    ...

  def ShareableList(self, sequence: Iterable[_SLT] | None) -> _ShareableList[_SLT]:
    """
    Returns a new ShareableList instance populated with the values from the input sequence, to be tracked by the manager.
    """
    ...
