"""
functools.py - Tools for working with functions and callable objects
"""

def reduce(function: Callable[[_T, _S], _T], iterable: Iterable[_S], /, initial: _T) -> _T:
  """
  Apply a function of two arguments cumulatively to the items of an iterable, from left to right.
  """
  ...

def reduce(function: Callable[[_T, _S], _T], iterable: Iterable[_S], initial: _T, /) -> _T:
  """
  Apply a function of two arguments cumulatively to the items of an iterable, from left to right.
  """
  ...

def reduce(function: Callable[[_T, _T], _T], iterable: Iterable[_T], /) -> _T:
  """
  Apply a function of two arguments cumulatively to the items of an iterable, from left to right.
  """
  ...

def lru_cache(maxsize: int | None=128, typed: bool=False) -> Callable[[Callable[..., _T]], _lru_cache_wrapper[_T]]:
  """
  Least-recently-used cache decorator.
  """
  ...

def lru_cache(maxsize: Callable[..., _T], typed: bool=False) -> _lru_cache_wrapper[_T]:
  """
  Least-recently-used cache decorator.
  """
  ...

WRAPPER_ASSIGNMENTS: tuple[Literal['__module__'], Literal['__name__'], Literal['__qualname__'], Literal['__doc__'], Literal['__annotate__'], Literal['__type_params__']]
"""
Reference `functools.WRAPPER_ASSIGNMENTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(functools, 'WRAPPER_ASSIGNMENTS')` on other platforms.
"""

WRAPPER_ASSIGNMENTS: tuple[Literal['__module__'], Literal['__name__'], Literal['__qualname__'], Literal['__doc__'], Literal['__annotations__'], Literal['__type_params__']]
"""
Reference `functools.WRAPPER_ASSIGNMENTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(functools, 'WRAPPER_ASSIGNMENTS')` on other platforms.
"""

WRAPPER_ASSIGNMENTS: tuple[Literal['__module__'], Literal['__name__'], Literal['__qualname__'], Literal['__doc__'], Literal['__annotations__']]
"""
Reference `functools.WRAPPER_ASSIGNMENTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(functools, 'WRAPPER_ASSIGNMENTS')` on other platforms.
"""

WRAPPER_UPDATES: tuple[Literal['__dict__']]
"""
Reference `functools.WRAPPER_UPDATES` by name instead of assuming a particular numeric value. Check availability with `hasattr(functools, 'WRAPPER_UPDATES')` on other platforms.
"""

def update_wrapper(wrapper: Callable[_PWrapper, _RWrapper], wrapped: Callable[_PWrapped, _RWrapped], assigned: Iterable[str]=('__module__', '__name__', '__qualname__', '__doc__', '__annotate__', '__type_params__'), updated: Iterable[str]=('__dict__',)) -> _Wrapped[_PWrapped, _RWrapped, _PWrapper, _RWrapper]:
  """
  Update a wrapper function to look like the wrapped function
  """
  ...

def wraps(wrapped: Callable[_PWrapped, _RWrapped], assigned: Iterable[str]=('__module__', '__name__', '__qualname__', '__doc__', '__annotate__', '__type_params__'), updated: Iterable[str]=('__dict__',)) -> _Wrapper[_PWrapped, _RWrapped]:
  """
  Decorator factory to apply update_wrapper() to a wrapper function
  """
  ...

def update_wrapper(wrapper: Callable[_PWrapper, _RWrapper], wrapped: Callable[_PWrapped, _RWrapped], assigned: Iterable[str]=('__module__', '__name__', '__qualname__', '__doc__', '__annotations__', '__type_params__'), updated: Iterable[str]=('__dict__',)) -> _Wrapped[_PWrapped, _RWrapped, _PWrapper, _RWrapper]:
  """
  Update a wrapper function to look like the wrapped function
  """
  ...

def wraps(wrapped: Callable[_PWrapped, _RWrapped], assigned: Iterable[str]=('__module__', '__name__', '__qualname__', '__doc__', '__annotations__', '__type_params__'), updated: Iterable[str]=('__dict__',)) -> _Wrapper[_PWrapped, _RWrapped]:
  """
  Decorator factory to apply update_wrapper() to a wrapper function
  """
  ...

