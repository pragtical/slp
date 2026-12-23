"""
The typing module: Support for gradual typing as defined by PEP 484 and subsequent PEPs.
"""

class Any:
  """
  Special type indicating an unconstrained type.
  """

def final(f: _T) -> _T:
  """
  Decorator to indicate final methods and final classes.
  """
  ...

class TypeVar:
  """
  Type variable.
  """

  def has_default(self) -> bool:
    """
    Return whether or not the type variable has a default value. This is equivalent to checking whether `__default__` is not the `typing.NoDefault` singleton, except that it does not force evaluation of the
    """
    ...

  evaluate_bound: EvaluateFunc | None
  """
  An `evaluate function` corresponding to the `TypeVar.__bound__` attribute. When called directly, this method supports only the `annotationlib.Format.VALUE` format, which is equivalent to accessing the `TypeVar.__bound__` attribute directly, but the method object can be passed to `annotationlib.call_evaluate_function` to evaluate the value in a different format.
  """

  evaluate_constraints: EvaluateFunc | None
  """
  An `evaluate function` corresponding to the `TypeVar.__constraints__` attribute. When called directly, this method supports only the `annotationlib.Format.VALUE` format, which is equivalent to accessing the `TypeVar.__constraints__` attribute directly, but the method object can be passed to `annotationlib.call_evaluate_function` to evaluate the value in a different format.
  """

  evaluate_default: EvaluateFunc | None
  """
  An `evaluate function` corresponding to the `TypeVar.__default__` attribute. When called directly, this method supports only the `annotationlib.Format.VALUE` format, which is equivalent to accessing the `TypeVar.__default__` attribute directly, but the method object can be passed to `annotationlib.call_evaluate_function` to evaluate the value in a different format.
  """

Union: _SpecialForm
"""
Union type; `Union[X, Y]` is equivalent to `X | Y` and means either X or Y.
"""

Protocol: _SpecialForm
"""
Base class for protocol classes.
"""

Callable: _SpecialForm
"""
Deprecated alias to `collections.abc.Callable`.
"""

Type: _SpecialForm
"""
Deprecated alias to `type`.
"""

NoReturn: _SpecialForm
"""
Special type indicating functions that never return.
"""

ClassVar: _SpecialForm
"""
Special type construct to mark class variables.
"""

Optional: _SpecialForm
"""
`Optional[X]` is equivalent to `X | None` (or `Union[X, None]`).
"""

Tuple: _SpecialForm
"""
Deprecated alias for `tuple`.
"""

Final: _SpecialForm
"""
Special typing construct to indicate final names to type checkers.
"""

Literal: _SpecialForm
"""
Special typing form to define "literal types".
"""

TypedDict: _SpecialForm
"""
Special construct to add type hints to a dictionary. At runtime "!TypedDict` instances" are simply :class:`dicts.
"""

Self: _SpecialForm
"""
Special type to represent the current enclosed class.
"""

Never: _SpecialForm
"""
The bottom type, a type that has no members.
"""

Unpack: _SpecialForm
"""
Typing operator to conceptually mark an object as having been unpacked.
"""

Required: _SpecialForm
"""
Special typing construct to mark a `TypedDict` key as required.
"""

NotRequired: _SpecialForm
"""
Special typing construct to mark a `TypedDict` key as potentially missing.
"""

LiteralString: _SpecialForm
"""
Special type that includes only literal strings.
"""

class TypeVarTuple:
  """
  Type variable tuple. A specialized form of type variable that enables variadic generics.
  """

  def has_default(self) -> bool:
    """
    Return whether or not the type variable tuple has a default value. This is equivalent to checking whether `__default__` is not the `typing.NoDefault` singleton, except that it does not force evaluation of the
    """
    ...

  evaluate_default: EvaluateFunc | None
  """
  An `evaluate function` corresponding to the `TypeVarTuple.__default__` attribute. When called directly, this method supports only the `annotationlib.Format.VALUE` format, which is equivalent to accessing the `TypeVarTuple.__default__` attribute directly, but the method object can be passed to `annotationlib.call_evaluate_function` to evaluate the value in a different format.
  """

class ParamSpecArgs:
  """
  The args for a ParamSpec object.
  """

class ParamSpecKwargs:
  """
  The kwargs for a ParamSpec object.
  """

