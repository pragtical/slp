"""
Weak reference support for Python.
"""

ProxyTypes: tuple[type[Any], ...]
"""
Sequence containing all the type objects for proxies.  This can make it simpler to test if an object is a proxy without being dependent on naming both proxy types.
"""

class CallableProxyType:
  """
  The type object for proxies of callable objects.
  """

class ProxyType:
  """
  The type object for proxies of objects which are not callable.
  """

class ReferenceType:
  """
  The type object for weak references objects.
  """

ref: ReferenceType
"""
Declared as `ref = ReferenceType`.
"""

class WeakMethod:
  """
  A custom `weakref.ref` subclass which simulates a weak reference to a bound method, working around the lifetime problem of bound methods.
  """

class WeakValueDictionary:
  """
  Mapping class that references values weakly.
  """

  def copy(self) -> WeakValueDictionary[_KT, _VT]:
    """
    Return a shallow copy of the dict.
    """
    ...

  def get(self, key: _KT, default: None=None) -> _VT | None:
    """
    D.get(k[,d]) -> D[k] if k in D, else d. d defaults to None.
    """
    ...

  def get(self, key: _KT, default: _VT) -> _VT:
    """
    D.get(k[,d]) -> D[k] if k in D, else d. d defaults to None.
    """
    ...

  def get(self, key: _KT, default: _T) -> _VT | _T:
    """
    D.get(k[,d]) -> D[k] if k in D, else d. d defaults to None.
    """
    ...

  def keys(self) -> Iterator[_KT]:
    """
    D.keys() -> a set-like object providing a view on D's keys
    """
    ...

  def values(self) -> Iterator[_VT]:
    """
    D.values() -> an object providing a view on D's values
    """
    ...

  def items(self) -> Iterator[tuple[_KT, _VT]]:
    """
    D.items() -> a set-like object providing a view on D's items
    """
    ...

  def itervaluerefs(self) -> Iterator[KeyedRef[_KT, _VT]]:
    """
    Return an iterator that yields the weak references to the values.
    """
    ...

  def valuerefs(self) -> list[KeyedRef[_KT, _VT]]:
    """
    Return a list of weak references to the values.
    """
    ...

  def setdefault(self, key: _KT, default: _VT) -> _VT:
    """
    D.setdefault(k[,d]) -> D.get(k,d), also set D[k]=d if k not in D
    """
    ...

  def pop(self, key: _KT) -> _VT:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value. If key is not found, d is returned if given, otherwise KeyError is raised.
    """
    ...

  def pop(self, key: _KT, default: _VT) -> _VT:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value. If key is not found, d is returned if given, otherwise KeyError is raised.
    """
    ...

  def pop(self, key: _KT, default: _T) -> _VT | _T:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value. If key is not found, d is returned if given, otherwise KeyError is raised.
    """
    ...

  def update(self, other: SupportsKeysAndGetItem[_KT, _VT], /, **kwargs: _VT) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

  def update(self, other: Iterable[tuple[_KT, _VT]], /, **kwargs: _VT) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

  def update(self, other: None=None, /, **kwargs: _VT) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

class KeyedRef:
  """
  Specialized reference that includes a key corresponding to the value.
  """

  key: _KT
  """
  Read `value.key` on a `KeyedRef` instance. The annotated type is `_KT`.
  """

class WeakKeyDictionary:
  """
  Mapping class that references keys weakly.
  """

  def copy(self) -> WeakKeyDictionary[_KT, _VT]:
    """
    Return a shallow copy of the dict.
    """
    ...

  def get(self, key: _KT, default: None=None) -> _VT | None:
    """
    D.get(k[,d]) -> D[k] if k in D, else d. d defaults to None.
    """
    ...

  def get(self, key: _KT, default: _VT) -> _VT:
    """
    D.get(k[,d]) -> D[k] if k in D, else d. d defaults to None.
    """
    ...

  def get(self, key: _KT, default: _T) -> _VT | _T:
    """
    D.get(k[,d]) -> D[k] if k in D, else d. d defaults to None.
    """
    ...

  def keys(self) -> Iterator[_KT]:
    """
    D.keys() -> a set-like object providing a view on D's keys
    """
    ...

  def values(self) -> Iterator[_VT]:
    """
    D.values() -> an object providing a view on D's values
    """
    ...

  def items(self) -> Iterator[tuple[_KT, _VT]]:
    """
    D.items() -> a set-like object providing a view on D's items
    """
    ...

  def keyrefs(self) -> list[ref[_KT]]:
    """
    Return a list of weak references to the keys.
    """
    ...

  def setdefault(self, key: _KT, default: None=None) -> _VT:
    """
    D.setdefault(k[,d]) -> D.get(k,d), also set D[k]=d if k not in D
    """
    ...

  def setdefault(self, key: _KT, default: _VT) -> _VT:
    """
    D.setdefault(k[,d]) -> D.get(k,d), also set D[k]=d if k not in D
    """
    ...

  def pop(self, key: _KT) -> _VT:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value. If key is not found, d is returned if given, otherwise KeyError is raised.
    """
    ...

  def pop(self, key: _KT, default: _VT) -> _VT:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value. If key is not found, d is returned if given, otherwise KeyError is raised.
    """
    ...

  def pop(self, key: _KT, default: _T) -> _VT | _T:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value. If key is not found, d is returned if given, otherwise KeyError is raised.
    """
    ...

  def update(self, dict: SupportsKeysAndGetItem[_KT, _VT], /, **kwargs: _VT) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

  def update(self, dict: Iterable[tuple[_KT, _VT]], /, **kwargs: _VT) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

  def update(self, dict: None=None, /, **kwargs: _VT) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

