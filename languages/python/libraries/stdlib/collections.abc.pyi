"""
Import `collections.abc` to access `dict_keys`, `dict_values`, `dict_items`, `Buffer`.
"""

class dict_keys:
  """
  Use `collections.abc.dict_keys` in annotations or in `isinstance(value, collections.abc.dict_keys)` for runtime classes.
  """

  def isdisjoint(self, other: Iterable[_KT_co], /) -> bool:
    """
    Call `obj.isdisjoint(other)` on a `dict_keys` instance. The annotated result is `bool`.
    """
    ...

  mapping: MappingProxyType[_KT_co, _VT_co]
  """
  Read `value.mapping` on a `dict_keys` instance. The annotated type is `MappingProxyType[_KT_co, _VT_co]`.
  """

class dict_values:
  """
  Use `collections.abc.dict_values` in annotations or in `isinstance(value, collections.abc.dict_values)` for runtime classes.
  """

  mapping: MappingProxyType[_KT_co, _VT_co]
  """
  Read `value.mapping` on a `dict_values` instance. The annotated type is `MappingProxyType[_KT_co, _VT_co]`.
  """

class dict_items:
  """
  Use `collections.abc.dict_items` in annotations or in `isinstance(value, collections.abc.dict_items)` for runtime classes.
  """

  def isdisjoint(self, other: Iterable[tuple[_KT_co, _VT_co]], /) -> bool:
    """
    Call `obj.isdisjoint(other)` on a `dict_items` instance. The annotated result is `bool`.
    """
    ...

  mapping: MappingProxyType[_KT_co, _VT_co]
  """
  Read `value.mapping` on a `dict_items` instance. The annotated type is `MappingProxyType[_KT_co, _VT_co]`.
  """

class Buffer(Protocol):
  """
  ABC for classes that provide the ~object.__buffer__` method, implementing the `buffer protocol. See :pep:`688`.
  """

class AsyncGenerator:
  """
  ABC for `asynchronous generator` classes that implement the protocol defined in `525` and `492`.
  """

  def asend(self, value: _SendT_contra, /) -> Coroutine[Any, Any, _YieldT_co]:
    """
    Call `obj.asend(value)` on a `AsyncGenerator` instance. The annotated result is `Coroutine[Any, Any, _YieldT_co]`.
    """
    ...

  def athrow(self, typ: type[BaseException], val: BaseException | object=None, tb: TracebackType | None=None, /) -> Coroutine[Any, Any, _YieldT_co]:
    """
    Call `obj.athrow(typ, val, tb)` on a `AsyncGenerator` instance. The annotated result is `Coroutine[Any, Any, _YieldT_co]`.
    """
    ...

  def athrow(self, typ: BaseException, val: None=None, tb: TracebackType | None=None, /) -> Coroutine[Any, Any, _YieldT_co]:
    """
    Call `obj.athrow(typ, val, tb)` on a `AsyncGenerator` instance. The annotated result is `Coroutine[Any, Any, _YieldT_co]`.
    """
    ...

  def aclose(self) -> Coroutine[Any, Any, None]:
    """
    Call `obj.aclose()` on a `AsyncGenerator` instance. Check for `None` before using the result.
    """
    ...

class AsyncIterable:
  """
  ABC for classes that provide an `__aiter__` method.  See also the definition of `asynchronous iterable`.
  """

class AsyncIterator:
  """
  ABC for classes that provide `__aiter__` and `__anext__` methods.  See also the definition of `asynchronous iterator`.
  """

class Awaitable:
  """
  ABC for `awaitable` objects, which can be used in `await` expressions.  Custom implementations must provide the
  """

ByteString: typing_extensions.TypeAlias
"""
Declared as `ByteString = bytes | bytearray | memoryview`.
"""

Callable: _SpecialForm
"""
ABC for classes that provide the `object.__call__` method.
"""

class Collection:
  """
  ABC for sized iterable container classes.
  """

class Container:
  """
  ABC for classes that provide the `object.__contains__` method.
  """

class Coroutine:
  """
  Use `collections.abc.Coroutine` in annotations or in `isinstance(value, collections.abc.Coroutine)` for runtime classes.
  """

  def send(self, value: _SendT_nd_contra, /) -> _YieldT_co:
    """
    Call `obj.send(value)` on a `Coroutine` instance. The annotated result is `_YieldT_co`.
    """
    ...

  def throw(self, typ: type[BaseException], val: BaseException | object=None, tb: TracebackType | None=None, /) -> _YieldT_co:
    """
    Call `obj.throw(typ, val, tb)` on a `Coroutine` instance. The annotated result is `_YieldT_co`.
    """
    ...

  def throw(self, typ: BaseException, val: None=None, tb: TracebackType | None=None, /) -> _YieldT_co:
    """
    Call `obj.throw(typ, val, tb)` on a `Coroutine` instance. The annotated result is `_YieldT_co`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `Coroutine` instance. The operation returns no value.
    """
    ...

