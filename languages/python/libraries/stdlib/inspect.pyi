"""
Get useful information from live Python objects.
"""

class EndOfBlock(Exception):
  """
  Common base class for all non-exit exceptions.
  """

class BlockFinder:
  """
  Provide a tokeneater() method to detect the end of a code block.
  """

  indent: int
  """
  Read `value.indent` on a `BlockFinder` instance. The annotated type is `int`.
  """

  islambda: bool
  """
  Read `value.islambda` on a `BlockFinder` instance. The annotated type is `bool`.
  """

  started: bool
  """
  Read `value.started` on a `BlockFinder` instance. The annotated type is `bool`.
  """

  passline: bool
  """
  Read `value.passline` on a `BlockFinder` instance. The annotated type is `bool`.
  """

  indecorator: bool
  """
  Read `value.indecorator` on a `BlockFinder` instance. The annotated type is `bool`.
  """

  decoratorhasargs: bool
  """
  Read `value.decoratorhasargs` on a `BlockFinder` instance. The annotated type is `bool`.
  """

  last: int
  """
  Read `value.last` on a `BlockFinder` instance. The annotated type is `int`.
  """

  def tokeneater(self, type: int, token: str, srowcol: tuple[int, int], erowcol: tuple[int, int], line: str) -> None:
    """
    Tokeneater for `BlockFinder`. For a `BlockFinder` instance, call `obj.tokeneater(type, token, srowcol, erowcol, line)`.
    """
    ...

CO_OPTIMIZED: int
"""
Declared as `CO_OPTIMIZED = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_NEWLOCALS: int
"""
Declared as `CO_NEWLOCALS = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_VARARGS: int
"""
Declared as `CO_VARARGS = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_VARKEYWORDS: int
"""
Declared as `CO_VARKEYWORDS = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_NESTED: int
"""
Declared as `CO_NESTED = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_GENERATOR: int
"""
Declared as `CO_GENERATOR = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_NOFREE: int
"""
Declared as `CO_NOFREE = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_COROUTINE: int
"""
Declared as `CO_COROUTINE = 128`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_ITERABLE_COROUTINE: int
"""
Declared as `CO_ITERABLE_COROUTINE = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_ASYNC_GENERATOR: int
"""
Declared as `CO_ASYNC_GENERATOR = 512`. Use the symbolic name because values can differ between platforms or releases.
"""

TPFLAGS_IS_ABSTRACT: int
"""
Declared as `TPFLAGS_IS_ABSTRACT = 1048576`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_HAS_DOCSTRING: int
"""
Declared as `CO_HAS_DOCSTRING = 67108864`. Use the symbolic name because values can differ between platforms or releases.
"""

CO_METHOD: int
"""
Declared as `CO_METHOD = 134217728`. Use the symbolic name because values can differ between platforms or releases.
"""

modulesbyfile: dict[str, Any]
"""
Access `inspect.modulesbyfile` as a `dict[str, Any]` value after importing `inspect`.
"""

def getmembers(object: object, predicate: _GetMembersPredicateTypeGuard[_T]) -> _GetMembersReturn[_T]:
  """
  Return all members of an object as (name, value) pairs sorted by name. Optionally, only return members that satisfy a given predicate.
  """
  ...

def getmembers(object: object, predicate: _GetMembersPredicateTypeIs[_T]) -> _GetMembersReturn[_T]:
  """
  Return all members of an object as (name, value) pairs sorted by name. Optionally, only return members that satisfy a given predicate.
  """
  ...

def getmembers(object: object, predicate: _GetMembersPredicate | None=None) -> _GetMembersReturn[Any]:
  """
  Return all members of an object as (name, value) pairs sorted by name. Optionally, only return members that satisfy a given predicate.
  """
  ...

def getmembers_static(object: object, predicate: _GetMembersPredicateTypeGuard[_T]) -> _GetMembersReturn[_T]:
  """
  Return all members of an object as (name, value) pairs sorted by name without triggering dynamic lookup via the descriptor protocol, __getattr__ or __getattribute__. Optionally, only return members that satisfy a given predicate.
  """
  ...

def getmembers_static(object: object, predicate: _GetMembersPredicateTypeIs[_T]) -> _GetMembersReturn[_T]:
  """
  Return all members of an object as (name, value) pairs sorted by name without triggering dynamic lookup via the descriptor protocol, __getattr__ or __getattribute__. Optionally, only return members that satisfy a given predicate.
  """
  ...

def getmembers_static(object: object, predicate: _GetMembersPredicate | None=None) -> _GetMembersReturn[Any]:
  """
  Return all members of an object as (name, value) pairs sorted by name without triggering dynamic lookup via the descriptor protocol, __getattr__ or __getattribute__. Optionally, only return members that satisfy a given predicate.
  """
  ...

