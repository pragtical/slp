"""
Define names for built-in types that aren't directly accessible as a builtin.
"""

class FunctionType:
  """
  Create a function object.
  """

LambdaType: FunctionType
"""
Declared as `LambdaType = FunctionType`.
"""

class CodeType:
  """
  Create a code object. Not for the faint of heart.
  """

  co_argcount: int
  """
  Total positional parameters, including positional-only parameters and those with defaults.
  """

  co_posonlyargcount: int
  """
  Number of positional-only parameters before `/` in the signature.
  """

  co_kwonlyargcount: int
  """
  Number of parameters that can only be passed by keyword.
  """

  co_nlocals: int
  """
  Number of local slots used by the function, including its arguments.
  """

  co_stacksize: int
  """
  Maximum operand stack depth required to execute the bytecode.
  """

  co_flags: int
  """
  Bit field describing execution and argument conventions. Test flags such as `inspect.CO_GENERATOR` with bitwise AND.
  """

  co_code: bytes
  """
  Compiled bytecode as bytes. Use `dis.get_instructions()` to decode the instructions for this Python version.
  """

  co_consts: tuple[Any, ...]
  """
  Tuple of constants referenced by the bytecode, including nested code objects.
  """

  co_names: tuple[str, ...]
  """
  Names referenced by the bytecode, in the order used by name indices.
  """

  co_varnames: tuple[str, ...]
  """
  Local variable names in slot order, starting with the argument names.
  """

  co_filename: str
  """
  Source filename recorded when the code was compiled.
  """

  co_name: str
  """
  Name used to identify this block of code in tracebacks.
  """

  co_firstlineno: int
  """
  First source line of the code object. Line numbers start at one.
  """

  co_lnotab: bytes
  """
  Legacy mapping of bytecode offsets to line numbers. Prefer `co_lines()` in new code.
  """

  co_freevars: tuple[str, ...]
  """
  Names captured by the closure. Entries correspond to the function’s `__closure__` cells.
  """

  co_cellvars: tuple[str, ...]
  """
  Local names captured by nested functions and stored in cells.
  """

  co_linetable: bytes
  """
  Compressed source locations. Use `co_lines()` to iterate over decoded bytecode ranges.
  """

  def co_lines(self) -> Iterator[tuple[int, int, int | None]]:
    """
    Iterate over `(start, end, line)` triples. The end bytecode offset is exclusive and the source line may be `None`.
    """
    ...

  co_exceptiontable: bytes
  """
  Encoded bytecode exception-handler ranges. Use the `dis` module to inspect a compiled function.
  """

  co_qualname: str
  """
  Qualified name, including enclosing classes and functions.
  """

  def co_positions(self) -> Iterable[tuple[int | None, int | None, int | None, int | None]]:
    """
    Yield the starting and ending lines and byte offsets for each code unit. Missing locations are represented by `None`.
    """
    ...

  def co_branches(self) -> Iterator[tuple[int, int, int]]:
    """
    Co branches using `CodeType`. The result is returned as `Iterator[tuple[int, int, int]]`.
    """
    ...

  def replace(self, *, co_argcount: int=-1, co_posonlyargcount: int=-1, co_kwonlyargcount: int=-1, co_nlocals: int=-1, co_stacksize: int=-1, co_flags: int=-1, co_firstlineno: int=-1, co_code: bytes=..., co_consts: tuple[object, ...]=..., co_names: tuple[str, ...]=..., co_varnames: tuple[str, ...]=..., co_freevars: tuple[str, ...]=..., co_cellvars: tuple[str, ...]=..., co_filename: str=..., co_name: str=..., co_qualname: str=..., co_linetable: bytes=..., co_exceptiontable: bytes=...) -> CodeType:
    """
    Return a copy of the code object with new values for the specified fields.
    """
    ...

  def replace(self, *, co_argcount: int=-1, co_posonlyargcount: int=-1, co_kwonlyargcount: int=-1, co_nlocals: int=-1, co_stacksize: int=-1, co_flags: int=-1, co_firstlineno: int=-1, co_code: bytes=..., co_consts: tuple[object, ...]=..., co_names: tuple[str, ...]=..., co_varnames: tuple[str, ...]=..., co_freevars: tuple[str, ...]=..., co_cellvars: tuple[str, ...]=..., co_filename: str=..., co_name: str=..., co_linetable: bytes=...) -> CodeType:
    """
    Return a copy of the code object with new values for the specified fields.
    """
    ...