class ParamSpec:
  """
  Parameter specification variable.
  """

  args: ParamSpecArgs
  """
  Represents positional arguments.
  """

  kwargs: ParamSpecKwargs
  """
  Represents keyword arguments.
  """

  def has_default(self) -> bool:
    """
    Return whether or not the parameter specification has a default value. This is equivalent to checking whether `__default__` is not the `typing.NoDefault` singleton, except that it does not force evaluation of the
    """
    ...

  evaluate_default: EvaluateFunc | None
  """
  An `evaluate function` corresponding to the `ParamSpec.__default__` attribute. When called directly, this method supports only the `annotationlib.Format.VALUE` format, which is equivalent to accessing the `ParamSpec.__default__` attribute directly, but the method object can be passed to `annotationlib.call_evaluate_function` to evaluate the value in a different format.
  """

Concatenate: _SpecialForm
"""
Special form for annotating higher-order functions.
"""

TypeAlias: _SpecialForm
"""
Special annotation for explicitly declaring a type alias.
"""

TypeGuard: _SpecialForm
"""
Special typing construct for marking user-defined type predicate functions.
"""

class NewType:
  """
  NewType creates simple unique types with almost zero runtime overhead.
  """

def overload(func: _F) -> _F:
  """
  Decorator for overloaded functions/methods.
  """
  ...

def no_type_check(arg: _F) -> _F:
  """
  Decorator to indicate that annotations are not type hints.
  """
  ...

def no_type_check_decorator(decorator: Callable[_P, _T]) -> Callable[_P, _T]:
  """
  Decorator to give another decorator the @no_type_check effect.
  """
  ...

def disjoint_base(cls: _TC) -> _TC:
  """
  Disjoint base using `typing`. The result is returned as `_TC`.
  """
  ...

def type_check_only(func_or_cls: _FT) -> _FT:
  """
  Decorator to mark a class or function as unavailable at runtime.
  """
  ...

List: Any
"""
Declared as `List = _Alias()`.
"""

Dict: Any
"""
Declared as `Dict = _Alias()`.
"""

DefaultDict: Any
"""
Declared as `DefaultDict = _Alias()`.
"""

Set: Any
"""
Declared as `Set = _Alias()`.
"""

FrozenSet: Any
"""
Declared as `FrozenSet = _Alias()`.
"""

Counter: Any
"""
Declared as `Counter = _Alias()`.
"""

Deque: Any
"""
Declared as `Deque = _Alias()`.
"""

ChainMap: Any
"""
Declared as `ChainMap = _Alias()`.
"""

OrderedDict: Any
"""
Declared as `OrderedDict = _Alias()`.
"""

Annotated: _SpecialForm
"""
Special typing form to add context-specific metadata to an annotation.
"""

NoExtraItems: _NoExtraItemsType
"""
Access `typing.NoExtraItems` as a `_NoExtraItemsType` value after importing `typing`.
"""

TypeForm: _SpecialForm
"""
Access `typing.TypeForm` as a `_SpecialForm` value after importing `typing`.
"""

AnyStr: Any
"""
Declared as `AnyStr = TypeVar('AnyStr', str, bytes)`.
"""

Generic: type[_Generic]
"""
Abstract base class for generic types.
"""

def runtime_checkable(cls: _TC) -> _TC:
  """
  Mark a protocol class as a runtime protocol.
  """
  ...

class SupportsInt(Protocol):
  """
  A protocol with one abstract method __int__.
  """

class SupportsFloat(Protocol):
  """
  A protocol with one abstract method __float__.
  """

class SupportsComplex(Protocol):
  """
  A protocol with one abstract method __complex__.
  """

class SupportsBytes(Protocol):
  """
  A protocol with one abstract method __bytes__.
  """

class SupportsIndex(Protocol):
  """
  A protocol with one abstract method __index__.
  """

class SupportsAbs:
  """
  A protocol with one abstract method __abs__ that is covariant in its return type.
  """

class SupportsRound:
  """
  A protocol with one abstract method __round__ that is covariant in its return type.
  """

class Sized(Protocol):
  """
  Deprecated alias to collections.abc.Sized.
  """

class Hashable(Protocol):
  """
  Deprecated alias to collections.abc.Hashable.
  """

class Iterable:
  """
  Deprecated alias to collections.abc.Iterable.
  """

class Iterator:
  """
  Deprecated alias to collections.abc.Iterator.
  """

class Reversible:
  """
  Deprecated alias to collections.abc.Reversible.
  """

