"""
Support for enumerations.
"""

class nonmember:
  """
  Protects item from becoming an Enum member during class creation.
  """

  value: _EnumMemberT
  """
  Read `value.value` on a `nonmember` instance. The annotated type is `_EnumMemberT`.
  """

class member:
  """
  Forces item to become an Enum member during class creation.
  """

  value: _EnumMemberT
  """
  Read `value.value` on a `member` instance. The annotated type is `_EnumMemberT`.
  """

EnumDict: _EnumDict
"""
Declared as `EnumDict = _EnumDict`.
"""

class EnumMeta(type):
  """
  Metaclass for Enum
  """

EnumType: EnumMeta
"""
Declared as `EnumType = EnumMeta`.
"""

class property:
  """
  This is a descriptor, used to define attributes that act differently when accessed through an enum member and through an enum class. Instance access is the same as property(), but access to an attribute through the enum class will instead look in the class' _member_map_ for a corresponding enum member.
  """

  name: str
  """
  Read `value.name` on a `property` instance. The annotated type is `str`.
  """

  clsname: str
  """
  Read `value.clsname` on a `property` instance. The annotated type is `str`.
  """

  member: Enum | None
  """
  Read `value.member` on a `property` instance. Handle `None` before using the value.
  """

class Enum:
  """
  Create a collection of name/value pairs.
  """

  def name(self) -> str:
    """
    The name of the Enum member.
    """
    ...

  def value(self) -> Any:
    """
    The value of the Enum member.
    """
    ...

class ReprEnum(Enum):
  """
  Only changes the repr(), leaving str() and format() to the mixed-in type.
  """

class IntEnum(int, ReprEnum):
  """
  Enum where members are also (and must be) ints
  """

  def value(self) -> int:
    """
    The value of the Enum member.
    """
    ...

class IntEnum(int, _IntEnumBase):
  """
  Enum where members are also (and must be) ints
  """

  def value(self) -> int:
    """
    The value of the Enum member.
    """
    ...

def unique(enumeration: _EnumerationT) -> _EnumerationT:
  """
  Class decorator for enumerations ensuring unique member values.
  """
  ...

class Flag(Enum):
  """
  Support for flags
  """

  def name(self) -> str | None:
    """
    The name of the Enum member.
    """
    ...

  def value(self) -> int:
    """
    The value of the Enum member.
    """
    ...

class StrEnum(str, ReprEnum):
  """
  Enum where members are also (and must be) strings
  """

  def value(self) -> str:
    """
    The value of the Enum member.
    """
    ...

class EnumCheck(StrEnum):
  """
  various conditions to check an enumeration for
  """

  CONTINUOUS: str
  """
  Declared as `CONTINUOUS = 'no skipped integer values'`. Use the symbolic name because values can differ between platforms or releases.
  """

  NAMED_FLAGS: str
  """
  Declared as `NAMED_FLAGS = 'multi-flag aliases may not contain unnamed flags'`. Use the symbolic name because values can differ between platforms or releases.
  """

  UNIQUE: str
  """
  Declared as `UNIQUE = 'one name per value'`. Use the symbolic name because values can differ between platforms or releases.
  """

CONTINUOUS: EnumCheck.CONTINUOUS
"""
Declared as `CONTINUOUS = EnumCheck.CONTINUOUS`. Use the symbolic name because values can differ between platforms or releases.
"""

NAMED_FLAGS: EnumCheck.NAMED_FLAGS
"""
Declared as `NAMED_FLAGS = EnumCheck.NAMED_FLAGS`. Use the symbolic name because values can differ between platforms or releases.
"""

UNIQUE: EnumCheck.UNIQUE
"""
Declared as `UNIQUE = EnumCheck.UNIQUE`. Use the symbolic name because values can differ between platforms or releases.
"""

class verify:
  """
  Check an enumeration for various constraints. (see EnumCheck)
  """

class FlagBoundary(StrEnum):
  """
  `FlagBoundary` controls how out-of-range values are handled in `Flag` and its subclasses.
  """

  STRICT: str
  """
  Declared as `STRICT = 'strict'`. Use the symbolic name because values can differ between platforms or releases.
  """

  CONFORM: str
  """
  Declared as `CONFORM = 'conform'`. Use the symbolic name because values can differ between platforms or releases.
  """

  EJECT: str
  """
  Declared as `EJECT = 'eject'`. Use the symbolic name because values can differ between platforms or releases.
  """

  KEEP: str
  """
  Declared as `KEEP = 'keep'`. Use the symbolic name because values can differ between platforms or releases.
  """

STRICT: FlagBoundary.STRICT
"""
Declared as `STRICT = FlagBoundary.STRICT`. Use the symbolic name because values can differ between platforms or releases.
"""

CONFORM: FlagBoundary.CONFORM
"""
Declared as `CONFORM = FlagBoundary.CONFORM`. Use the symbolic name because values can differ between platforms or releases.
"""

EJECT: FlagBoundary.EJECT
"""
Declared as `EJECT = FlagBoundary.EJECT`. Use the symbolic name because values can differ between platforms or releases.
"""

KEEP: FlagBoundary.KEEP
"""
Declared as `KEEP = FlagBoundary.KEEP`. Use the symbolic name because values can differ between platforms or releases.
"""

def global_str(self: Enum) -> str:
  """
  use enum_name instead of class.enum_name
  """
  ...

def global_enum(cls: _EnumerationT, update_str: bool=False) -> _EnumerationT:
  """
  decorator that makes the repr() of an enum member reference its module instead of its class; also exports all members to the enum's module's global namespace
  """
  ...

def global_enum_repr(self: Enum) -> str:
  """
  use module.enum_name instead of class.enum_name
  """
  ...

def global_flag_repr(self: Flag) -> str:
  """
  use module.flag_name instead of class.flag_name
  """
  ...

def show_flag_values(value: int) -> list[int]:
  """
  Return a list of all power-of-two integers contained in a flag *value*.
  """
  ...

def bin(num: SupportsIndex, max_bits: int | None=None) -> str:
  """
  Like built-in bin(), except negative values are represented in twos-complement, and the leading bit always indicates sign (0=positive, 1=negative).
  """
  ...

class IntFlag(int, ReprEnum, Flag):
  """
  Support for integer-based Flags
  """

class IntFlag(int, ReprEnum, Flag):
  """
  Support for integer-based Flags
  """

class IntFlag(int, Flag):
  """
  Support for integer-based Flags
  """

class auto:
  """
  Instances are replaced with an appropriate value in Enum class suites.
  """

  def value(self) -> Any:
    """
    The value given to the `Enum` member.
    """
    ...

def pickle_by_global_name(self: Enum, proto: int) -> str:
  """
  Returns `self.name`.
  """
  ...

def pickle_by_enum_name(self: _EnumMemberT, proto: int) -> tuple[Callable[..., Any], tuple[type[_EnumMemberT], str]]:
  """
  Pickle by enum name for `enum`. Call `enum.pickle_by_enum_name(proto)`.
  """
  ...