class MappingProxyType:
  """
  Read-only proxy of a mapping.
  """

  def copy(self) -> dict[_KT_co, _VT_co]:
    """
    Return a shallow copy of the underlying mapping.
    """
    ...

  def keys(self) -> KeysView[_KT_co]:
    """
    Return a new view of the underlying mapping's keys.
    """
    ...

  def values(self) -> ValuesView[_VT_co]:
    """
    Return a new view of the underlying mapping's values.
    """
    ...

  def items(self) -> ItemsView[_KT_co, _VT_co]:
    """
    Return a new view of the underlying mapping's items (`(key, value)` pairs).
    """
    ...

  def get(self, key: _KT_co, /) -> _VT_co | None:
    """
    Return the value for key if key is in the mapping, else default.
    """
    ...

  def get(self, key: _KT_co, default: _VT_co, /) -> _VT_co:
    """
    Return the value for key if key is in the mapping, else default.
    """
    ...

  def get(self, key: _KT_co, default: _T2, /) -> _VT_co | _T2:
    """
    Return the value for key if key is in the mapping, else default.
    """
    ...

class SimpleNamespace:
  """
  A simple attribute-based namespace.
  """

class SimpleNamespace:
  """
  A simple attribute-based namespace.
  """

class ModuleType:
  """
  Create a module object.
  """

class CellType:
  """
  Create a new cell object.
  """

  cell_contents: Any
  """
  Read `value.cell_contents` on a `CellType` instance. The annotated type is `Any`.
  """

class GeneratorType:
  """
  The type of `generator`-iterator objects, created by generator functions.
  """

  gi_code: CodeType
  """
  Code associated with this `GeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  gi_frame: FrameType | None
  """
  Frame associated with this `GeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  gi_running: bool
  """
  Running associated with this `GeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  gi_yieldfrom: Iterator[_YieldT_co] | None
  """
  object being iterated by yield from, or None
  """

  gi_suspended: bool
  """
  Suspended associated with this `GeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  gi_state: Literal['GEN_CREATED', 'GEN_SUSPENDED', 'GEN_RUNNING', 'GEN_CLOSED']
  """
  State associated with this `GeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  def send(self, arg: _SendT_contra, /) -> _YieldT_co:
    """
    send(value) -> send 'value' into generator, return next yielded value or raise StopIteration.
    """
    ...

  def throw(self, typ: type[BaseException], val: BaseException | object=..., tb: TracebackType | None=..., /) -> _YieldT_co:
    """
    Raise exception in generator, return next yielded value or raise StopIteration. the (type, val, tb) signature is deprecated, and may be removed in a future version of Python.
    """
    ...

  def throw(self, typ: BaseException, val: None=None, tb: TracebackType | None=..., /) -> _YieldT_co:
    """
    Raise exception in generator, return next yielded value or raise StopIteration. the (type, val, tb) signature is deprecated, and may be removed in a future version of Python.
    """
    ...

class AsyncGeneratorType:
  """
  The type of `asynchronous generator`-iterator objects, created by asynchronous generator functions.
  """

  ag_await: Awaitable[Any] | None
  """
  object being awaited on, or None
  """

  ag_code: CodeType
  """
  Code associated with this `AsyncGeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  ag_frame: FrameType | None
  """
  Frame associated with this `AsyncGeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  ag_running: bool
  """
  Running associated with this `AsyncGeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  ag_suspended: bool
  """
  Suspended associated with this `AsyncGeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  ag_state: Literal['AGEN_CREATED', 'AGEN_SUSPENDED', 'AGEN_RUNNING', 'AGEN_CLOSED']
  """
  State associated with this `AsyncGeneratorType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  def asend(self, val: _SendT_contra, /) -> Coroutine[Any, Any, _YieldT_co]:
    """
    asend(v) -> send 'v' in generator.
    """
    ...

  async def athrow(self, typ: type[BaseException], val: BaseException | object=..., tb: TracebackType | None=..., /) -> _YieldT_co:
    """Call `await obj.athrow(typ, val, tb)` on a `AsyncGeneratorType` instance. The annotated result is `_YieldT_co`."""
    ...

  async def athrow(self, typ: BaseException, val: None=None, tb: TracebackType | None=..., /) -> _YieldT_co:
    """Call `await obj.athrow(typ, val, tb)` on a `AsyncGeneratorType` instance. The annotated result is `_YieldT_co`."""
    ...

  def aclose(self) -> Coroutine[Any, Any, None]:
    """
    aclose() -> raise GeneratorExit inside generator.
    """
    ...

class CoroutineType:
  """
  The type of `coroutine` objects, created by
  """

  cr_await: Any | None
  """
  object being awaited on, or None
  """

  cr_code: CodeType
  """
  Code associated with this `CoroutineType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  cr_frame: FrameType | None
  """
  Frame associated with this `CoroutineType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  cr_running: bool
  """
  Running associated with this `CoroutineType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  cr_origin: tuple[tuple[str, int, str], ...] | None
  """
  Origin associated with this `CoroutineType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  cr_suspended: bool
  """
  Suspended associated with this `CoroutineType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  cr_state: Literal['CORO_CREATED', 'CORO_SUSPENDED', 'CORO_RUNNING', 'CORO_CLOSED']
  """
  State associated with this `CoroutineType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  def close(self) -> None:
    """
    close() -> raise GeneratorExit inside coroutine.
    """
    ...

  def send(self, arg: _SendT_nd_contra, /) -> _YieldT_co:
    """
    send(arg) -> send 'arg' into coroutine, return next iterated value or raise StopIteration.
    """
    ...

  def throw(self, typ: type[BaseException], val: BaseException | object=..., tb: TracebackType | None=..., /) -> _YieldT_co:
    """
    Raise exception in coroutine, return next iterated value or raise StopIteration. the (type, val, tb) signature is deprecated, and may be removed in a future version of Python.
    """
    ...

  def throw(self, typ: BaseException, val: None=None, tb: TracebackType | None=..., /) -> _YieldT_co:
    """
    Raise exception in coroutine, return next iterated value or raise StopIteration. the (type, val, tb) signature is deprecated, and may be removed in a future version of Python.
    """
    ...

class MethodType:
  """
  Create a bound instance method object.
  """

class BuiltinFunctionType:
  """
  The type of built-in functions like `len` or `sys.exit`, and methods of built-in classes.  (Here, the term "built-in" means "written in C".)
  """

BuiltinMethodType: BuiltinFunctionType
"""
Declared as `BuiltinMethodType = BuiltinFunctionType`.
"""

class WrapperDescriptorType:
  """
  The type of methods of some built-in data types and base classes such as
  """

class MethodWrapperType:
  """
  The type of *bound* methods of some built-in data types and base classes. For example it is the type of `object().__str__`.
  """

class MethodDescriptorType:
  """
  The type of methods of some built-in data types such as `str.join`.
  """

class ClassMethodDescriptorType:
  """
  The type of *unbound* class methods of some built-in data types such as `dict.__dict__['fromkeys']`.
  """

class TracebackType:
  """
  Create a new traceback object.
  """

  tb_next: TracebackType | None
  """
  Read `value.tb_next` on a `TracebackType` instance. Handle `None` before using the value.
  """

  tb_frame: FrameType
  """
  Frame associated with this `TracebackType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  tb_lasti: int
  """
  Lasti associated with this `TracebackType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  tb_lineno: int
  """
  Lineno associated with this `TracebackType`. Inspect the attribute when examining suspended execution or a traceback.
  """