def getmodulename(path: StrPath) -> str | None:
  """
  Return the module name for a given file, or None.
  """
  ...

def ismodule(object: object) -> TypeIs[ModuleType]:
  """
  Return true if the object is a module.
  """
  ...

def isclass(object: object) -> TypeIs[type[object]]:
  """
  Return true if the object is a class.
  """
  ...

def ismethod(object: object) -> TypeIs[MethodType]:
  """
  Return true if the object is an instance method.
  """
  ...

def ispackage(object: object) -> TypeGuard[ModuleType]:
  """
  Return true if the object is a package.
  """
  ...

def isfunction(object: object) -> TypeIs[FunctionType]:
  """
  Return true if the object is a user-defined function.
  """
  ...

def markcoroutinefunction(func: _F) -> _F:
  """
  Decorator to ensure callable is recognised as a coroutine function.
  """
  ...

def isgeneratorfunction(obj: Callable[..., Generator[Any, Any, Any]]) -> bool:
  """
  Return true if the object is a user-defined generator function.
  """
  ...

def isgeneratorfunction(obj: Callable[_P, Any]) -> TypeGuard[Callable[_P, GeneratorType[Any, Any, Any]]]:
  """
  Return true if the object is a user-defined generator function.
  """
  ...

def isgeneratorfunction(obj: object) -> TypeGuard[Callable[..., GeneratorType[Any, Any, Any]]]:
  """
  Return true if the object is a user-defined generator function.
  """
  ...

def iscoroutinefunction(obj: Callable[..., Coroutine[Any, Any, Any]]) -> bool:
  """
  Return true if the object is a coroutine function.
  """
  ...

def iscoroutinefunction(obj: Callable[_P, Awaitable[_T]]) -> TypeGuard[Callable[_P, CoroutineType[Any, Any, _T]]]:
  """
  Return true if the object is a coroutine function.
  """
  ...

def iscoroutinefunction(obj: Callable[_P, object]) -> TypeGuard[Callable[_P, CoroutineType[Any, Any, Any]]]:
  """
  Return true if the object is a coroutine function.
  """
  ...

def iscoroutinefunction(obj: object) -> TypeGuard[Callable[..., CoroutineType[Any, Any, Any]]]:
  """
  Return true if the object is a coroutine function.
  """
  ...

def isgenerator(object: object) -> TypeIs[GeneratorType[object, Never, object]]:
  """
  Return true if the object is a generator.
  """
  ...

def iscoroutine(object: object) -> TypeIs[CoroutineType[Any, Any, Any]]:
  """
  Return true if the object is a coroutine.
  """
  ...

def isawaitable(object: object) -> TypeIs[Awaitable[Any]]:
  """
  Return true if object can be passed to an ``await`` expression.
  """
  ...

def isasyncgenfunction(obj: Callable[..., AsyncGenerator[Any, Any]]) -> bool:
  """
  Return true if the object is an asynchronous generator function.
  """
  ...

def isasyncgenfunction(obj: Callable[_P, Any]) -> TypeGuard[Callable[_P, AsyncGeneratorType[Any, Any]]]:
  """
  Return true if the object is an asynchronous generator function.
  """
  ...

def isasyncgenfunction(obj: object) -> TypeGuard[Callable[..., AsyncGeneratorType[Any, Any]]]:
  """
  Return true if the object is an asynchronous generator function.
  """
  ...

def isasyncgen(object: object) -> TypeIs[AsyncGeneratorType[object, Never]]:
  """
  Return true if the object is an asynchronous generator.
  """
  ...

def istraceback(object: object) -> TypeIs[TracebackType]:
  """
  Return true if the object is a traceback.
  """
  ...

def isframe(object: object) -> TypeIs[FrameType]:
  """
  Return true if the object is a frame object.
  """
  ...

def iscode(object: object) -> TypeIs[CodeType]:
  """
  Return true if the object is a code object.
  """
  ...

def isbuiltin(object: object) -> TypeIs[BuiltinFunctionType]:
  """
  Return true if the object is a built-in function or method.
  """
  ...

def ismethodwrapper(object: object) -> TypeIs[MethodWrapperType]:
  """
  Return true if the object is a method wrapper.
  """
  ...

def isroutine(object: object) -> TypeIs[FunctionType | LambdaType | MethodType | BuiltinFunctionType | BuiltinMethodType | WrapperDescriptorType | MethodDescriptorType | ClassMethodDescriptorType]:
  """
  Return true if the object is any kind of function or method.
  """
  ...

def ismethoddescriptor(object: object) -> TypeIs[MethodDescriptorType]:
  """
  Return true if the object is a method descriptor.
  """
  ...

