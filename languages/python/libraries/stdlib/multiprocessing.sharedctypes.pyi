"""
Import `multiprocessing.sharedctypes` for sharedctypes support. Its public interface includes `RawValue`, `RawArray`, `Value` and `Array`.
"""

def RawValue(typecode_or_type: type[_CT], *args: Any) -> _CT:
  """
  Returns a ctypes object allocated from shared memory
  """
  ...

def RawValue(typecode_or_type: str, *args: Any) -> Any:
  """
  Returns a ctypes object allocated from shared memory
  """
  ...

def RawArray(typecode_or_type: type[_CT], size_or_initializer: int | Sequence[Any]) -> ctypes.Array[_CT]:
  """
  Returns a ctypes array allocated from shared memory
  """
  ...

def RawArray(typecode_or_type: str, size_or_initializer: int | Sequence[Any]) -> Any:
  """
  Returns a ctypes array allocated from shared memory
  """
  ...

def Value(typecode_or_type: type[_CT], *args: Any, lock: Literal[False], ctx: BaseContext | None=None) -> _CT:
  """
  Return a synchronization wrapper for a Value
  """
  ...

def Value(typecode_or_type: type[_CT], *args: Any, lock: Literal[True] | _LockLike=True, ctx: BaseContext | None=None) -> SynchronizedBase[_CT]:
  """
  Return a synchronization wrapper for a Value
  """
  ...

def Value(typecode_or_type: str, *args: Any, lock: Literal[True] | _LockLike=True, ctx: BaseContext | None=None) -> SynchronizedBase[Any]:
  """
  Return a synchronization wrapper for a Value
  """
  ...

def Value(typecode_or_type: str | type[_CData], *args: Any, lock: bool | _LockLike=True, ctx: BaseContext | None=None) -> Any:
  """
  Return a synchronization wrapper for a Value
  """
  ...

def Array(typecode_or_type: type[_CT], size_or_initializer: int | Sequence[Any], *, lock: Literal[False], ctx: BaseContext | None=None) -> _CT:
  """
  Return a synchronization wrapper for a RawArray
  """
  ...

def Array(typecode_or_type: type[c_char], size_or_initializer: int | Sequence[Any], *, lock: Literal[True] | _LockLike=True, ctx: BaseContext | None=None) -> SynchronizedString:
  """
  Return a synchronization wrapper for a RawArray
  """
  ...

def Array(typecode_or_type: type[_SimpleCData[_T]], size_or_initializer: int | Sequence[Any], *, lock: Literal[True] | _LockLike=True, ctx: BaseContext | None=None) -> SynchronizedArray[_T]:
  """
  Return a synchronization wrapper for a RawArray
  """
  ...

def Array(typecode_or_type: str, size_or_initializer: int | Sequence[Any], *, lock: Literal[True] | _LockLike=True, ctx: BaseContext | None=None) -> SynchronizedArray[Any]:
  """
  Return a synchronization wrapper for a RawArray
  """
  ...

def Array(typecode_or_type: str | type[_CData], size_or_initializer: int | Sequence[Any], *, lock: bool | _LockLike=True, ctx: BaseContext | None=None) -> Any:
  """
  Return a synchronization wrapper for a RawArray
  """
  ...

def copy(obj: _CT) -> _CT:
  """
  Return a ctypes object allocated from shared memory which is a copy of the ctypes object *obj*.
  """
  ...

def synchronized(obj: _SimpleCData[_T], lock: _LockLike | None=None, ctx: Any | None=None) -> Synchronized[_T]:
  """
  Return a process-safe wrapper object for a ctypes object which uses *lock* to synchronize access.  If *lock* is `None` (the default) then a
  """
  ...

def synchronized(obj: ctypes.Array[c_char], lock: _LockLike | None=None, ctx: Any | None=None) -> SynchronizedString:
  """
  Return a process-safe wrapper object for a ctypes object which uses *lock* to synchronize access.  If *lock* is `None` (the default) then a
  """
  ...

def synchronized(obj: ctypes.Array[_SimpleCData[_T]], lock: _LockLike | None=None, ctx: Any | None=None) -> SynchronizedArray[_T]:
  """
  Return a process-safe wrapper object for a ctypes object which uses *lock* to synchronize access.  If *lock* is `None` (the default) then a
  """
  ...

def synchronized(obj: _CT, lock: _LockLike | None=None, ctx: Any | None=None) -> SynchronizedBase[_CT]:
  """
  Return a process-safe wrapper object for a ctypes object which uses *lock* to synchronize access.  If *lock* is `None` (the default) then a
  """
  ...

class SynchronizedBase:
  """
  Represents synchronized base in `multiprocessing.sharedctypes`. Returned by `sharedctypes.Value()` and `sharedctypes.synchronized()`.
  """

  acquire: _AcquireFunc
  """
  Read `value.acquire` on a `SynchronizedBase` instance. The annotated type is `_AcquireFunc`.
  """

  release: Callable[[], None]
  """
  Read `value.release` on a `SynchronizedBase` instance. Handle `None` before using the value.
  """

  def get_obj(self) -> _CT:
    """
    Returns `self._obj`.
    """
    ...

  def get_lock(self) -> _LockLike:
    """
    Returns `self._lock`.
    """
    ...

class Synchronized:
  """
  Represents synchronized in `multiprocessing.sharedctypes`. Returned by `context.BaseContext.Value()` and `sharedctypes.synchronized()`.
  """

  value: _T
  """
  Read `value.value` on a `Synchronized` instance. The annotated type is `_T`.
  """

class SynchronizedArray:
  """
  Represents synchronized array in `multiprocessing.sharedctypes`. Returned by `context.BaseContext.Array()` and `sharedctypes.Array()`.
  """

class SynchronizedString:
  """
  Represents synchronized string in `multiprocessing.sharedctypes`. Returned by `context.BaseContext.Array()` and `sharedctypes.Array()`.
  """

  value: bytes
  """
  Read `value.value` on a `SynchronizedString` instance. The annotated type is `bytes`.
  """

  raw: bytes
  """
  Read `value.raw` on a `SynchronizedString` instance. The annotated type is `bytes`.
  """