class FrameType:
  """
  The type of frame objects such as found in
  """

  f_back: FrameType | None
  """
  Back associated with this `FrameType`. Inspect the attribute when examining suspended execution or a traceback.
  """

  f_builtins: dict[str, Any]
  """
  Return the built-in variables in the frame.
  """

  f_code: CodeType
  """
  Return the code object being executed in this frame.
  """

  f_globals: dict[str, Any]
  """
  Return the global variables in the frame.
  """

  f_lasti: int
  """
  Return the index of the last attempted instruction in the frame.
  """

  f_lineno: int | MaybeNone
  """
  Return the current line number in the frame.
  """

  f_locals: FrameLocalsProxyType | dict[str, Any]
  """
  Return the mapping used by the frame to look up local variables.
  """

  f_locals: dict[str, Any]
  """
  Return the mapping used by the frame to look up local variables.
  """

  f_trace: Callable[[FrameType, str, Any], Any] | None
  """
  Read `value.f_trace` on a `FrameType` instance. Handle `None` before using the value.
  """

  f_trace_lines: bool
  """
  Read `value.f_trace_lines` on a `FrameType` instance. The annotated type is `bool`.
  """

  f_trace_opcodes: bool
  """
  Read `value.f_trace_opcodes` on a `FrameType` instance. The annotated type is `bool`.
  """

  def clear(self) -> None:
    """
    Clear all references held by the frame.
    """
    ...

  f_generator: GeneratorType[Any, Any, Any] | CoroutineType[Any, Any, Any] | None
  """
  Return the generator or coroutine associated with this frame, or None.
  """