class finalize:
  """
  Class for finalization of weakrefable objects
  """

  def detach(self) -> tuple[_T, Callable[_P, Any], tuple[Any, ...], dict[str, Any]] | None:
    """
    If alive then mark as dead and return (obj, func, args, kwargs); otherwise return None
    """
    ...

  def peek(self) -> tuple[_T, Callable[_P, Any], tuple[Any, ...], dict[str, Any]] | None:
    """
    If alive then return (obj, func, args, kwargs); otherwise return None
    """
    ...

  alive: bool
  """
  Property which is true if the finalizer is alive, false otherwise.
  """

  atexit: bool
  """
  A writable boolean property which by default is true.  At
  """

def getweakrefcount(object: Any, /) -> int:
  """
  Return the number of weak references and proxies which refer to *object*.
  """
  ...

def getweakrefs(object: Any, /) -> list[Any]:
  """
  Return a list of all weak reference and proxy objects which refer to *object*.
  """
  ...

def proxy(object: _C, callback: Callable[[_C], Any] | None=None, /) -> CallableProxyType[_C]:
  """
  Return a proxy to *object* which uses a weak reference.  This supports use of the proxy in most contexts instead of requiring the explicit dereferencing used with weak reference objects.  The returned object will have a type of either `ProxyType` or `CallableProxyType`, depending on whether *object* is callable.  Proxy objects are not `hashable` regardless of the referent; this avoids a number of problems related to their fundamentally mutable nature, and prevents their use as dictionary keys.
  """
  ...

def proxy(object: _T, callback: Callable[[_T], Any] | None=None, /) -> Any:
  """
  Return a proxy to *object* which uses a weak reference.  This supports use of the proxy in most contexts instead of requiring the explicit dereferencing used with weak reference objects.  The returned object will have a type of either `ProxyType` or `CallableProxyType`, depending on whether *object* is callable.  Proxy objects are not `hashable` regardless of the referent; this avoids a number of problems related to their fundamentally mutable nature, and prevents their use as dictionary keys.
  """
  ...

class WeakSet:
  """
  Set class that keeps weak references to its elements.  An element will be discarded when no strong reference to it exists any more.
  """

  def add(self, item: _T) -> None:
    """
    Call `obj.add(item)` on a `WeakSet` instance. The operation returns no value.
    """
    ...

  def discard(self, item: _T) -> None:
    """
    Call `obj.discard(item)` on a `WeakSet` instance. The operation returns no value.
    """
    ...

  def copy(self) -> WeakSet:
    """
    Call `obj.copy()` on a `WeakSet` instance. The annotated result is `WeakSet`.
    """
    ...

  def remove(self, item: _T) -> None:
    """
    Call `obj.remove(item)` on a `WeakSet` instance. The operation returns no value.
    """
    ...

  def update(self, other: Iterable[_T]) -> None:
    """
    Call `obj.update(other)` on a `WeakSet` instance. The operation returns no value.
    """
    ...

  def difference(self, other: Iterable[_T]) -> WeakSet:
    """
    Call `obj.difference(other)` on a `WeakSet` instance. The annotated result is `WeakSet`.
    """
    ...

  def difference_update(self, other: Iterable[Any]) -> None:
    """
    Call `obj.difference_update(other)` on a `WeakSet` instance. The operation returns no value.
    """
    ...

  def intersection(self, other: Iterable[_T]) -> WeakSet:
    """
    Call `obj.intersection(other)` on a `WeakSet` instance. The annotated result is `WeakSet`.
    """
    ...

  def intersection_update(self, other: Iterable[Any]) -> None:
    """
    Call `obj.intersection_update(other)` on a `WeakSet` instance. The operation returns no value.
    """
    ...

  def issubset(self, other: Iterable[_T]) -> bool:
    """
    Call `obj.issubset(other)` on a `WeakSet` instance. The annotated result is `bool`.
    """
    ...

  def issuperset(self, other: Iterable[_T]) -> bool:
    """
    Call `obj.issuperset(other)` on a `WeakSet` instance. The annotated result is `bool`.
    """
    ...

  def symmetric_difference(self, other: Iterable[_S]) -> WeakSet[_S | _T]:
    """
    Call `obj.symmetric_difference(other)` on a `WeakSet` instance. The annotated result is `WeakSet[_S | _T]`.
    """
    ...

  def symmetric_difference_update(self, other: Iterable[_T]) -> None:
    """
    Call `obj.symmetric_difference_update(other)` on a `WeakSet` instance. The operation returns no value.
    """
    ...

  def union(self, other: Iterable[_S]) -> WeakSet[_S | _T]:
    """
    Call `obj.union(other)` on a `WeakSet` instance. The annotated result is `WeakSet[_S | _T]`.
    """
    ...

  def isdisjoint(self, other: Iterable[_T]) -> bool:
    """
    Call `obj.isdisjoint(other)` on a `WeakSet` instance. The annotated result is `bool`.
    """
    ...