def ismemberdescriptor(object: object) -> TypeIs[MemberDescriptorType]:
  """
  Return true if the object is a member descriptor.
  """
  ...

def isabstract(object: object) -> bool:
  """
  Return true if the object is an abstract base class (ABC).
  """
  ...

def isgetsetdescriptor(object: object) -> TypeIs[GetSetDescriptorType]:
  """
  Return true if the object is a getset descriptor.
  """
  ...

def isdatadescriptor(object: object) -> TypeIs[_SupportsSet[Never, Never] | _SupportsDelete[Never]]:
  """
  Return true if the object is a data descriptor.
  """
  ...

def findsource(object: _SourceObjectType) -> tuple[list[str], int]:
  """
  Return the entire source file and starting line number for an object.
  """
  ...

def getabsfile(object: _SourceObjectType, _filename: str | None=None) -> str:
  """
  Return an absolute path to the source or compiled file for an object.
  """
  ...

def getblock(lines: list[str]) -> list[str]:
  """
  Extract the block of code at the top of the given list of lines.
  """
  ...

def getblock(lines: tuple[str, ...]) -> tuple[str, ...]:
  """
  Extract the block of code at the top of the given list of lines.
  """
  ...

def getblock(lines: Sequence[str]) -> Sequence[str]:
  """
  Extract the block of code at the top of the given list of lines.
  """
  ...

def getdoc(object: object, *, inherit_class_doc: bool=True, fallback_to_class_doc: bool=True) -> str | None:
  """
  Get the documentation string for an object.
  """
  ...

def getdoc(object: object) -> str | None:
  """
  Get the documentation string for an object.
  """
  ...

def getcomments(object: object) -> str | None:
  """
  Get lines of comments immediately preceding an object's source code.
  """
  ...

def getfile(object: _SourceObjectType) -> str:
  """
  Work out which source or compiled file an object was defined in.
  """
  ...

def getmodule(object: object, _filename: str | None=None) -> ModuleType | None:
  """
  Return the module an object was defined in, or None if not found.
  """
  ...

def getsourcefile(object: _SourceObjectType) -> str | None:
  """
  Return the filename that can be used to locate an object's source. Return None if no way can be identified to get the source.
  """
  ...

def getsourcelines(object: _SourceObjectType) -> tuple[list[str], int]:
  """
  Return a list of source lines and starting line number for an object.
  """
  ...

def getsource(object: _SourceObjectType) -> str:
  """
  Return the text of the source code for an object.
  """
  ...

def cleandoc(doc: str) -> str:
  """
  Clean up indentation from docstrings.
  """
  ...

def indentsize(line: str) -> int:
  """
  Return the indent size, in spaces, at the start of a line of text.
  """
  ...

def signature(obj: _IntrospectableCallable, *, follow_wrapped: bool=True, globals: Mapping[str, Any] | None=None, locals: Mapping[str, Any] | None=None, eval_str: bool=False, annotation_format: Format=Format.VALUE) -> Signature:
  """
  Get a signature object for the passed callable.
  """
  ...

def signature(obj: _IntrospectableCallable, *, follow_wrapped: bool=True, globals: Mapping[str, Any] | None=None, locals: Mapping[str, Any] | None=None, eval_str: bool=False) -> Signature:
  """
  Get a signature object for the passed callable.
  """
  ...

class Signature:
  """
  A Signature object represents the overall signature of a function. It stores a Parameter object for each parameter accepted by the function, as well as information specific to the function itself.
  """

  empty: _empty
  """
  Declared as `empty = _empty`.
  """

  parameters: types.MappingProxyType[str, Parameter]
  """
  An ordered mapping of parameters' names to the corresponding
  """

  return_annotation: Any
  """
  The "return" annotation for the callable.  If the callable has no "return" annotation, this attribute is set to `Signature.empty`.
  """

  def bind(self, *args: Any, **kwargs: Any) -> BoundArguments:
    """
    Get a BoundArguments object, that maps the passed `args` and `kwargs` to the function's signature. Raises `TypeError` if the passed arguments can not be bound.
    """
    ...

  def bind_partial(self, *args: Any, **kwargs: Any) -> BoundArguments:
    """
    Get a BoundArguments object, that partially maps the passed `args` and `kwargs` to the function's signature. Raises `TypeError` if the passed arguments can not be bound.
    """
    ...

  def replace(self, *, parameters: Sequence[Parameter] | type[_void] | None=..., return_annotation: Any=...) -> Signature:
    """
    Creates a customized copy of the Signature. Pass 'parameters' and/or 'return_annotation' arguments to override them in the new copy.
    """
    ...

  def from_callable(self, obj: _IntrospectableCallable, *, follow_wrapped: bool=True, globals: Mapping[str, Any] | None=None, locals: Mapping[str, Any] | None=None, eval_str: bool=False, annotation_format: Format=Format.VALUE) -> Signature:
    """
    Constructs Signature for the given callable object.
    """
    ...

  def from_callable(self, obj: _IntrospectableCallable, *, follow_wrapped: bool=True, globals: Mapping[str, Any] | None=None, locals: Mapping[str, Any] | None=None, eval_str: bool=False) -> Signature:
    """
    Constructs Signature for the given callable object.
    """
    ...

  def format(self, *, max_width: int | None=None, quote_annotation_strings: bool=True) -> str:
    """
    Create a string representation of the Signature object.
    """
    ...

  def format(self, *, max_width: int | None=None) -> str:
    """
    Create a string representation of the Signature object.
    """
    ...

