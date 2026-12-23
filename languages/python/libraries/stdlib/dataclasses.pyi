"""
Create classes from annotated fields with `@dataclass`. The decorator can generate initialization, comparison and representation methods.
"""

MISSING: _MISSING_TYPE.MISSING
"""
Declared as `MISSING = _MISSING_TYPE.MISSING`. Use the symbolic name because values can differ between platforms or releases.
"""

class KW_ONLY:
  """
  A sentinel value used as a type annotation.  Any fields after a pseudo-field with the type of `!KW_ONLY` are marked as keyword-only fields.  Note that a pseudo-field of type
  """

def asdict(obj: DataclassInstance) -> dict[str, Any]:
  """
  Return the fields of a dataclass instance as a new dictionary mapping field names to field values.
  """
  ...

def asdict(obj: DataclassInstance, *, dict_factory: Callable[[list[tuple[str, Any]]], _T]) -> _T:
  """
  Return the fields of a dataclass instance as a new dictionary mapping field names to field values.
  """
  ...

def astuple(obj: DataclassInstance) -> tuple[Any, ...]:
  """
  Return the fields of a dataclass instance as a new tuple of field values.
  """
  ...

def astuple(obj: DataclassInstance, *, tuple_factory: Callable[[list[Any]], _T]) -> _T:
  """
  Return the fields of a dataclass instance as a new tuple of field values.
  """
  ...

def dataclass(cls: type[_T], /, *, init: bool=True, repr: bool=True, eq: bool=True, order: bool=False, unsafe_hash: bool=False, frozen: bool=False, match_args: bool=True, kw_only: bool=False, slots: bool=False, weakref_slot: bool=False) -> type[_T]:
  """
  Add dunder methods based on the fields defined in the class.
  """
  ...

def dataclass(cls: None=None, /, *, init: bool=True, repr: bool=True, eq: bool=True, order: bool=False, unsafe_hash: bool=False, frozen: bool=False, match_args: bool=True, kw_only: bool=False, slots: bool=False, weakref_slot: bool=False) -> Callable[[type[_T]], type[_T]]:
  """
  Add dunder methods based on the fields defined in the class.
  """
  ...

def dataclass(cls: type[_T], /, *, init: bool=True, repr: bool=True, eq: bool=True, order: bool=False, unsafe_hash: bool=False, frozen: bool=False, match_args: bool=True, kw_only: bool=False, slots: bool=False) -> type[_T]:
  """
  Add dunder methods based on the fields defined in the class.
  """
  ...

def dataclass(cls: None=None, /, *, init: bool=True, repr: bool=True, eq: bool=True, order: bool=False, unsafe_hash: bool=False, frozen: bool=False, match_args: bool=True, kw_only: bool=False, slots: bool=False) -> Callable[[type[_T]], type[_T]]:
  """
  Add dunder methods based on the fields defined in the class.
  """
  ...

class Field:
  """
  Other attributes may exist, but they are private and must not be inspected or relied on.
  """

  name: str
  """
  Read `value.name` on a `Field` instance. The annotated type is `str`.
  """

  type: Type[_T] | str | Any
  """
  Read `value.type` on a `Field` instance. The annotated type is `Type[_T] | str | Any`.
  """

  default: _T | Literal[_MISSING_TYPE.MISSING]
  """
  Read `value.default` on a `Field` instance. The annotated type is `_T | Literal[_MISSING_TYPE.MISSING]`.
  """

  default_factory: _DefaultFactory[_T] | Literal[_MISSING_TYPE.MISSING]
  """
  Read `value.default_factory` on a `Field` instance. The annotated type is `_DefaultFactory[_T] | Literal[_MISSING_TYPE.MISSING]`.
  """

  repr: bool
  """
  Read `value.repr` on a `Field` instance. The annotated type is `bool`.
  """

  hash: bool | None
  """
  Read `value.hash` on a `Field` instance. Handle `None` before using the value.
  """

  init: bool
  """
  Read `value.init` on a `Field` instance. The annotated type is `bool`.
  """

  compare: bool
  """
  Read `value.compare` on a `Field` instance. The annotated type is `bool`.
  """

  metadata: types.MappingProxyType[Any, Any]
  """
  Read `value.metadata` on a `Field` instance. The annotated type is `types.MappingProxyType[Any, Any]`.
  """

  doc: str | None
  """
  Read `value.doc` on a `Field` instance. Handle `None` before using the value.
  """

  kw_only: bool | Literal[_MISSING_TYPE.MISSING]
  """
  Read `value.kw_only` on a `Field` instance. The annotated type is `bool | Literal[_MISSING_TYPE.MISSING]`.
  """

def field(*, default: _T, default_factory: Literal[_MISSING_TYPE.MISSING]=..., init: bool=True, repr: bool=True, hash: bool | None=None, compare: bool=True, metadata: Mapping[Any, Any] | None=None, kw_only: bool | Literal[_MISSING_TYPE.MISSING]=..., doc: str | None=None) -> _T:
  """
  Return an object to identify dataclass fields.
  """
  ...

def field(*, default: Literal[_MISSING_TYPE.MISSING]=..., default_factory: Callable[[], _T], init: bool=True, repr: bool=True, hash: bool | None=None, compare: bool=True, metadata: Mapping[Any, Any] | None=None, kw_only: bool | Literal[_MISSING_TYPE.MISSING]=..., doc: str | None=None) -> _T:
  """
  Return an object to identify dataclass fields.
  """
  ...