class Generator:
  """
  Deprecated alias to collections.abc.Generator.
  """

  def send(self, value: _SendT_contra, /) -> _YieldT_co:
    """
    Send a value into the generator. Return next yielded value or raise StopIteration.
    """
    ...

  def throw(self, typ: type[BaseException], val: BaseException | object=None, tb: TracebackType | None=None, /) -> _YieldT_co:
    """
    Raise an exception in the generator. Return next yielded value or raise StopIteration.
    """
    ...

  def throw(self, typ: BaseException, val: None=None, tb: TracebackType | None=None, /) -> _YieldT_co:
    """
    Raise an exception in the generator. Return next yielded value or raise StopIteration.
    """
    ...

  def close(self) -> _ReturnT_co | None:
    """
    Raise GeneratorExit inside generator.
    """
    ...

  def close(self) -> None:
    """
    Raise GeneratorExit inside generator.
    """
    ...

class ContextManager:
  """
  Deprecated alias to contextlib.AbstractContextManager.
  """

class AsyncContextManager:
  """
  Deprecated alias to contextlib.AbstractAsyncContextManager.
  """

class Awaitable:
  """
  Deprecated alias to collections.abc.Awaitable.
  """

class Coroutine:
  """
  Deprecated alias to collections.abc.Coroutine.
  """

  def send(self, value: _SendT_nd_contra, /) -> _YieldT_co:
    """
    Send a value into the coroutine. Return next yielded value or raise StopIteration.
    """
    ...

  def throw(self, typ: type[BaseException], val: BaseException | object=None, tb: TracebackType | None=None, /) -> _YieldT_co:
    """
    Raise an exception in the coroutine. Return next yielded value or raise StopIteration.
    """
    ...

  def throw(self, typ: BaseException, val: None=None, tb: TracebackType | None=None, /) -> _YieldT_co:
    """
    Raise an exception in the coroutine. Return next yielded value or raise StopIteration.
    """
    ...

  def close(self) -> None:
    """
    Raise GeneratorExit inside coroutine.
    """
    ...

class AwaitableGenerator:
  """
  Represents awaitable generator in `typing`. Refer to it as `typing.AwaitableGenerator` in annotations and type checks.
  """

class AsyncIterable:
  """
  Deprecated alias to collections.abc.AsyncIterable.
  """

class AsyncIterator:
  """
  Deprecated alias to collections.abc.AsyncIterator.
  """

class AsyncGenerator:
  """
  Deprecated alias to collections.abc.AsyncGenerator.
  """

  def asend(self, value: _SendT_contra, /) -> Coroutine[Any, Any, _YieldT_co]:
    """
    Send a value into the asynchronous generator. Return next yielded value or raise StopAsyncIteration.
    """
    ...

  def athrow(self, typ: type[BaseException], val: BaseException | object=None, tb: TracebackType | None=None, /) -> Coroutine[Any, Any, _YieldT_co]:
    """
    Raise an exception in the asynchronous generator. Return next yielded value or raise StopAsyncIteration.
    """
    ...

  def athrow(self, typ: BaseException, val: None=None, tb: TracebackType | None=None, /) -> Coroutine[Any, Any, _YieldT_co]:
    """
    Raise an exception in the asynchronous generator. Return next yielded value or raise StopAsyncIteration.
    """
    ...

  def aclose(self) -> Coroutine[Any, Any, None]:
    """
    Raise GeneratorExit inside coroutine.
    """
    ...

class Container:
  """
  Deprecated alias to collections.abc.Container.
  """

class Collection:
  """
  Deprecated alias to collections.abc.Collection.
  """

class Sequence:
  """
  Deprecated alias to collections.abc.Sequence.
  """

  def index(self, value: Any, start: int=0, stop: int=..., /) -> int:
    """
    S.index(value, [start, [stop]]) -> integer -- return first index of value. Raises ValueError if the value is not present.
    """
    ...

  def count(self, value: Any, /) -> int:
    """
    S.count(value) -> integer -- return number of occurrences of value
    """
    ...

class MutableSequence:
  """
  Deprecated alias to collections.abc.MutableSequence.
  """

  def insert(self, index: int, value: _T, /) -> None:
    """
    S.insert(index, value) -- insert value before index
    """
    ...

  def append(self, value: _T, /) -> None:
    """
    S.append(value) -- append value to the end of the sequence
    """
    ...

  def clear(self) -> None:
    """
    S.clear() -> None -- remove all items from S
    """
    ...

  def extend(self, values: Iterable[_T], /) -> None:
    """
    S.extend(iterable) -- extend sequence by appending elements from the iterable
    """
    ...

  def reverse(self) -> None:
    """
    S.reverse() -- reverse *IN PLACE*
    """
    ...

  def pop(self, index: int=-1, /) -> _T:
    """
    S.pop([index]) -> item -- remove and return item at index (default last). Raise IndexError if list is empty or index is out of range.
    """
    ...

  def remove(self, value: _T, /) -> None:
    """
    S.remove(value) -- remove first occurrence of value. Raise ValueError if the value is not present.
    """
    ...