def get_annotations(obj: Callable[..., object] | type[object] | ModuleType, *, globals: Mapping[str, Any] | None=None, locals: Mapping[str, Any] | None=None, eval_str: bool=False) -> dict[str, AnnotationForm]:
  """
  Compute the annotations dict for an object.
  """
  ...

AGEN_CREATED: str
"""
Declared as `AGEN_CREATED = 'AGEN_CREATED'`. Use the symbolic name because values can differ between platforms or releases.
"""

AGEN_RUNNING: str
"""
Declared as `AGEN_RUNNING = 'AGEN_RUNNING'`. Use the symbolic name because values can differ between platforms or releases.
"""

AGEN_SUSPENDED: str
"""
Declared as `AGEN_SUSPENDED = 'AGEN_SUSPENDED'`. Use the symbolic name because values can differ between platforms or releases.
"""

AGEN_CLOSED: str
"""
Declared as `AGEN_CLOSED = 'AGEN_CLOSED'`. Use the symbolic name because values can differ between platforms or releases.
"""

def getasyncgenstate(agen: AsyncGenerator[Any, Any]) -> Literal['AGEN_CREATED', 'AGEN_RUNNING', 'AGEN_SUSPENDED', 'AGEN_CLOSED']:
  """
  Get current state of an asynchronous generator object.
  """
  ...

def getasyncgenlocals(agen: AsyncGeneratorType[Any, Any]) -> dict[str, Any]:
  """
  Get the mapping of asynchronous generator local variables to their current values.
  """
  ...

class Parameter:
  """
  Represents a parameter in a function signature.
  """

  empty: _empty
  """
  Declared as `empty = _empty`.
  """

  POSITIONAL_ONLY: ClassVar[Literal[_ParameterKind.POSITIONAL_ONLY]]
  """
  Class attribute. Access it on the class with `inspect.Parameter.POSITIONAL_ONLY`.
  """

  POSITIONAL_OR_KEYWORD: ClassVar[Literal[_ParameterKind.POSITIONAL_OR_KEYWORD]]
  """
  Class attribute. Access it on the class with `inspect.Parameter.POSITIONAL_OR_KEYWORD`.
  """

  VAR_POSITIONAL: ClassVar[Literal[_ParameterKind.VAR_POSITIONAL]]
  """
  Class attribute. Access it on the class with `inspect.Parameter.VAR_POSITIONAL`.
  """

  KEYWORD_ONLY: ClassVar[Literal[_ParameterKind.KEYWORD_ONLY]]
  """
  Class attribute. Access it on the class with `inspect.Parameter.KEYWORD_ONLY`.
  """

  VAR_KEYWORD: ClassVar[Literal[_ParameterKind.VAR_KEYWORD]]
  """
  Class attribute. Access it on the class with `inspect.Parameter.VAR_KEYWORD`.
  """

  name: str
  """
  The name of the parameter as a string.  The name must be a valid Python identifier.
  """

  default: Any
  """
  The default value for the parameter.  If the parameter has no default value, this attribute is set to `Parameter.empty`.
  """

  kind: _ParameterKind
  """
  Returns `self._kind`.
  """

  annotation: Any
  """
  The annotation for the parameter.  If the parameter has no annotation, this attribute is set to `Parameter.empty`.
  """

  def replace(self, *, name: str | type[_void]=..., kind: _ParameterKind | type[_void]=..., default: Any=..., annotation: Any=...) -> Parameter:
    """
    Creates a customized copy of the Parameter.
    """
    ...

class BoundArguments:
  """
  Result of `Signature.bind` call. Holds the mapping of arguments to the function's parameters.
  """

  arguments: dict[str, Any]
  """
  A mutable mapping of parameters' names to arguments' values. Contains only explicitly bound arguments.  Changes in `arguments` will reflect in `args` and `kwargs`.
  """

  args: tuple[Any, ...]
  """
  A tuple of positional arguments values.  Dynamically computed from the
  """

  kwargs: dict[str, Any]
  """
  A dict of keyword arguments values.  Dynamically computed from the
  """

  signature: Signature
  """
  A reference to the parent `Signature` object.
  """

  def apply_defaults(self) -> None:
    """
    Set default values for missing arguments.
    """
    ...