def field(*, default: Literal[_MISSING_TYPE.MISSING]=..., default_factory: Literal[_MISSING_TYPE.MISSING]=..., init: bool=True, repr: bool=True, hash: bool | None=None, compare: bool=True, metadata: Mapping[Any, Any] | None=None, kw_only: bool | Literal[_MISSING_TYPE.MISSING]=..., doc: str | None=None) -> Any:
  """
  Return an object to identify dataclass fields.
  """
  ...

def field(*, default: _T, default_factory: Literal[_MISSING_TYPE.MISSING]=..., init: bool=True, repr: bool=True, hash: bool | None=None, compare: bool=True, metadata: Mapping[Any, Any] | None=None, kw_only: bool | Literal[_MISSING_TYPE.MISSING]=...) -> _T:
  """
  Return an object to identify dataclass fields.
  """
  ...

def field(*, default: Literal[_MISSING_TYPE.MISSING]=..., default_factory: Callable[[], _T], init: bool=True, repr: bool=True, hash: bool | None=None, compare: bool=True, metadata: Mapping[Any, Any] | None=None, kw_only: bool | Literal[_MISSING_TYPE.MISSING]=...) -> _T:
  """
  Return an object to identify dataclass fields.
  """
  ...

def field(*, default: Literal[_MISSING_TYPE.MISSING]=..., default_factory: Literal[_MISSING_TYPE.MISSING]=..., init: bool=True, repr: bool=True, hash: bool | None=None, compare: bool=True, metadata: Mapping[Any, Any] | None=None, kw_only: bool | Literal[_MISSING_TYPE.MISSING]=...) -> Any:
  """
  Return an object to identify dataclass fields.
  """
  ...

def fields(class_or_instance: DataclassInstance | type[DataclassInstance]) -> tuple[Field[Any], ...]:
  """
  Return a tuple describing the fields of this dataclass.
  """
  ...

def is_dataclass(obj: Never) -> TypeIs[DataclassInstance | type[DataclassInstance]]:
  """
  Returns True if obj is a dataclass or an instance of a dataclass.
  """
  ...

def is_dataclass(obj: type) -> TypeIs[type[DataclassInstance]]:
  """
  Returns True if obj is a dataclass or an instance of a dataclass.
  """
  ...

def is_dataclass(obj: object) -> TypeIs[DataclassInstance | type[DataclassInstance]]:
  """
  Returns True if obj is a dataclass or an instance of a dataclass.
  """
  ...

class FrozenInstanceError(AttributeError):
  """
  Attribute not found.
  """

class InitVar:
  """
  `InitVar[T]` type annotations describe variables that are init-only. Fields annotated with `!InitVar` are considered pseudo-fields, and thus are neither returned by the
  """

  type: Type[_T]
  """
  Read `value.type` on a `InitVar` instance. The annotated type is `Type[_T]`.
  """

def make_dataclass(cls_name: str, fields: Iterable[str | tuple[str, Any] | tuple[str, Any, Any]], *, bases: tuple[type, ...]=(), namespace: dict[str, Any] | None=None, init: bool=True, repr: bool=True, eq: bool=True, order: bool=False, unsafe_hash: bool=False, frozen: bool=False, match_args: bool=True, kw_only: bool=False, slots: bool=False, weakref_slot: bool=False, module: str | None=None, decorator: _DataclassFactory=...) -> type:
  """
  Return a new dynamically created dataclass.
  """
  ...

def make_dataclass(cls_name: str, fields: Iterable[str | tuple[str, Any] | tuple[str, Any, Any]], *, bases: tuple[type, ...]=(), namespace: dict[str, Any] | None=None, init: bool=True, repr: bool=True, eq: bool=True, order: bool=False, unsafe_hash: bool=False, frozen: bool=False, match_args: bool=True, kw_only: bool=False, slots: bool=False, weakref_slot: bool=False, module: str | None=None) -> type:
  """
  Return a new dynamically created dataclass.
  """
  ...

def make_dataclass(cls_name: str, fields: Iterable[str | tuple[str, Any] | tuple[str, Any, Any]], *, bases: tuple[type, ...]=(), namespace: dict[str, Any] | None=None, init: bool=True, repr: bool=True, eq: bool=True, order: bool=False, unsafe_hash: bool=False, frozen: bool=False, match_args: bool=True, kw_only: bool=False, slots: bool=False, weakref_slot: bool=False) -> type:
  """
  Return a new dynamically created dataclass.
  """
  ...

def make_dataclass(cls_name: str, fields: Iterable[str | tuple[str, Any] | tuple[str, Any, Any]], *, bases: tuple[type, ...]=(), namespace: dict[str, Any] | None=None, init: bool=True, repr: bool=True, eq: bool=True, order: bool=False, unsafe_hash: bool=False, frozen: bool=False, match_args: bool=True, kw_only: bool=False, slots: bool=False) -> type:
  """
  Return a new dynamically created dataclass.
  """
  ...

def replace(obj: _DataclassT, /, **changes: Any) -> _DataclassT:
  """
  Return a new object replacing specified fields with new values.
  """
  ...