class AbstractSet:
  """
  Deprecated alias to collections.abc.Set.
  """

  def isdisjoint(self, other: Iterable[Any], /) -> bool:
    """
    Return True if two sets have a null intersection.
    """
    ...

class MutableSet:
  """
  Deprecated alias to collections.abc.MutableSet.
  """

  def add(self, value: _T, /) -> None:
    """
    Add an element.
    """
    ...

  def discard(self, value: _T, /) -> None:
    """
    Remove an element. Do not raise an exception if absent.
    """
    ...

  def clear(self) -> None:
    """
    This is slow (creates N new iterators!) but effective.
    """
    ...

  def pop(self) -> _T:
    """
    Return the popped value. Raise KeyError if empty.
    """
    ...

  def remove(self, value: _T, /) -> None:
    """
    Remove an element. If not a member, raise a KeyError.
    """
    ...

class MappingView(Sized):
  """
  Deprecated alias to collections.abc.MappingView.
  """

class ItemsView(MappingView):
  """
  Deprecated alias to collections.abc.ItemsView.
  """

class KeysView(MappingView):
  """
  Deprecated alias to collections.abc.KeysView.
  """

class ValuesView(MappingView):
  """
  Deprecated alias to collections.abc.ValuesView.
  """

class Mapping:
  """
  Deprecated alias to collections.abc.Mapping.
  """

  def get(self, key: _KT, /) -> _VT_co | None:
    """
    D.get(k[,d]) -> D[k] if k in D, else d. d defaults to None.
    """
    ...

  def get(self, key: _KT, default: _VT_co, /) -> _VT_co:
    """
    D.get(k[,d]) -> D[k] if k in D, else d. d defaults to None.
    """
    ...

  def get(self, key: _KT, default: _T, /) -> _VT_co | _T:
    """
    D.get(k[,d]) -> D[k] if k in D, else d. d defaults to None.
    """
    ...

  def items(self) -> ItemsView[_KT, _VT_co]:
    """
    D.items() -> a set-like object providing a view on D's items
    """
    ...

  def keys(self) -> KeysView[_KT]:
    """
    D.keys() -> a set-like object providing a view on D's keys
    """
    ...

  def values(self) -> ValuesView[_VT_co]:
    """
    D.values() -> an object providing a view on D's values
    """
    ...