def getclasstree(classes: list[type], unique: bool=False) -> _ClassTreeItem:
  """
  Arrange the given list of classes into a hierarchy of nested lists.
  """
  ...

def walktree(classes: list[type], children: Mapping[type[Any], list[type]], parent: type[Any] | None) -> _ClassTreeItem:
  """
  Recursive helper function for getclasstree().
  """
  ...

class Arguments(NamedTuple):
  """
  Extends `NamedTuple` for arguments. Returned by `inspect.getargs()`.
  """

  args: list[str]
  """
  Read `value.args` on a `Arguments` instance. The annotated type is `list[str]`.
  """

  varargs: str | None
  """
  Read `value.varargs` on a `Arguments` instance. Handle `None` before using the value.
  """

  varkw: str | None
  """
  Read `value.varkw` on a `Arguments` instance. Handle `None` before using the value.
  """

def getargs(co: CodeType) -> Arguments:
  """
  Get information about the arguments accepted by a code object.
  """
  ...

class ArgSpec(NamedTuple):
  """
  Extends `NamedTuple` for arg spec. Returned by `inspect.getargspec()`.
  """

  args: list[str]
  """
  Read `value.args` on a `ArgSpec` instance. The annotated type is `list[str]`.
  """

  varargs: str | None
  """
  Read `value.varargs` on a `ArgSpec` instance. Handle `None` before using the value.
  """

  keywords: str | None
  """
  Read `value.keywords` on a `ArgSpec` instance. Handle `None` before using the value.
  """

  defaults: tuple[Any, ...]
  """
  Read `value.defaults` on a `ArgSpec` instance. The annotated type is `tuple[Any, ...]`.
  """

def getargspec(func: object) -> ArgSpec:
  """
  Getargspec for `inspect`. Call `inspect.getargspec(func)`.
  """
  ...

class FullArgSpec(NamedTuple):
  """
  Extends `NamedTuple` for full arg spec. Returned by `inspect.getfullargspec()`.
  """

  args: list[str]
  """
  Read `value.args` on a `FullArgSpec` instance. The annotated type is `list[str]`.
  """

  varargs: str | None
  """
  Read `value.varargs` on a `FullArgSpec` instance. Handle `None` before using the value.
  """

  varkw: str | None
  """
  Read `value.varkw` on a `FullArgSpec` instance. Handle `None` before using the value.
  """

  defaults: tuple[Any, ...] | None
  """
  Read `value.defaults` on a `FullArgSpec` instance. Handle `None` before using the value.
  """

  kwonlyargs: list[str]
  """
  Read `value.kwonlyargs` on a `FullArgSpec` instance. The annotated type is `list[str]`.
  """

  kwonlydefaults: dict[str, Any] | None
  """
  Read `value.kwonlydefaults` on a `FullArgSpec` instance. Handle `None` before using the value.
  """

  annotations: dict[str, Any]
  """
  Read `value.annotations` on a `FullArgSpec` instance. The annotated type is `dict[str, Any]`.
  """

def getfullargspec(func: object, *, annotation_format: Format=Format.VALUE) -> FullArgSpec:
  """
  Get the names and default values of a callable object's parameters.
  """
  ...

def getfullargspec(func: object) -> FullArgSpec:
  """
  Get the names and default values of a callable object's parameters.
  """
  ...

class ArgInfo(NamedTuple):
  """
  Extends `NamedTuple` for arg info. Returned by `inspect.getargvalues()`.
  """

  args: list[str]
  """
  Read `value.args` on a `ArgInfo` instance. The annotated type is `list[str]`.
  """

  varargs: str | None
  """
  Read `value.varargs` on a `ArgInfo` instance. Handle `None` before using the value.
  """

  keywords: str | None
  """
  Read `value.keywords` on a `ArgInfo` instance. Handle `None` before using the value.
  """

  locals: dict[str, Any]
  """
  Read `value.locals` on a `ArgInfo` instance. The annotated type is `dict[str, Any]`.
  """

def getargvalues(frame: FrameType) -> ArgInfo:
  """
  Get information about arguments passed into a particular frame.
  """
  ...

def formatannotation(annotation: object, base_module: str | None=None, *, quote_annotation_strings: bool=True) -> str:
  """
  Formatannotation using `inspect`. The result is returned as `str`.
  """
  ...

def formatannotation(annotation: object, base_module: str | None=None) -> str:
  """
  Formatannotation for `inspect`. Call `inspect.formatannotation(annotation, base_module)`.
  """
  ...