class Generator:
  """
  ABC for `generator` classes that implement the protocol defined in
  """

  def send(self, value: _SendT_contra, /) -> _YieldT_co:
    """
    Call `obj.send(value)` on a `Generator` instance. The annotated result is `_YieldT_co`.
    """
    ...

  def throw(self, typ: type[BaseException], val: BaseException | object=None, tb: TracebackType | None=None, /) -> _YieldT_co:
    """
    Call `obj.throw(typ, val, tb)` on a `Generator` instance. The annotated result is `_YieldT_co`.
    """
    ...

  def throw(self, typ: BaseException, val: None=None, tb: TracebackType | None=None, /) -> _YieldT_co:
    """
    Call `obj.throw(typ, val, tb)` on a `Generator` instance. The annotated result is `_YieldT_co`.
    """
    ...

  def close(self) -> _ReturnT_co | None:
    """
    Call `obj.close()` on a `Generator` instance. Check for `None` before using the result.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `Generator` instance. The operation returns no value.
    """
    ...

class Hashable(Protocol):
  """
  ABC for classes that provide the `object.__hash__` method.
  """

class ItemsView(MappingView):
  """
  Use `collections.abc.ItemsView` in annotations or in `isinstance(value, collections.abc.ItemsView)` for runtime classes. Base types: `MappingView`.
  """

class Iterable:
  """
  ABC for classes that provide the `container.__iter__` method.
  """

class Iterator:
  """
  ABC for classes that provide the `iterator.__iter__` and
  """

class KeysView(MappingView):
  """
  Use `collections.abc.KeysView` in annotations or in `isinstance(value, collections.abc.KeysView)` for runtime classes. Base types: `MappingView`.
  """

class Mapping:
  """
  ABCs for read-only and mutable mappings.
  """

  def get(self, key: _KT, /) -> _VT_co | None:
    """
    Call `obj.get(key)` on a `Mapping` instance. Check for `None` before using the result.
    """
    ...

  def get(self, key: _KT, default: _VT_co, /) -> _VT_co:
    """
    Call `obj.get(key, default)` on a `Mapping` instance. The annotated result is `_VT_co`.
    """
    ...

  def get(self, key: _KT, default: _T, /) -> _VT_co | _T:
    """
    Call `obj.get(key, default)` on a `Mapping` instance. The annotated result is `_VT_co | _T`.
    """
    ...

  def items(self) -> ItemsView[_KT, _VT_co]:
    """
    Call `obj.items()` on a `Mapping` instance. The annotated result is `ItemsView[_KT, _VT_co]`.
    """
    ...

  def keys(self) -> KeysView[_KT]:
    """
    Call `obj.keys()` on a `Mapping` instance. The annotated result is `KeysView[_KT]`.
    """
    ...

  def values(self) -> ValuesView[_VT_co]:
    """
    Call `obj.values()` on a `Mapping` instance. The annotated result is `ValuesView[_VT_co]`.
    """
    ...

class MappingView(Sized):
  """
  ABCs for mapping, items, keys, and values views.
  """

