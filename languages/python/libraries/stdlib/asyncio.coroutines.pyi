"""
Import `asyncio.coroutines` for coroutines support. Its public interface includes `coroutine`, `iscoroutine` and `iscoroutinefunction`.
"""

def coroutine(func: _FunctionT) -> _FunctionT:
  """
  Coroutine for `coroutines`. For a `coroutines` instance, call `obj.coroutine(func)`.
  """
  ...

def iscoroutine(obj: object) -> TypeIs[Coroutine[Any, Any, Any]]:
  """
  Return True if obj is a coroutine object.
  """
  ...

def iscoroutinefunction(func: Callable[..., Coroutine[Any, Any, Any]]) -> bool:
  """
  Return True if func is a decorated coroutine function.
  """
  ...

def iscoroutinefunction(func: Callable[_P, Awaitable[_T]]) -> TypeGuard[Callable[_P, Coroutine[Any, Any, _T]]]:
  """
  Return True if func is a decorated coroutine function.
  """
  ...

def iscoroutinefunction(func: Callable[_P, object]) -> TypeGuard[Callable[_P, Coroutine[Any, Any, Any]]]:
  """
  Return True if func is a decorated coroutine function.
  """
  ...

def iscoroutinefunction(func: object) -> TypeGuard[Callable[..., Coroutine[Any, Any, Any]]]:
  """
  Return True if func is a decorated coroutine function.
  """
  ...

def iscoroutinefunction(func: Callable[..., Coroutine[Any, Any, Any]]) -> bool:
  """
  Return True if func is a decorated coroutine function.
  """
  ...

def iscoroutinefunction(func: Callable[_P, Awaitable[_T]]) -> TypeGuard[Callable[_P, Coroutine[Any, Any, _T]]]:
  """
  Return True if func is a decorated coroutine function.
  """
  ...

def iscoroutinefunction(func: Callable[_P, object]) -> TypeGuard[Callable[_P, Coroutine[Any, Any, Any]]]:
  """
  Return True if func is a decorated coroutine function.
  """
  ...

def iscoroutinefunction(func: object) -> TypeGuard[Callable[..., Coroutine[Any, Any, Any]]]:
  """
  Return True if func is a decorated coroutine function.
  """
  ...