def formatannotationrelativeto(object: object) -> Callable[[object], str]:
  """
  Formatannotationrelativeto for `inspect`. Call `inspect.formatannotationrelativeto(object)`.
  """
  ...

def formatargspec(args: list[str], varargs: str | None=None, varkw: str | None=None, defaults: tuple[Any, ...] | None=None, kwonlyargs: Sequence[str] | None=(), kwonlydefaults: Mapping[str, Any] | None={}, annotations: Mapping[str, Any]={}, formatarg: Callable[[str], str]=..., formatvarargs: Callable[[str], str]=..., formatvarkw: Callable[[str], str]=..., formatvalue: Callable[[Any], str]=..., formatreturns: Callable[[Any], str]=..., formatannotation: Callable[[Any], str]=...) -> str:
  """
  Formatargspec using `inspect`. The result is returned as `str`.
  """
  ...

def formatargvalues(args: list[str], varargs: str | None, varkw: str | None, locals: Mapping[str, Any] | None, formatarg: Callable[[str], str] | None=..., formatvarargs: Callable[[str], str] | None=..., formatvarkw: Callable[[str], str] | None=..., formatvalue: Callable[[Any], str] | None=...) -> str:
  """
  Format an argument spec from the 4 values returned by getargvalues.
  """
  ...

def getmro(cls: type) -> tuple[type, ...]:
  """
  Return tuple of base classes (including cls) in method resolution order.
  """
  ...

def getcallargs(func: Callable[_P, Any], /, *args: _P.args, **kwds: _P.kwargs) -> dict[str, Any]:
  """
  Get the mapping of arguments to values.
  """
  ...

class ClosureVars(NamedTuple):
  """
  Extends `NamedTuple` for closure vars. Returned by `inspect.getclosurevars()`.
  """

  nonlocals: Mapping[str, Any]
  """
  Read `value.nonlocals` on a `ClosureVars` instance. The annotated type is `Mapping[str, Any]`.
  """

  globals: Mapping[str, Any]
  """
  Read `value.globals` on a `ClosureVars` instance. The annotated type is `Mapping[str, Any]`.
  """

  builtins: Mapping[str, Any]
  """
  Read `value.builtins` on a `ClosureVars` instance. The annotated type is `Mapping[str, Any]`.
  """

  unbound: AbstractSet[str]
  """
  Read `value.unbound` on a `ClosureVars` instance. The annotated type is `AbstractSet[str]`.
  """

def getclosurevars(func: _IntrospectableCallable) -> ClosureVars:
  """
  Get the mapping of free variables to their current values.
  """
  ...

def unwrap(func: Callable[..., Any], *, stop: Callable[[Callable[..., Any]], Any] | None=None) -> Any:
  """
  Get the object wrapped by *func*.
  """
  ...

class Traceback:
  """
  The file name associated with the code being executed by the frame this traceback corresponds to.
  """

  positions: dis.Positions | None
  """
  A `dis.Positions` object containing the start line number, end line number, start column offset, and end column offset associated with the instruction being executed by the frame this traceback corresponds to.
  """

  filename: str
  """
  The file name associated with the code being executed by the frame this traceback corresponds to.
  """

  lineno: int
  """
  The line number of the current line associated with the code being executed by the frame this traceback corresponds to.
  """

  function: str
  """
  The function name that is being executed by the frame this traceback corresponds to.
  """

  code_context: list[str] | None
  """
  A list of lines of context from the source code that's being executed by the frame this traceback corresponds to.
  """

  index: int | None
  """
  The index of the current line being executed in the `code_context` list.
  """

class FrameInfo:
  """
  The `frame object` that the record corresponds to.
  """

  positions: dis.Positions | None
  """
  A `dis.Positions` object containing the start line number, end line number, start column offset, and end column offset associated with the instruction being executed by the frame this record corresponds to.
  """

  frame: FrameType
  """
  The frame object that the record corresponds to.
  """

  filename: str
  """
  The file name associated with the code being executed by the frame this record corresponds to.
  """

  lineno: int
  """
  The line number of the current line associated with the code being executed by the frame this record corresponds to.
  """

  function: str
  """
  The function name that is being executed by the frame this record corresponds to.
  """

  code_context: list[str] | None
  """
  A list of lines of context from the source code that's being executed by the frame this record corresponds to.
  """

  index: int | None
  """
  The index of the current line being executed in the `code_context` list.
  """