class MutableMapping:
  """
  Use `collections.abc.MutableMapping` in annotations or in `isinstance(value, collections.abc.MutableMapping)` for runtime classes.
  """

  def clear(self) -> None:
    """
    Call `obj.clear()` on a `MutableMapping` instance. The operation returns no value.
    """
    ...

  def pop(self, key: _KT, /) -> _VT:
    """
    Call `obj.pop(key)` on a `MutableMapping` instance. The annotated result is `_VT`.
    """
    ...

  def pop(self, key: _KT, default: _VT, /) -> _VT:
    """
    Call `obj.pop(key, default)` on a `MutableMapping` instance. The annotated result is `_VT`.
    """
    ...

  def pop(self, key: _KT, default: _T, /) -> _VT | _T:
    """
    Call `obj.pop(key, default)` on a `MutableMapping` instance. The annotated result is `_VT | _T`.
    """
    ...

  def popitem(self) -> tuple[_KT, _VT]:
    """
    Call `obj.popitem()` on a `MutableMapping` instance. The annotated result is `tuple[_KT, _VT]`.
    """
    ...

  def setdefault(self, key: _KT, default: None=None, /) -> _T | None:
    """
    Call `obj.setdefault(key, default)` on a `MutableMapping` instance. Check for `None` before using the result.
    """
    ...

  def setdefault(self, key: _KT, default: _VT, /) -> _VT:
    """
    Call `obj.setdefault(key, default)` on a `MutableMapping` instance. The annotated result is `_VT`.
    """
    ...

  def update(self, m: SupportsKeysAndGetItem[_KT, _VT], /) -> None:
    """
    Call `obj.update(m)` on a `MutableMapping` instance. The operation returns no value.
    """
    ...

  def update(self, m: SupportsKeysAndGetItem[str, _VT], /, **kwargs: _VT) -> None:
    """
    Call `obj.update(m)` on a `MutableMapping` instance. The operation returns no value.
    """
    ...

  def update(self, m: Iterable[tuple[_KT, _VT]], /) -> None:
    """
    Call `obj.update(m)` on a `MutableMapping` instance. The operation returns no value.
    """
    ...

  def update(self, m: Iterable[tuple[str, _VT]], /, **kwargs: _VT) -> None:
    """
    Call `obj.update(m)` on a `MutableMapping` instance. The operation returns no value.
    """
    ...

  def update(self, **kwargs: _VT) -> None:
    """
    Call `obj.update()` on a `MutableMapping` instance. The operation returns no value.
    """
    ...

class MutableSequence:
  """
  Use `collections.abc.MutableSequence` in annotations or in `isinstance(value, collections.abc.MutableSequence)` for runtime classes.
  """

  def insert(self, index: int, value: _T, /) -> None:
    """
    Call `obj.insert(index, value)` on a `MutableSequence` instance. The operation returns no value.
    """
    ...

  def append(self, value: _T, /) -> None:
    """
    Call `obj.append(value)` on a `MutableSequence` instance. The operation returns no value.
    """
    ...

  def clear(self) -> None:
    """
    Call `obj.clear()` on a `MutableSequence` instance. The operation returns no value.
    """
    ...

  def extend(self, values: Iterable[_T], /) -> None:
    """
    Call `obj.extend(values)` on a `MutableSequence` instance. The operation returns no value.
    """
    ...

  def reverse(self) -> None:
    """
    Call `obj.reverse()` on a `MutableSequence` instance. The operation returns no value.
    """
    ...

  def pop(self, index: int=-1, /) -> _T:
    """
    Call `obj.pop(index)` on a `MutableSequence` instance. The annotated result is `_T`.
    """
    ...

  def remove(self, value: _T, /) -> None:
    """
    Call `obj.remove(value)` on a `MutableSequence` instance. The operation returns no value.
    """
    ...

class MutableSet:
  """
  Use `collections.abc.MutableSet` in annotations or in `isinstance(value, collections.abc.MutableSet)` for runtime classes.
  """

  def add(self, value: _T, /) -> None:
    """
    Call `obj.add(value)` on a `MutableSet` instance. The operation returns no value.
    """
    ...

  def discard(self, value: _T, /) -> None:
    """
    Call `obj.discard(value)` on a `MutableSet` instance. The operation returns no value.
    """
    ...

  def clear(self) -> None:
    """
    Call `obj.clear()` on a `MutableSet` instance. The operation returns no value.
    """
    ...

  def pop(self) -> _T:
    """
    Call `obj.pop()` on a `MutableSet` instance. The annotated result is `_T`.
    """
    ...

  def remove(self, value: _T, /) -> None:
    """
    Call `obj.remove(value)` on a `MutableSet` instance. The operation returns no value.
    """
    ...

class Reversible:
  """
  ABC for iterable classes that also provide the `object.__reversed__` method.
  """

class Sequence:
  """
  ABCs for read-only and mutable sequences.
  """

  def index(self, value: Any, start: int=0, stop: int=..., /) -> int:
    """
    Return first index of *value*.
    """
    ...

  def count(self, value: Any, /) -> int:
    """
    Call `obj.count(value)` on a `Sequence` instance. The annotated result is `int`.
    """
    ...

class Sized(Protocol):
  """
  ABC for classes that provide the `object.__len__` method.
  """

class ValuesView(MappingView):
  """
  Use `collections.abc.ValuesView` in annotations or in `isinstance(value, collections.abc.ValuesView)` for runtime classes. Base types: `MappingView`.
  """