def update_wrapper(wrapper: Callable[_PWrapper, _RWrapper], wrapped: Callable[_PWrapped, _RWrapped], assigned: Iterable[str]=('__module__', '__name__', '__qualname__', '__doc__', '__annotations__'), updated: Iterable[str]=('__dict__',)) -> _Wrapped[_PWrapped, _RWrapped, _PWrapper, _RWrapper]:
  """
  Update a wrapper function to look like the wrapped function
  """
  ...

def wraps(wrapped: Callable[_PWrapped, _RWrapped], assigned: Iterable[str]=('__module__', '__name__', '__qualname__', '__doc__', '__annotations__'), updated: Iterable[str]=('__dict__',)) -> _Wrapper[_PWrapped, _RWrapped]:
  """
  Decorator factory to apply update_wrapper() to a wrapper function
  """
  ...

def total_ordering(cls: type[_T]) -> type[_T]:
  """
  Class decorator that fills in missing ordering methods
  """
  ...

def cmp_to_key(mycmp: Callable[[_T, _T], int]) -> Callable[[_T], SupportsAllComparisons]:
  """
  Convert a cmp= function into a key= function.
  """
  ...

class partial:
  """
  Create a new function with partial application of the given arguments and keywords.
  """

  func: Callable[..., _T]
  """
  function object to use in future partial calls
  """

  args: tuple[Any, ...]
  """
  tuple of arguments to future partial calls
  """

  keywords: dict[str, Any]
  """
  dictionary of keyword arguments to future partial calls
  """

class partialmethod:
  """
  Method descriptor with partial application of the given arguments and keywords.
  """

  func: Callable[..., _T] | _Descriptor
  """
  Read `value.func` on a `partialmethod` instance. The annotated type is `Callable[..., _T] | _Descriptor`.
  """

  args: tuple[Any, ...]
  """
  Read `value.args` on a `partialmethod` instance. The annotated type is `tuple[Any, ...]`.
  """

  keywords: dict[str, Any]
  """
  Read `value.keywords` on a `partialmethod` instance. The annotated type is `dict[str, Any]`.
  """

def singledispatch(func: Callable[..., _T]) -> _SingleDispatchCallable[_T]:
  """
  Single-dispatch generic function decorator.
  """
  ...

class singledispatchmethod:
  """
  Single-dispatch generic method descriptor.
  """

  dispatcher: _SingleDispatchCallable[_T]
  """
  Read `value.dispatcher` on a `singledispatchmethod` instance. The annotated type is `_SingleDispatchCallable[_T]`.
  """

  func: Callable[..., _T]
  """
  Read `value.func` on a `singledispatchmethod` instance. The annotated type is `Callable[..., _T]`.
  """

  def register(self, cls: _RegType, method: None=None) -> Callable[[Callable[..., _T]], Callable[..., _T]]:
    """
    Registers a new implementation for the given *cls* on a *generic_method*.
    """
    ...

  def register(self, cls: Callable[..., _T], method: None=None) -> Callable[..., _T]:
    """
    Registers a new implementation for the given *cls* on a *generic_method*.
    """
    ...

  def register(self, cls: _RegType, method: Callable[..., _T]) -> Callable[..., _T]:
    """
    Registers a new implementation for the given *cls* on a *generic_method*.
    """
    ...

class cached_property:
  """
  Transform a method of a class into a property whose value is computed once and then cached as a normal attribute for the life of the instance. Similar to `property`, with the addition of caching. Useful for expensive computed properties of instances that are otherwise effectively immutable.
  """

  func: Callable[[Any], _T_co]
  """
  Read `value.func` on a `cached_property` instance. The annotated type is `Callable[[Any], _T_co]`.
  """

  attrname: str | None
  """
  Read `value.attrname` on a `cached_property` instance. Handle `None` before using the value.
  """

def cache(user_function: Callable[..., _T], /) -> _lru_cache_wrapper[_T]:
  """
  Simple lightweight unbounded cache. Sometimes called "memoize".
  """
  ...

Placeholder: _PlaceholderType
"""
A singleton object used as a sentinel to reserve a place for positional arguments when calling `partial` and `partialmethod`.
"""