class Traceback:
  """
  The file name associated with the code being executed by the frame this traceback corresponds to.
  """

  positions: dis.Positions | None
  """
  A `dis.Positions` object containing the start line number, end line number, start column offset, and end column offset associated with the instruction being executed by the frame this traceback corresponds to.
  """

  filename: str
  """
  The file name associated with the code being executed by the frame this traceback corresponds to.
  """

  lineno: int
  """
  The line number of the current line associated with the code being executed by the frame this traceback corresponds to.
  """

  function: str
  """
  The function name that is being executed by the frame this traceback corresponds to.
  """

  code_context: list[str] | None
  """
  A list of lines of context from the source code that's being executed by the frame this traceback corresponds to.
  """

  index: int | None
  """
  The index of the current line being executed in the `code_context` list.
  """

class FrameInfo:
  """
  The `frame object` that the record corresponds to.
  """

  positions: dis.Positions | None
  """
  A `dis.Positions` object containing the start line number, end line number, start column offset, and end column offset associated with the instruction being executed by the frame this record corresponds to.
  """

  frame: FrameType
  """
  The frame object that the record corresponds to.
  """

  filename: str
  """
  The file name associated with the code being executed by the frame this record corresponds to.
  """

  lineno: int
  """
  The line number of the current line associated with the code being executed by the frame this record corresponds to.
  """

  function: str
  """
  The function name that is being executed by the frame this record corresponds to.
  """

  code_context: list[str] | None
  """
  A list of lines of context from the source code that's being executed by the frame this record corresponds to.
  """

  index: int | None
  """
  The index of the current line being executed in the `code_context` list.
  """

class Traceback(NamedTuple):
  """
  The file name associated with the code being executed by the frame this traceback corresponds to.
  """

  filename: str
  """
  The file name associated with the code being executed by the frame this traceback corresponds to.
  """

  lineno: int
  """
  The line number of the current line associated with the code being executed by the frame this traceback corresponds to.
  """

  function: str
  """
  The function name that is being executed by the frame this traceback corresponds to.
  """

  code_context: list[str] | None
  """
  A list of lines of context from the source code that's being executed by the frame this traceback corresponds to.
  """

  index: int | None
  """
  The index of the current line being executed in the `code_context` list.
  """

class FrameInfo(NamedTuple):
  """
  The `frame object` that the record corresponds to.
  """

  frame: FrameType
  """
  The frame object that the record corresponds to.
  """

  filename: str
  """
  The file name associated with the code being executed by the frame this record corresponds to.
  """

  lineno: int
  """
  The line number of the current line associated with the code being executed by the frame this record corresponds to.
  """

  function: str
  """
  The function name that is being executed by the frame this record corresponds to.
  """

  code_context: list[str] | None
  """
  A list of lines of context from the source code that's being executed by the frame this record corresponds to.
  """

  index: int | None
  """
  The index of the current line being executed in the `code_context` list.
  """

def getframeinfo(frame: FrameType | TracebackType, context: int=1) -> Traceback:
  """
  Get information about a frame or traceback object.
  """
  ...

def getouterframes(frame: Any, context: int=1) -> list[FrameInfo]:
  """
  Get a list of records for a frame and all higher (calling) frames.
  """
  ...

def getinnerframes(tb: TracebackType, context: int=1) -> list[FrameInfo]:
  """
  Get a list of records for a traceback's frame and all lower frames.
  """
  ...

def getlineno(frame: FrameType) -> int:
  """
  Get the line number from a frame object, allowing for optimization.
  """
  ...

def currentframe() -> FrameType | None:
  """
  Return the frame of the caller or None if this is not possible.
  """
  ...

def stack(context: int=1) -> list[FrameInfo]:
  """
  Return a list of records for the stack above the caller's frame.
  """
  ...

def trace(context: int=1) -> list[FrameInfo]:
  """
  Return a list of records for the stack below the current exception.
  """
  ...

def getattr_static(obj: object, attr: str, default: Any | None=...) -> Any:
  """
  Retrieve attributes without triggering dynamic lookup via the descriptor protocol, __getattr__ or __getattribute__.
  """
  ...

GEN_CREATED: str
"""
Declared as `GEN_CREATED = 'GEN_CREATED'`. Use the symbolic name because values can differ between platforms or releases.
"""

GEN_RUNNING: str
"""
Declared as `GEN_RUNNING = 'GEN_RUNNING'`. Use the symbolic name because values can differ between platforms or releases.
"""

GEN_SUSPENDED: str
"""
Declared as `GEN_SUSPENDED = 'GEN_SUSPENDED'`. Use the symbolic name because values can differ between platforms or releases.
"""

GEN_CLOSED: str
"""
Declared as `GEN_CLOSED = 'GEN_CLOSED'`. Use the symbolic name because values can differ between platforms or releases.
"""

def getgeneratorstate(generator: Generator[Any, Any, Any]) -> Literal['GEN_CREATED', 'GEN_RUNNING', 'GEN_SUSPENDED', 'GEN_CLOSED']:
  """
  Get current state of a generator-iterator.
  """
  ...