class FrameLocalsProxyType:
  """
  Represents frame locals proxy type in `types`. Use `copy`, `pop`, `setdefault` and `update` to work with an instance.
  """

  def copy(self) -> dict[str, Any]:
    """
    Return a shallow copy of the underlying mapping.
    """
    ...

  def pop(self, key: str, default: Any=..., /) -> Any:
    """
    Remove and return an arbitrary element from the set. Raises `KeyError` if the set is empty.
    """
    ...

  def setdefault(self, key: str, default: Any=..., /) -> Any:
    """
    If *key* is in the dictionary, return its value. If not, insert *key* with a value of *default* and return *default*. *default* defaults to `None`.
    """
    ...

  def update(self, object: SupportsKeysAndGetItem[str, Any] | Iterable[tuple[str, Any]], /) -> None:
    """
    Update the set, adding elements from all others.
    """
    ...

class LazyImportType:
  """
  Represents lazy import type in `types`. Use `resolve` to work with an instance.
  """

  def resolve(self) -> Any:
    """
    Resolve using `LazyImportType`. Use `types.LazyImportType.resolve` from `types`.
    """
    ...

class GetSetDescriptorType:
  """
  The type of objects defined in extension modules with `PyGetSetDef`, such as FrameType.f_locals or `array.array.typecode`. This type is used as descriptor for object attributes; it has the same purpose as the
  """

class MemberDescriptorType:
  """
  The type of objects defined in extension modules with `PyMemberDef`, such as `datetime.timedelta.days`.  This type is used as descriptor for simple C data members which use standard conversion functions; it has the same purpose as the `property` type, but for classes defined in extension modules.
  """

def new_class(name: str, bases: Iterable[object]=(), kwds: dict[str, Any] | None=None, exec_body: Callable[[dict[str, Any]], object] | None=None) -> type:
  """
  Create a class object dynamically using the appropriate metaclass.
  """
  ...

def resolve_bases(bases: Iterable[object]) -> tuple[Any, ...]:
  """
  Resolve MRO entries dynamically as specified by PEP 560.
  """
  ...

def prepare_class(name: str, bases: tuple[type, ...]=(), kwds: dict[str, Any] | None=None) -> tuple[type, dict[str, Any], dict[str, Any]]:
  """
  Call the __prepare__ method of the appropriate metaclass.
  """
  ...

def get_original_bases(cls: type, /) -> tuple[Any, ...]:
  """
  Return the class's "original" bases prior to modification by `__mro_entries__`.
  """
  ...

class DynamicClassAttribute(property):
  """
  Route attribute access on a class to __getattr__.
  """

  fget: Callable[[Any], Any] | None
  """
  Read `value.fget` on a `DynamicClassAttribute` instance. Handle `None` before using the value.
  """

  fset: Callable[[Any, Any], object] | None
  """
  Read `value.fset` on a `DynamicClassAttribute` instance. Handle `None` before using the value.
  """

  fdel: Callable[[Any], object] | None
  """
  Read `value.fdel` on a `DynamicClassAttribute` instance. Handle `None` before using the value.
  """

  overwrite_doc: bool
  """
  Read `value.overwrite_doc` on a `DynamicClassAttribute` instance. The annotated type is `bool`.
  """

  def getter(self, fget: Callable[[Any], Any]) -> DynamicClassAttribute:
    """
    Getter using `DynamicClassAttribute`. The result is returned as `DynamicClassAttribute`.
    """
    ...

  def setter(self, fset: Callable[[Any, Any], object]) -> DynamicClassAttribute:
    """
    Setter using `DynamicClassAttribute`. The result is returned as `DynamicClassAttribute`.
    """
    ...

  def deleter(self, fdel: Callable[[Any], object]) -> DynamicClassAttribute:
    """
    Deleter using `DynamicClassAttribute`. The result is returned as `DynamicClassAttribute`.
    """
    ...

def coroutine(func: Callable[_P, Generator[Any, Any, _R]]) -> Callable[_P, Awaitable[_R]]:
  """
  Convert regular generator function to a coroutine.
  """
  ...

def coroutine(func: _Fn) -> _Fn:
  """
  Convert regular generator function to a coroutine.
  """
  ...

class GenericAlias:
  """
  Represent a PEP 585 generic type
  """

class NoneType:
  """
  The type of the None singleton.
  """

class EllipsisType:
  """
  The type of the Ellipsis singleton.
  """

class NotImplementedType(Any):
  """
  The type of the NotImplemented singleton.
  """

class UnionType:
  """
  Represent a union type
  """

class CapsuleType:
  """
  Capsule objects let you wrap a C "void *" pointer in a Python object. They're a way of passing data through the Python interpreter without creating your own custom type.
  """