class MutableMapping:
  """
  Deprecated alias to collections.abc.MutableMapping.
  """

  def clear(self) -> None:
    """
    D.clear() -> None. Remove all items from D.
    """
    ...

  def pop(self, key: _KT, /) -> _VT:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value. If key is not found, d is returned if given, otherwise KeyError is raised.
    """
    ...

  def pop(self, key: _KT, default: _VT, /) -> _VT:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value. If key is not found, d is returned if given, otherwise KeyError is raised.
    """
    ...

  def pop(self, key: _KT, default: _T, /) -> _VT | _T:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value. If key is not found, d is returned if given, otherwise KeyError is raised.
    """
    ...

  def popitem(self) -> tuple[_KT, _VT]:
    """
    D.popitem() -> (k, v), remove and return some (key, value) pair as a 2-tuple; but raise KeyError if D is empty.
    """
    ...

  def setdefault(self, key: _KT, default: None=None, /) -> _T | None:
    """
    D.setdefault(k[,d]) -> D.get(k,d), also set D[k]=d if k not in D
    """
    ...

  def setdefault(self, key: _KT, default: _VT, /) -> _VT:
    """
    D.setdefault(k[,d]) -> D.get(k,d), also set D[k]=d if k not in D
    """
    ...

  def update(self, m: SupportsKeysAndGetItem[_KT, _VT], /) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

  def update(self, m: SupportsKeysAndGetItem[str, _VT], /, **kwargs: _VT) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

  def update(self, m: Iterable[tuple[_KT, _VT]], /) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

  def update(self, m: Iterable[tuple[str, _VT]], /, **kwargs: _VT) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

  def update(self, **kwargs: _VT) -> None:
    """
    D.update([E, ]**F) -> None. Update D from mapping/iterable E and F. If E present and has a .keys() method, does: for k in E.keys(): D[k] = E[k] If E present and lacks .keys() method, does: for (k, v) in E: D[k] = v In either case, this is followed by: for k, v in F.items(): D[k] = v
    """
    ...

Text: str
"""
Declared as `Text = str`.
"""

TYPE_CHECKING: bool
"""
A special constant that is assumed to be `True` by static type checkers. It's `False` at runtime.
"""

class IO:
  """
  Generic base class for TextIO and BinaryIO.
  """

  mode: str
  """
  The mode as given in the constructor.
  """

  name: str | Any
  """
  Name exposed by `IO`. Read it from the instance as `obj.name`.
  """

  def close(self) -> None:
    """
    Finish using `IO` and release the resources associated with this instance.
    """
    ...

  closed: bool
  """
  `True` if the stream is closed.
  """

  def fileno(self) -> int:
    """
    Return the underlying file descriptor (an integer) of the stream if it exists. An `OSError` is raised if the IO object does not use a file descriptor.
    """
    ...

  def flush(self) -> None:
    """
    Flush the write buffers of the stream if applicable. This does nothing for read-only and non-blocking streams.
    """
    ...

  def isatty(self) -> bool:
    """
    Return `True` if the stream is interactive (i.e., connected to a terminal/tty device).
    """
    ...

  def read(self, n: int=-1, /) -> AnyStr:
    """
    Read up to *size* bytes from the object and return them. As a convenience, if *size* is unspecified or -1, all bytes until EOF are returned.
    """
    ...

  def readable(self) -> bool:
    """
    Return `True` if the stream can be read from. If `False`, `!read` will raise `OSError`.
    """
    ...

  def readline(self, limit: int=-1, /) -> AnyStr:
    """
    Read and return one line from the stream. If *size* is specified, at most *size* bytes will be read.
    """
    ...

  def readlines(self, hint: int=-1, /) -> list[AnyStr]:
    """
    Read and return a list of lines from the stream. *hint* can be specified to control the number of lines read: no more lines will be read if the total size (in bytes/characters) of all lines so far exceeds *hint*.
    """
    ...

  def seek(self, offset: int, whence: int=0, /) -> int:
    """
    Change the stream position to the given *offset*. Behaviour depends on the *whence* parameter. The default value for *whence* is `!SEEK_SET`.
    """
    ...

  def seekable(self) -> bool:
    """
    Return `True` if the stream supports random access. If `False`, `seek`, `tell` and `truncate` will raise `OSError`.
    """
    ...

  def tell(self) -> int:
    """
    Return the current stream position.
    """
    ...

  def truncate(self, size: int | None=None, /) -> int:
    """
    Resize the stream to the given *size* in bytes (or the current position if *size* is not specified). The current stream position isn't changed. This resizing can extend or reduce the current file size. In case of extension, the contents of the new file area depend on the platform (on most systems, additional bytes are zero-filled). The new file size is returned.
    """
    ...

  def writable(self) -> bool:
    """
    Return `True` if the stream supports writing. If `False`, `!write` and `truncate` will raise `OSError`.
    """
    ...

  def write(self, s: ReadableBuffer, /) -> int:
    """
    Write the given `bytes-like object`, *b*, to the underlying raw stream, and return the number of bytes written. This can be less than the length of *b* in bytes, depending on specifics of the underlying raw stream, and especially if it is in non-blocking mode. `None` is returned if the raw stream is set not to block and no single byte could be readily written to it.
    """
    ...

  def write(self, s: AnyStr, /) -> int:
    """
    Write the given `bytes-like object`, *b*, to the underlying raw stream, and return the number of bytes written. This can be less than the length of *b* in bytes, depending on specifics of the underlying raw stream, and especially if it is in non-blocking mode. `None` is returned if the raw stream is set not to block and no single byte could be readily written to it.
    """
    ...

  def writelines(self, lines: Iterable[ReadableBuffer], /) -> None:
    """
    Write a list of lines to the stream. Line separators are not added, so it is usual for each of the lines provided to have a line separator at the end.
    """
    ...

  def writelines(self, lines: Iterable[AnyStr], /) -> None:
    """
    Write a list of lines to the stream. Line separators are not added, so it is usual for each of the lines provided to have a line separator at the end.
    """
    ...

class BinaryIO:
  """
  Typed approximation of the return of open() in binary mode.
  """

class TextIO:
  """
  Typed approximation of the return of open() in text mode.
  """

  buffer: BinaryIO
  """
  The underlying binary buffer (a `BufferedIOBase` or `RawIOBase` instance) that `TextIOBase` deals with. This is not part of the `TextIOBase` API and may not exist in some implementations.
  """

  encoding: str
  """
  The name of the encoding used to decode the stream's bytes into strings, and to encode strings into bytes.
  """

  errors: str | None
  """
  The error setting of the decoder or encoder.
  """

  line_buffering: int
  """
  Whether line buffering is enabled.
  """

  newlines: Any
  """
  A string, a tuple of strings, or `None`, indicating the newlines translated so far. Depending on the implementation and the initial constructor flags, this may not be available.
  """

ByteString: typing_extensions.TypeAlias
"""
Declared as `ByteString = bytes | bytearray | memoryview`.
"""

def get_type_hints(obj: _get_type_hints_obj_allowed_types, globalns: dict[str, Any] | None=None, localns: Mapping[str, Any] | None=None, include_extras: bool=False, *, format: Format | None=None) -> dict[str, Any]:
  """
  Return type hints for an object.
  """
  ...

def get_type_hints(obj: _get_type_hints_obj_allowed_types, globalns: dict[str, Any] | None=None, localns: Mapping[str, Any] | None=None, include_extras: bool=False) -> dict[str, Any]:
  """
  Return type hints for an object.
  """
  ...

def get_args(tp: Any) -> tuple[Any, ...]:
  """
  Get type arguments with all substitutions performed.
  """
  ...

def get_origin(tp: ParamSpecArgs | ParamSpecKwargs) -> ParamSpec:
  """
  Get the unsubscripted version of a type.
  """
  ...

def get_origin(tp: UnionType) -> type[UnionType]:
  """
  Get the unsubscripted version of a type.
  """
  ...

def get_origin(tp: GenericAlias) -> type:
  """
  Get the unsubscripted version of a type.
  """
  ...

def get_origin(tp: Any) -> Any | None:
  """
  Get the unsubscripted version of a type.
  """
  ...

def cast(typ: type[_T], val: Any) -> _T:
  """
  Cast a value to a type.
  """
  ...

def cast(typ: str, val: Any) -> Any:
  """
  Cast a value to a type.
  """
  ...

def cast(typ: object, val: Any) -> Any:
  """
  Cast a value to a type.
  """
  ...

def reveal_type(obj: _T, /) -> _T:
  """
  Ask a static type checker to reveal the inferred type of an expression.
  """
  ...

def assert_never(arg: Never, /) -> Never:
  """
  Statically assert that a line of code is unreachable.
  """
  ...

def assert_type(val: _T, typ: Any, /) -> _T:
  """
  Ask a static type checker to confirm that the value is of the given type.
  """
  ...

def clear_overloads() -> None:
  """
  Clear all overloads in the registry.
  """
  ...

def get_overloads(func: Callable[..., object]) -> Sequence[Callable[..., object]]:
  """
  Return all defined overloads for *func* as a sequence.
  """
  ...

def dataclass_transform(*, eq_default: bool=True, order_default: bool=False, kw_only_default: bool=False, frozen_default: bool=False, field_specifiers: tuple[type[Any] | Callable[..., Any], ...]=(), **kwargs: Any) -> IdentityFunction:
  """
  Decorator to mark an object as providing dataclass-like behavior.
  """
  ...

class NamedTuple:
  """
  Typed version of collections.namedtuple.
  """

def evaluate_forward_ref(forward_ref: ForwardRef, *, owner: object=None, globals: dict[str, Any] | None=None, locals: Mapping[str, Any] | None=None, type_params: tuple[TypeVar, ParamSpec, TypeVarTuple] | None=None, format: Format | None=None) -> Any:
  """
  Evaluate a forward reference as a type hint.
  """
  ...

class ForwardRef:
  """
  Class used for internal typing representation of string forward references.
  """

def is_typeddict(tp: object) -> bool:
  """
  Check if an object is a TypedDict class.
  """
  ...

def override(method: _F, /) -> _F:
  """
  Indicate that a method is intended to override a method in a base class.
  """
  ...

class TypeAliasType:
  """
  Type alias.
  """

  evaluate_value: EvaluateFunc
  """
  Evaluate value exposed by `TypeAliasType`. Read it from the instance as `obj.evaluate_value`.
  """

def is_protocol(tp: type, /) -> bool:
  """
  Return True if the given type is a Protocol.
  """
  ...

def get_protocol_members(tp: type, /) -> frozenset[str]:
  """
  Return the set of members defined in a Protocol.
  """
  ...

NoDefault: _NoDefaultType
"""
Access `typing.NoDefault` as a `_NoDefaultType` value after importing `typing`.
"""

TypeIs: _SpecialForm
"""
Special typing construct for marking user-defined type predicate functions.
"""

ReadOnly: _SpecialForm
"""
A special typing construct to mark an item of a `TypedDict` as read-only.
"""

class Match:
  """
  Use `typing.Match` in annotations or in `isinstance(value, typing.Match)` for runtime classes.
  """

  pos: int
  """
  Read `value.pos` on a `Match` instance. The annotated type is `int`.
  """

  endpos: int
  """
  Read `value.endpos` on a `Match` instance. The annotated type is `int`.
  """

  lastindex: int | None
  """
  Read `value.lastindex` on a `Match` instance. Handle `None` before using the value.
  """

  lastgroup: str | None
  """
  Read `value.lastgroup` on a `Match` instance. Handle `None` before using the value.
  """

  string: AnyStr
  """
  Read `value.string` on a `Match` instance. The annotated type is `AnyStr`.
  """

  re: Pattern[AnyStr]
  """
  Read `value.re` on a `Match` instance. The annotated type is `Pattern[AnyStr]`.
  """

  def expand(self, template: str) -> str:
    """
    Call `obj.expand(template)` on a `Match` instance. The annotated result is `str`.
    """
    ...

  def expand(self, template: ReadableBuffer) -> bytes:
    """
    Call `obj.expand(template)` on a `Match` instance. The annotated result is `bytes`.
    """
    ...

  def expand(self, template: AnyStr) -> AnyStr:
    """
    Call `obj.expand(template)` on a `Match` instance. The annotated result is `AnyStr`.
    """
    ...

  def group(self, group: Literal[0]=0, /) -> AnyStr:
    """
    Call `obj.group(group)` on a `Match` instance. The annotated result is `AnyStr`.
    """
    ...

  def group(self, group: str | int, /) -> AnyStr | MaybeNone:
    """
    Call `obj.group(group)` on a `Match` instance. Check for `None` before using the result.
    """
    ...

  def group(self, group1: str | int, group2: str | int, /, *groups: str | int) -> tuple[AnyStr | MaybeNone, ...]:
    """
    Call `obj.group(group1, group2)` on a `Match` instance. Check for `None` before using the result.
    """
    ...

  def groups(self) -> tuple[AnyStr | MaybeNone, ...]:
    """
    Call `obj.groups()` on a `Match` instance. Check for `None` before using the result.
    """
    ...

  def groups(self, default: _T) -> tuple[AnyStr | _T, ...]:
    """
    Call `obj.groups(default)` on a `Match` instance. The annotated result is `tuple[AnyStr | _T, ...]`.
    """
    ...

  def groupdict(self) -> dict[str, AnyStr | MaybeNone]:
    """
    Call `obj.groupdict()` on a `Match` instance. Check for `None` before using the result.
    """
    ...

  def groupdict(self, default: _T) -> dict[str, AnyStr | _T]:
    """
    Call `obj.groupdict(default)` on a `Match` instance. The annotated result is `dict[str, AnyStr | _T]`.
    """
    ...

  def start(self, group: int | str=0, /) -> int:
    """
    Call `obj.start(group)` on a `Match` instance. The annotated result is `int`.
    """
    ...

  def end(self, group: int | str=0, /) -> int:
    """
    Call `obj.end(group)` on a `Match` instance. The annotated result is `int`.
    """
    ...

  def span(self, group: int | str=0, /) -> tuple[int, int]:
    """
    Call `obj.span(group)` on a `Match` instance. The annotated result is `tuple[int, int]`.
    """
    ...

  regs: tuple[tuple[int, int], ...]
  """
  Read `value.regs` on a `Match` instance. The annotated type is `tuple[tuple[int, int], ...]`.
  """

class Pattern:
  """
  Deprecated aliases corresponding to the return types from
  """

  flags: int
  """
  Read `value.flags` on a `Pattern` instance. The annotated type is `int`.
  """

  groupindex: Mapping[str, int]
  """
  Read `value.groupindex` on a `Pattern` instance. The annotated type is `Mapping[str, int]`.
  """

  groups: int
  """
  Read `value.groups` on a `Pattern` instance. The annotated type is `int`.
  """

  pattern: AnyStr
  """
  Read `value.pattern` on a `Pattern` instance. The annotated type is `AnyStr`.
  """

  def search(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> Match[str] | None:
    """
    Call `obj.search(string, pos, endpos)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def search(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> Match[bytes] | None:
    """
    Call `obj.search(string, pos, endpos)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def search(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> Match[AnyStr] | None:
    """
    Call `obj.search(string, pos, endpos)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def match(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> Match[str] | None:
    """
    Call `obj.match(string, pos, endpos)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def match(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> Match[bytes] | None:
    """
    Call `obj.match(string, pos, endpos)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def match(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> Match[AnyStr] | None:
    """
    Call `obj.match(string, pos, endpos)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  prefixmatch: match
  """
  Declared as `prefixmatch = match`.
  """

  def fullmatch(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> Match[str] | None:
    """
    Call `obj.fullmatch(string, pos, endpos)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def fullmatch(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> Match[bytes] | None:
    """
    Call `obj.fullmatch(string, pos, endpos)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def fullmatch(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> Match[AnyStr] | None:
    """
    Call `obj.fullmatch(string, pos, endpos)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def split(self, string: str, maxsplit: int=0) -> list[str | MaybeNone]:
    """
    Call `obj.split(string, maxsplit)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def split(self, string: ReadableBuffer, maxsplit: int=0) -> list[bytes | MaybeNone]:
    """
    Call `obj.split(string, maxsplit)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def split(self, string: AnyStr, maxsplit: int=0) -> list[AnyStr | MaybeNone]:
    """
    Call `obj.split(string, maxsplit)` on a `Pattern` instance. Check for `None` before using the result.
    """
    ...

  def findall(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> list[Any]:
    """
    Call `obj.findall(string, pos, endpos)` on a `Pattern` instance. The annotated result is `list[Any]`.
    """
    ...

  def findall(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> list[Any]:
    """
    Call `obj.findall(string, pos, endpos)` on a `Pattern` instance. The annotated result is `list[Any]`.
    """
    ...

  def findall(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> list[AnyStr]:
    """
    Call `obj.findall(string, pos, endpos)` on a `Pattern` instance. The annotated result is `list[AnyStr]`.
    """
    ...

  def finditer(self, string: str, pos: int=0, endpos: int=sys.maxsize) -> Iterator[Match[str]]:
    """
    Call `obj.finditer(string, pos, endpos)` on a `Pattern` instance. The annotated result is `Iterator[Match[str]]`.
    """
    ...

  def finditer(self, string: ReadableBuffer, pos: int=0, endpos: int=sys.maxsize) -> Iterator[Match[bytes]]:
    """
    Call `obj.finditer(string, pos, endpos)` on a `Pattern` instance. The annotated result is `Iterator[Match[bytes]]`.
    """
    ...

  def finditer(self, string: AnyStr, pos: int=0, endpos: int=sys.maxsize) -> Iterator[Match[AnyStr]]:
    """
    Call `obj.finditer(string, pos, endpos)` on a `Pattern` instance. The annotated result is `Iterator[Match[AnyStr]]`.
    """
    ...

  def sub(self, repl: str | Callable[[Match[str]], str], string: str, count: int=0) -> str:
    """
    Call `obj.sub(repl, string, count)` on a `Pattern` instance. The annotated result is `str`.
    """
    ...

  def sub(self, repl: ReadableBuffer | Callable[[Match[bytes]], ReadableBuffer], string: ReadableBuffer, count: int=0) -> bytes:
    """
    Call `obj.sub(repl, string, count)` on a `Pattern` instance. The annotated result is `bytes`.
    """
    ...

  def sub(self, repl: AnyStr | Callable[[Match[AnyStr]], AnyStr], string: AnyStr, count: int=0) -> AnyStr:
    """
    Call `obj.sub(repl, string, count)` on a `Pattern` instance. The annotated result is `AnyStr`.
    """
    ...

  def subn(self, repl: str | Callable[[Match[str]], str], string: str, count: int=0) -> tuple[str, int]:
    """
    Call `obj.subn(repl, string, count)` on a `Pattern` instance. The annotated result is `tuple[str, int]`.
    """
    ...

  def subn(self, repl: ReadableBuffer | Callable[[Match[bytes]], ReadableBuffer], string: ReadableBuffer, count: int=0) -> tuple[bytes, int]:
    """
    Call `obj.subn(repl, string, count)` on a `Pattern` instance. The annotated result is `tuple[bytes, int]`.
    """
    ...

  def subn(self, repl: AnyStr | Callable[[Match[AnyStr]], AnyStr], string: AnyStr, count: int=0) -> tuple[AnyStr, int]:
    """
    Call `obj.subn(repl, string, count)` on a `Pattern` instance. The annotated result is `tuple[AnyStr, int]`.
    """
    ...