CORO_CREATED: str
"""
Declared as `CORO_CREATED = 'CORO_CREATED'`. Use the symbolic name because values can differ between platforms or releases.
"""

CORO_RUNNING: str
"""
Declared as `CORO_RUNNING = 'CORO_RUNNING'`. Use the symbolic name because values can differ between platforms or releases.
"""

CORO_SUSPENDED: str
"""
Declared as `CORO_SUSPENDED = 'CORO_SUSPENDED'`. Use the symbolic name because values can differ between platforms or releases.
"""

CORO_CLOSED: str
"""
Declared as `CORO_CLOSED = 'CORO_CLOSED'`. Use the symbolic name because values can differ between platforms or releases.
"""

def getcoroutinestate(coroutine: Coroutine[Any, Any, Any]) -> Literal['CORO_CREATED', 'CORO_RUNNING', 'CORO_SUSPENDED', 'CORO_CLOSED']:
  """
  Get current state of a coroutine object.
  """
  ...

def getgeneratorlocals(generator: Generator[Any, Any, Any]) -> dict[str, Any]:
  """
  Get the mapping of generator local variables to their current values.
  """
  ...

def getcoroutinelocals(coroutine: Coroutine[Any, Any, Any]) -> dict[str, Any]:
  """
  Get the mapping of coroutine local variables to their current values.
  """
  ...

class Attribute(NamedTuple):
  """
  Extends `NamedTuple` for attribute. Returned by `inspect.classify_class_attrs()`.
  """

  name: str
  """
  Read `value.name` on a `Attribute` instance. The annotated type is `str`.
  """

  kind: Literal['class method', 'static method', 'property', 'method', 'data']
  """
  Read `value.kind` on a `Attribute` instance. The annotated type is `Literal['class method', 'static method', 'property', 'method', 'data']`.
  """

  defining_class: type
  """
  Read `value.defining_class` on a `Attribute` instance. The annotated type is `type`.
  """

  object: _Object
  """
  Read `value.object` on a `Attribute` instance. The annotated type is `_Object`.
  """

def classify_class_attrs(cls: type) -> list[Attribute]:
  """
  Return list of attribute-descriptor tuples.
  """
  ...

class ClassFoundException(Exception):
  """
  Common base class for all non-exit exceptions.
  """

class BufferFlags:
  """
  Support for integer-based Flags
  """

  SIMPLE: int
  """
  Declared as `SIMPLE = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  WRITABLE: int
  """
  Declared as `WRITABLE = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  FORMAT: int
  """
  Declared as `FORMAT = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  ND: int
  """
  Declared as `ND = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  STRIDES: int
  """
  Declared as `STRIDES = 24`. Use the symbolic name because values can differ between platforms or releases.
  """

  C_CONTIGUOUS: int
  """
  Declared as `C_CONTIGUOUS = 56`. Use the symbolic name because values can differ between platforms or releases.
  """

  F_CONTIGUOUS: int
  """
  Declared as `F_CONTIGUOUS = 88`. Use the symbolic name because values can differ between platforms or releases.
  """

  ANY_CONTIGUOUS: int
  """
  Declared as `ANY_CONTIGUOUS = 152`. Use the symbolic name because values can differ between platforms or releases.
  """

  INDIRECT: int
  """
  Declared as `INDIRECT = 280`. Use the symbolic name because values can differ between platforms or releases.
  """

  CONTIG: int
  """
  Declared as `CONTIG = 9`. Use the symbolic name because values can differ between platforms or releases.
  """

  CONTIG_RO: int
  """
  Declared as `CONTIG_RO = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  STRIDED: int
  """
  Declared as `STRIDED = 25`. Use the symbolic name because values can differ between platforms or releases.
  """

  STRIDED_RO: int
  """
  Declared as `STRIDED_RO = 24`. Use the symbolic name because values can differ between platforms or releases.
  """

  RECORDS: int
  """
  Declared as `RECORDS = 29`. Use the symbolic name because values can differ between platforms or releases.
  """

  RECORDS_RO: int
  """
  Declared as `RECORDS_RO = 28`. Use the symbolic name because values can differ between platforms or releases.
  """

  FULL: int
  """
  Declared as `FULL = 285`. Use the symbolic name because values can differ between platforms or releases.
  """

  FULL_RO: int
  """
  Declared as `FULL_RO = 284`. Use the symbolic name because values can differ between platforms or releases.
  """

  READ: int
  """
  Declared as `READ = 256`. Use the symbolic name because values can differ between platforms or releases.
  """

  WRITE: int
  """
  Declared as `WRITE = 512`. Use the symbolic name because values can differ between platforms or releases.
  """
