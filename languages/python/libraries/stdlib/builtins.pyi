class object:
  """
  The base class of the class hierarchy.
  """

class staticmethod:
  """
  Convert a function to be a static method.
  """

class classmethod:
  """
  Convert a function to be a class method.
  """

class type:
  """
  With one argument, return the type of an *object*. The return value is a type object and generally the same object as returned by `object.__class__`.
  """

  def mro(self) -> list[type]:
    """
    Return a type's method resolution order.
    """
    ...

class super:
  """
  Return a proxy object that delegates method calls to a parent or sibling class of *type*. This is useful for accessing inherited methods that have been overridden in a class.
  """

class int:
  """
  Convert a number or string to an integer, or return 0 if no arguments are given. If x is a number, return x.__int__(). For floating-point numbers, this truncates towards zero.
  """

  def as_integer_ratio(self) -> tuple[int, Literal[1]]:
    """
    Return a pair of integers, whose ratio is equal to the original int.
    """
    ...

  real: int
  """
  the real part of a complex number
  """

  imag: Literal[0]
  """
  the imaginary part of a complex number
  """

  numerator: int
  """
  the numerator of a rational number in lowest terms
  """

  denominator: Literal[1]
  """
  the denominator of a rational number in lowest terms
  """

  def conjugate(self) -> int:
    """
    Returns self, the complex conjugate of any int.
    """
    ...

  def bit_length(self) -> int:
    """
    Number of bits necessary to represent self in binary.
    """
    ...

  def bit_count(self) -> int:
    """
    Number of ones in the binary representation of the absolute value of self.
    """
    ...

  def to_bytes(self, length: SupportsIndex=1, byteorder: Literal['little', 'big']='big', *, signed: bool=False) -> bytes:
    """
    Return an array of bytes representing an integer.
    """
    ...

  def from_bytes(self, bytes: Iterable[SupportsIndex] | SupportsBytes | ReadableBuffer, byteorder: Literal['little', 'big']='big', *, signed: bool=False) -> int:
    """
    Return the integer represented by the given array of bytes.
    """
    ...

  def to_bytes(self, length: SupportsIndex, byteorder: Literal['little', 'big'], *, signed: bool=False) -> bytes:
    """
    Return an array of bytes representing an integer.
    """
    ...

  def from_bytes(self, bytes: Iterable[SupportsIndex] | SupportsBytes | ReadableBuffer, byteorder: Literal['little', 'big'], *, signed: bool=False) -> int:
    """
    Return the integer represented by the given array of bytes.
    """
    ...

  def is_integer(self) -> Literal[True]:
    """
    Returns True. Exists for duck type compatibility with float.is_integer.
    """
    ...

class float:
  """
  Convert a string or number to a floating-point number, if possible.
  """

  def as_integer_ratio(self) -> tuple[int, int]:
    """
    Return a pair of integers, whose ratio is exactly equal to the original float.
    """
    ...

  def hex(self) -> str:
    """
    Return a hexadecimal representation of a floating-point number.
    """
    ...

  def is_integer(self) -> bool:
    """
    Return True if the float is an integer.
    """
    ...

  def fromhex(self, string: str, /) -> float:
    """
    Create a floating-point number from a hexadecimal string.
    """
    ...

  real: float
  """
  the real part of a complex number
  """

  imag: float
  """
  the imaginary part of a complex number
  """

  def conjugate(self) -> float:
    """
    Return self, the complex conjugate of any float.
    """
    ...

  def from_number(self, number: float | SupportsIndex | SupportsFloat, /) -> float:
    """
    Convert real number to a floating-point number.
    """
    ...

class complex:
  """
  Create a complex number from a string or numbers.
  """

  real: float
  """
  the real part of a complex number
  """

  imag: float
  """
  the imaginary part of a complex number
  """

  def conjugate(self) -> complex:
    """
    Return the complex conjugate of its argument. (3-4j).conjugate() == 3+4j.
    """
    ...

  def from_number(self, number: complex | SupportsComplex | SupportsFloat | SupportsIndex, /) -> complex:
    """
    Convert number to a complex floating-point number.
    """
    ...

class str:
  """
  Create a new string object from the given object. If encoding or errors is specified, then the object must expose a data buffer that will be decoded using the given encoding and error handler. Otherwise, returns the result of object.__str__() (if defined) or repr(object). encoding defaults to 'utf-8'. errors defaults to 'strict'.
  """

  def capitalize(self) -> LiteralString:
    """
    Return a capitalized version of the string.
    """
    ...

  def capitalize(self) -> str:
    """
    Return a capitalized version of the string.
    """
    ...

  def casefold(self) -> LiteralString:
    """
    Return a version of the string suitable for caseless comparisons.
    """
    ...

  def casefold(self) -> str:
    """
    Return a version of the string suitable for caseless comparisons.
    """
    ...

  def center(self, width: SupportsIndex, fillchar: LiteralString=' ', /) -> LiteralString:
    """
    Return a centered string of length width.
    """
    ...

  def center(self, width: SupportsIndex, fillchar: str=' ', /) -> str:
    """
    Return a centered string of length width.
    """
    ...

  def count(self, sub: str, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the number of non-overlapping occurrences of substring sub in string S[start:end].
    """
    ...

  def encode(self, encoding: str='utf-8', errors: str='strict') -> bytes:
    """
    Encode the string using the codec registered for encoding.
    """
    ...

  def endswith(self, suffix: str | tuple[str, ...], start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> bool:
    """
    Return True if the string ends with the specified suffix, False otherwise.
    """
    ...

  def expandtabs(self, tabsize: SupportsIndex=8) -> LiteralString:
    """
    Return a copy where all tab characters are expanded using spaces.
    """
    ...

  def expandtabs(self, tabsize: SupportsIndex=8) -> str:
    """
    Return a copy where all tab characters are expanded using spaces.
    """
    ...

  def find(self, sub: str, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the lowest index in S where substring sub is found, such that sub is contained within S[start:end].
    """
    ...

  def format(self, *args: LiteralString, **kwargs: LiteralString) -> LiteralString:
    """
    Return a formatted version of the string, using substitutions from args and kwargs. The substitutions are identified by braces ('{' and '}').
    """
    ...

  def format(self, *args: object, **kwargs: object) -> str:
    """
    Return a formatted version of the string, using substitutions from args and kwargs. The substitutions are identified by braces ('{' and '}').
    """
    ...

  def format_map(self, mapping: _FormatMapMapping, /) -> str:
    """
    Return a formatted version of the string, using substitutions from mapping. The substitutions are identified by braces ('{' and '}').
    """
    ...

  def index(self, sub: str, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the lowest index in S where substring sub is found, such that sub is contained within S[start:end].
    """
    ...

  def isalnum(self) -> bool:
    """
    Return True if the string is an alpha-numeric string, False otherwise.
    """
    ...

  def isalpha(self) -> bool:
    """
    Return True if the string is an alphabetic string, False otherwise.
    """
    ...

  def isascii(self) -> bool:
    """
    Return True if all characters in the string are ASCII, False otherwise.
    """
    ...

  def isdecimal(self) -> bool:
    """
    Return True if the string is a decimal string, False otherwise.
    """
    ...

  def isdigit(self) -> bool:
    """
    Return True if the string is a digit string, False otherwise.
    """
    ...

  def isidentifier(self) -> bool:
    """
    Return True if the string is a valid Python identifier, False otherwise.
    """
    ...

  def islower(self) -> bool:
    """
    Return True if the string is a lowercase string, False otherwise.
    """
    ...

  def isnumeric(self) -> bool:
    """
    Return True if the string is a numeric string, False otherwise.
    """
    ...

  def isprintable(self) -> bool:
    """
    Return True if all characters in the string are printable, False otherwise.
    """
    ...

  def isspace(self) -> bool:
    """
    Return True if the string is a whitespace string, False otherwise.
    """
    ...

  def istitle(self) -> bool:
    """
    Return True if the string is a title-cased string, False otherwise.
    """
    ...

  def isupper(self) -> bool:
    """
    Return True if the string is an uppercase string, False otherwise.
    """
    ...

  def join(self, iterable: Iterable[LiteralString], /) -> LiteralString:
    """
    Concatenate any number of strings.
    """
    ...

  def join(self, iterable: Iterable[str], /) -> str:
    """
    Concatenate any number of strings.
    """
    ...

  def ljust(self, width: SupportsIndex, fillchar: LiteralString=' ', /) -> LiteralString:
    """
    Return a left-justified string of length width.
    """
    ...

  def ljust(self, width: SupportsIndex, fillchar: str=' ', /) -> str:
    """
    Return a left-justified string of length width.
    """
    ...

  def lower(self) -> LiteralString:
    """
    Return a copy of the string converted to lowercase.
    """
    ...

  def lower(self) -> str:
    """
    Return a copy of the string converted to lowercase.
    """
    ...

  def lstrip(self, chars: LiteralString | None=None, /) -> LiteralString:
    """
    Return a copy of the string with leading whitespace removed.
    """
    ...

  def lstrip(self, chars: str | None=None, /) -> str:
    """
    Return a copy of the string with leading whitespace removed.
    """
    ...

  def partition(self, sep: LiteralString, /) -> tuple[LiteralString, LiteralString, LiteralString]:
    """
    Partition the string into three parts using the given separator.
    """
    ...

  def partition(self, sep: str, /) -> tuple[str, str, str]:
    """
    Partition the string into three parts using the given separator.
    """
    ...

  def replace(self, old: LiteralString, new: LiteralString, /, count: SupportsIndex=-1) -> LiteralString:
    """
    Return a copy with all occurrences of substring old replaced by new.
    """
    ...

  def replace(self, old: str, new: str, /, count: SupportsIndex=-1) -> str:
    """
    Return a copy with all occurrences of substring old replaced by new.
    """
    ...

  def replace(self, old: LiteralString, new: LiteralString, count: SupportsIndex=-1, /) -> LiteralString:
    """
    Return a copy with all occurrences of substring old replaced by new.
    """
    ...

  def replace(self, old: str, new: str, count: SupportsIndex=-1, /) -> str:
    """
    Return a copy with all occurrences of substring old replaced by new.
    """
    ...

  def removeprefix(self, prefix: LiteralString, /) -> LiteralString:
    """
    Return a str with the given prefix string removed if present.
    """
    ...

  def removeprefix(self, prefix: str, /) -> str:
    """
    Return a str with the given prefix string removed if present.
    """
    ...

  def removesuffix(self, suffix: LiteralString, /) -> LiteralString:
    """
    Return a str with the given suffix string removed if present.
    """
    ...

  def removesuffix(self, suffix: str, /) -> str:
    """
    Return a str with the given suffix string removed if present.
    """
    ...

  def rfind(self, sub: str, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the highest index in S where substring sub is found, such that sub is contained within S[start:end].
    """
    ...

  def rindex(self, sub: str, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the highest index in S where substring sub is found, such that sub is contained within S[start:end].
    """
    ...

  def rjust(self, width: SupportsIndex, fillchar: LiteralString=' ', /) -> LiteralString:
    """
    Return a right-justified string of length width.
    """
    ...

  def rjust(self, width: SupportsIndex, fillchar: str=' ', /) -> str:
    """
    Return a right-justified string of length width.
    """
    ...

  def rpartition(self, sep: LiteralString, /) -> tuple[LiteralString, LiteralString, LiteralString]:
    """
    Partition the string into three parts using the given separator.
    """
    ...

  def rpartition(self, sep: str, /) -> tuple[str, str, str]:
    """
    Partition the string into three parts using the given separator.
    """
    ...

  def rsplit(self, sep: LiteralString | None=None, maxsplit: SupportsIndex=-1) -> list[LiteralString]:
    """
    Return a list of the substrings in the string, using sep as the separator string.
    """
    ...

  def rsplit(self, sep: str | None=None, maxsplit: SupportsIndex=-1) -> list[str]:
    """
    Return a list of the substrings in the string, using sep as the separator string.
    """
    ...

  def rstrip(self, chars: LiteralString | None=None, /) -> LiteralString:
    """
    Return a copy of the string with trailing whitespace removed.
    """
    ...

  def rstrip(self, chars: str | None=None, /) -> str:
    """
    Return a copy of the string with trailing whitespace removed.
    """
    ...

  def split(self, sep: LiteralString | None=None, maxsplit: SupportsIndex=-1) -> list[LiteralString]:
    """
    Return a list of the substrings in the string, using sep as the separator string.
    """
    ...

  def split(self, sep: str | None=None, maxsplit: SupportsIndex=-1) -> list[str]:
    """
    Return a list of the substrings in the string, using sep as the separator string.
    """
    ...

  def splitlines(self, keepends: bool=False) -> list[LiteralString]:
    """
    Return a list of the lines in the string, breaking at line boundaries.
    """
    ...

  def splitlines(self, keepends: bool=False) -> list[str]:
    """
    Return a list of the lines in the string, breaking at line boundaries.
    """
    ...

  def startswith(self, prefix: str | tuple[str, ...], start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> bool:
    """
    Return True if the string starts with the specified prefix, False otherwise.
    """
    ...

  def strip(self, chars: LiteralString | None=None, /) -> LiteralString:
    """
    Return a copy of the string with leading and trailing whitespace removed.
    """
    ...

  def strip(self, chars: str | None=None, /) -> str:
    """
    Return a copy of the string with leading and trailing whitespace removed.
    """
    ...

  def swapcase(self) -> LiteralString:
    """
    Convert uppercase characters to lowercase and lowercase characters to uppercase.
    """
    ...

  def swapcase(self) -> str:
    """
    Convert uppercase characters to lowercase and lowercase characters to uppercase.
    """
    ...

  def title(self) -> LiteralString:
    """
    Return a version of the string where each word is titlecased.
    """
    ...

  def title(self) -> str:
    """
    Return a version of the string where each word is titlecased.
    """
    ...

  def translate(self, table: _TranslateTable, /) -> str:
    """
    Replace each character in the string using the given translation table.
    """
    ...

  def upper(self) -> LiteralString:
    """
    Return a copy of the string converted to uppercase.
    """
    ...

  def upper(self) -> str:
    """
    Return a copy of the string converted to uppercase.
    """
    ...

  def zfill(self, width: SupportsIndex, /) -> LiteralString:
    """
    Pad a numeric string with zeros on the left, to fill a field of the given width.
    """
    ...

  def zfill(self, width: SupportsIndex, /) -> str:
    """
    Pad a numeric string with zeros on the left, to fill a field of the given width.
    """
    ...

  def maketrans(self, x: dict[int, _T] | dict[str, _T] | dict[str | int, _T] | frozendict[int, _T] | frozendict[str, _T] | frozendict[str | int, _T], /) -> dict[int, _T]:
    """
    Return a translation table usable for str.translate().
    """
    ...

  def maketrans(self, x: dict[int, _T] | dict[str, _T] | dict[str | int, _T], /) -> dict[int, _T]:
    """
    Return a translation table usable for str.translate().
    """
    ...

  def maketrans(self, x: str, y: str, /) -> dict[int, int]:
    """
    Return a translation table usable for str.translate().
    """
    ...

  def maketrans(self, x: str, y: str, z: str, /) -> dict[int, int | None]:
    """
    Return a translation table usable for str.translate().
    """
    ...

class bytes:
  """
  Construct an immutable array of bytes from: - an iterable yielding integers in range(256) - a text string encoded using the specified encoding - any object implementing the buffer API. - an integer
  """

  def capitalize(self) -> bytes:
    """
    Return a copy of B with only its first character capitalized (ASCII) and the rest lower-cased.
    """
    ...

  def center(self, width: SupportsIndex, fillchar: bytes=b' ', /) -> bytes:
    """
    Return a centered string of length width.
    """
    ...

  def count(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the number of non-overlapping occurrences of subsection 'sub' in bytes B[start:end].
    """
    ...

  def decode(self, encoding: str='utf-8', errors: str='strict') -> str:
    """
    Decode the bytes using the codec registered for encoding.
    """
    ...

  def endswith(self, suffix: ReadableBuffer | tuple[ReadableBuffer, ...], start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> bool:
    """
    Return True if the bytes ends with the specified suffix, False otherwise.
    """
    ...

  def expandtabs(self, tabsize: SupportsIndex=8) -> bytes:
    """
    Return a copy where all tab characters are expanded using spaces.
    """
    ...

  def find(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the lowest index in B where subsection 'sub' is found, such that 'sub' is contained within B[start,end].
    """
    ...

  def hex(self, sep: str | bytes=..., bytes_per_sep: SupportsIndex=1) -> str:
    """
    Create a string of hexadecimal numbers from a bytes object.
    """
    ...

  def index(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the lowest index in B where subsection 'sub' is found, such that 'sub' is contained within B[start,end].
    """
    ...

  def isalnum(self) -> bool:
    """
    Return True if all characters in B are alphanumeric and there is at least one character in B, False otherwise.
    """
    ...

  def isalpha(self) -> bool:
    """
    Return True if all characters in B are alphabetic and there is at least one character in B, False otherwise.
    """
    ...

  def isascii(self) -> bool:
    """
    Return True if B is empty or all characters in B are ASCII, False otherwise.
    """
    ...

  def isdigit(self) -> bool:
    """
    Return True if all characters in B are digits and there is at least one character in B, False otherwise.
    """
    ...

  def islower(self) -> bool:
    """
    Return True if all cased characters in B are lowercase and there is at least one cased character in B, False otherwise.
    """
    ...

  def isspace(self) -> bool:
    """
    Return True if all characters in B are whitespace and there is at least one character in B, False otherwise.
    """
    ...

  def istitle(self) -> bool:
    """
    Return True if B is a titlecased string and there is at least one character in B, i.e. uppercase characters may only follow uncased characters and lowercase characters only cased ones. Return False otherwise.
    """
    ...

  def isupper(self) -> bool:
    """
    Return True if all cased characters in B are uppercase and there is at least one cased character in B, False otherwise.
    """
    ...

  def join(self, iterable_of_bytes: Iterable[ReadableBuffer], /) -> bytes:
    """
    Concatenate any number of bytes objects.
    """
    ...

  def ljust(self, width: SupportsIndex, fillchar: bytes | bytearray=b' ', /) -> bytes:
    """
    Return a left-justified string of length width.
    """
    ...

  def lower(self) -> bytes:
    """
    Return a copy of B with all ASCII characters converted to lowercase.
    """
    ...

  def lstrip(self, bytes: ReadableBuffer | None=None, /) -> bytes:
    """
    Strip leading bytes contained in the argument.
    """
    ...

  def partition(self, sep: ReadableBuffer, /) -> tuple[bytes, bytes, bytes]:
    """
    Partition the bytes into three parts using the given separator.
    """
    ...

  def replace(self, old: ReadableBuffer, new: ReadableBuffer, /, count: SupportsIndex=-1) -> bytes:
    """
    Return a copy with all occurrences of substring old replaced by new.
    """
    ...

  def replace(self, old: ReadableBuffer, new: ReadableBuffer, count: SupportsIndex=-1, /) -> bytes:
    """
    Return a copy with all occurrences of substring old replaced by new.
    """
    ...

  def removeprefix(self, prefix: ReadableBuffer, /) -> bytes:
    """
    Return a bytes object with the given prefix string removed if present.
    """
    ...

  def removesuffix(self, suffix: ReadableBuffer, /) -> bytes:
    """
    Return a bytes object with the given suffix string removed if present.
    """
    ...

  def rfind(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the highest index in B where subsection 'sub' is found, such that 'sub' is contained within B[start,end].
    """
    ...

  def rindex(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the highest index in B where subsection 'sub' is found, such that 'sub' is contained within B[start,end].
    """
    ...

  def rjust(self, width: SupportsIndex, fillchar: bytes | bytearray=b' ', /) -> bytes:
    """
    Return a right-justified string of length width.
    """
    ...

  def rpartition(self, sep: ReadableBuffer, /) -> tuple[bytes, bytes, bytes]:
    """
    Partition the bytes into three parts using the given separator.
    """
    ...

  def rsplit(self, sep: ReadableBuffer | None=None, maxsplit: SupportsIndex=-1) -> list[bytes]:
    """
    Return a list of the sections in the bytes, using sep as the delimiter.
    """
    ...

  def rstrip(self, bytes: ReadableBuffer | None=None, /) -> bytes:
    """
    Strip trailing bytes contained in the argument.
    """
    ...

  def split(self, sep: ReadableBuffer | None=None, maxsplit: SupportsIndex=-1) -> list[bytes]:
    """
    Return a list of the sections in the bytes, using sep as the delimiter.
    """
    ...

  def splitlines(self, keepends: bool=False) -> list[bytes]:
    """
    Return a list of the lines in the bytes, breaking at line boundaries.
    """
    ...

  def startswith(self, prefix: ReadableBuffer | tuple[ReadableBuffer, ...], start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> bool:
    """
    Return True if the bytes starts with the specified prefix, False otherwise.
    """
    ...

  def strip(self, bytes: ReadableBuffer | None=None, /) -> bytes:
    """
    Strip leading and trailing bytes contained in the argument.
    """
    ...

  def swapcase(self) -> bytes:
    """
    Return a copy of B with uppercase ASCII characters converted to lowercase ASCII and vice versa.
    """
    ...

  def title(self) -> bytes:
    """
    Return a titlecased version of B, i.e. ASCII words start with uppercase characters, all remaining cased characters have lowercase.
    """
    ...

  def translate(self, table: ReadableBuffer | None, /, delete: ReadableBuffer=b'') -> bytes:
    """
    Return a copy with each character mapped by the given translation table.
    """
    ...

  def upper(self) -> bytes:
    """
    Return a copy of B with all ASCII characters converted to uppercase.
    """
    ...

  def zfill(self, width: SupportsIndex, /) -> bytes:
    """
    Pad a numeric string with zeros on the left, to fill a field of the given width.
    """
    ...

  def fromhex(self, string: str | ReadableBuffer, /) -> bytes:
    """
    Create a bytes object from a string of hexadecimal numbers.
    """
    ...

  def fromhex(self, string: str, /) -> bytes:
    """
    Create a bytes object from a string of hexadecimal numbers.
    """
    ...

  def maketrans(self, frm: ReadableBuffer, to: ReadableBuffer, /) -> bytes:
    """
    Return a translation table usable for the bytes or bytearray translate method.
    """
    ...

class bytearray:
  """
  Construct a mutable bytearray object from: - an iterable yielding integers in range(256) - a text string encoded using the specified encoding - a bytes or a buffer object - any object implementing the buffer API. - an integer
  """

  def append(self, item: SupportsIndex, /) -> None:
    """
    Append a single item to the end of the bytearray.
    """
    ...

  def capitalize(self) -> bytearray:
    """
    Return a copy of B with only its first character capitalized (ASCII) and the rest lower-cased.
    """
    ...

  def center(self, width: SupportsIndex, fillchar: bytes=b' ', /) -> bytearray:
    """
    Return a centered string of length width.
    """
    ...

  def count(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the number of non-overlapping occurrences of subsection 'sub' in bytes B[start:end].
    """
    ...

  def copy(self) -> bytearray:
    """
    Return a copy of B.
    """
    ...

  def decode(self, encoding: str='utf-8', errors: str='strict') -> str:
    """
    Decode the bytearray using the codec registered for encoding.
    """
    ...

  def endswith(self, suffix: ReadableBuffer | tuple[ReadableBuffer, ...], start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> bool:
    """
    Return True if the bytearray ends with the specified suffix, False otherwise.
    """
    ...

  def expandtabs(self, tabsize: SupportsIndex=8) -> bytearray:
    """
    Return a copy where all tab characters are expanded using spaces.
    """
    ...

  def extend(self, iterable_of_ints: Iterable[SupportsIndex], /) -> None:
    """
    Append all the items from the iterator or sequence to the end of the bytearray.
    """
    ...

  def find(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the lowest index in B where subsection 'sub' is found, such that 'sub' is contained within B[start:end].
    """
    ...

  def hex(self, sep: str | bytes=..., bytes_per_sep: SupportsIndex=1) -> str:
    """
    Create a string of hexadecimal numbers from a bytearray object.
    """
    ...

  def index(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the lowest index in B where subsection 'sub' is found, such that 'sub' is contained within B[start:end].
    """
    ...

  def insert(self, index: SupportsIndex, item: SupportsIndex, /) -> None:
    """
    Insert a single item into the bytearray before the given index.
    """
    ...

  def isalnum(self) -> bool:
    """
    Return True if all characters in B are alphanumeric and there is at least one character in B, False otherwise.
    """
    ...

  def isalpha(self) -> bool:
    """
    Return True if all characters in B are alphabetic and there is at least one character in B, False otherwise.
    """
    ...

  def isascii(self) -> bool:
    """
    Return True if B is empty or all characters in B are ASCII, False otherwise.
    """
    ...

  def isdigit(self) -> bool:
    """
    Return True if all characters in B are digits and there is at least one character in B, False otherwise.
    """
    ...

  def islower(self) -> bool:
    """
    Return True if all cased characters in B are lowercase and there is at least one cased character in B, False otherwise.
    """
    ...

  def isspace(self) -> bool:
    """
    Return True if all characters in B are whitespace and there is at least one character in B, False otherwise.
    """
    ...

  def istitle(self) -> bool:
    """
    Return True if B is a titlecased string and there is at least one character in B, i.e. uppercase characters may only follow uncased characters and lowercase characters only cased ones. Return False otherwise.
    """
    ...

  def isupper(self) -> bool:
    """
    Return True if all cased characters in B are uppercase and there is at least one cased character in B, False otherwise.
    """
    ...

  def join(self, iterable_of_bytes: Iterable[ReadableBuffer], /) -> bytearray:
    """
    Concatenate any number of bytes/bytearray objects.
    """
    ...

  def ljust(self, width: SupportsIndex, fillchar: bytes | bytearray=b' ', /) -> bytearray:
    """
    Return a left-justified string of length width.
    """
    ...

  def lower(self) -> bytearray:
    """
    Return a copy of B with all ASCII characters converted to lowercase.
    """
    ...

  def lstrip(self, bytes: ReadableBuffer | None=None, /) -> bytearray:
    """
    Strip leading bytes contained in the argument.
    """
    ...

  def partition(self, sep: ReadableBuffer, /) -> tuple[bytearray, bytearray, bytearray]:
    """
    Partition the bytearray into three parts using the given separator.
    """
    ...

  def pop(self, index: int=-1, /) -> int:
    """
    Remove and return a single item from B.
    """
    ...

  def remove(self, value: int, /) -> None:
    """
    Remove the first occurrence of a value in the bytearray.
    """
    ...

  def removeprefix(self, prefix: ReadableBuffer, /) -> bytearray:
    """
    Return a bytearray with the given prefix string removed if present.
    """
    ...

  def removesuffix(self, suffix: ReadableBuffer, /) -> bytearray:
    """
    Return a bytearray with the given suffix string removed if present.
    """
    ...

  def replace(self, old: ReadableBuffer, new: ReadableBuffer, /, count: SupportsIndex=-1) -> bytearray:
    """
    Return a copy with all occurrences of substring old replaced by new.
    """
    ...

  def replace(self, old: ReadableBuffer, new: ReadableBuffer, count: SupportsIndex=-1, /) -> bytearray:
    """
    Return a copy with all occurrences of substring old replaced by new.
    """
    ...

  def rfind(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the highest index in B where subsection 'sub' is found, such that 'sub' is contained within B[start:end].
    """
    ...

  def rindex(self, sub: ReadableBuffer | SupportsIndex, start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> int:
    """
    Return the highest index in B where subsection 'sub' is found, such that 'sub' is contained within B[start:end].
    """
    ...

  def rjust(self, width: SupportsIndex, fillchar: bytes | bytearray=b' ', /) -> bytearray:
    """
    Return a right-justified string of length width.
    """
    ...

  def rpartition(self, sep: ReadableBuffer, /) -> tuple[bytearray, bytearray, bytearray]:
    """
    Partition the bytearray into three parts using the given separator.
    """
    ...

  def rsplit(self, sep: ReadableBuffer | None=None, maxsplit: SupportsIndex=-1) -> list[bytearray]:
    """
    Return a list of the sections in the bytearray, using sep as the delimiter.
    """
    ...

  def rstrip(self, bytes: ReadableBuffer | None=None, /) -> bytearray:
    """
    Strip trailing bytes contained in the argument.
    """
    ...

  def split(self, sep: ReadableBuffer | None=None, maxsplit: SupportsIndex=-1) -> list[bytearray]:
    """
    Return a list of the sections in the bytearray, using sep as the delimiter.
    """
    ...

  def splitlines(self, keepends: bool=False) -> list[bytearray]:
    """
    Return a list of the lines in the bytearray, breaking at line boundaries.
    """
    ...

  def startswith(self, prefix: ReadableBuffer | tuple[ReadableBuffer, ...], start: SupportsIndex | None=None, end: SupportsIndex | None=None, /) -> bool:
    """
    Return True if the bytearray starts with the specified prefix, False otherwise.
    """
    ...

  def strip(self, bytes: ReadableBuffer | None=None, /) -> bytearray:
    """
    Strip leading and trailing bytes contained in the argument.
    """
    ...

  def swapcase(self) -> bytearray:
    """
    Return a copy of B with uppercase ASCII characters converted to lowercase ASCII and vice versa.
    """
    ...

  def title(self) -> bytearray:
    """
    Return a titlecased version of B, i.e. ASCII words start with uppercase characters, all remaining cased characters have lowercase.
    """
    ...

  def translate(self, table: ReadableBuffer | None, /, delete: bytes=b'') -> bytearray:
    """
    Return a copy with each character mapped by the given translation table.
    """
    ...

  def take_bytes(self, n: int | None=None, /) -> bytes:
    """
    Take bytes using `bytearray`. The result is returned as `bytes`.
    """
    ...

  def upper(self) -> bytearray:
    """
    Return a copy of B with all ASCII characters converted to uppercase.
    """
    ...

  def zfill(self, width: SupportsIndex, /) -> bytearray:
    """
    Pad a numeric string with zeros on the left, to fill a field of the given width.
    """
    ...

  def fromhex(self, string: str | ReadableBuffer, /) -> bytearray:
    """
    Create a bytearray object from a string of hexadecimal numbers.
    """
    ...

  def fromhex(self, string: str, /) -> bytearray:
    """
    Create a bytearray object from a string of hexadecimal numbers.
    """
    ...

  def maketrans(self, frm: ReadableBuffer, to: ReadableBuffer, /) -> bytes:
    """
    Return a translation table usable for the bytes or bytearray translate method.
    """
    ...

  def resize(self, size: int, /) -> None:
    """
    Resize the internal buffer of bytearray to len.
    """
    ...

class memoryview:
  """
  Create a new memoryview object which references the given object.
  """

  format: str
  """
  A string containing the format (in struct module style) for each element in the view.
  """

  itemsize: int
  """
  The size in bytes of each element of the memoryview.
  """

  shape: tuple[int, ...] | None
  """
  A tuple of ndim integers giving the shape of the memory as an N-dimensional array.
  """

  strides: tuple[int, ...] | None
  """
  A tuple of ndim integers giving the size in bytes to access each element for each dimension of the array.
  """

  suboffsets: tuple[int, ...] | None
  """
  A tuple of integers used internally for PIL-style arrays.
  """

  readonly: bool
  """
  A bool indicating whether the memory is read only.
  """

  ndim: int
  """
  An integer indicating how many dimensions of a multi-dimensional array the memory represents.
  """

  obj: ReadableBuffer
  """
  The underlying object of the memoryview.
  """

  c_contiguous: bool
  """
  A bool indicating whether the memory is C contiguous.
  """

  f_contiguous: bool
  """
  A bool indicating whether the memory is Fortran contiguous.
  """

  contiguous: bool
  """
  A bool indicating whether the memory is contiguous.
  """

  nbytes: int
  """
  The amount of space in bytes that the array would use in a contiguous representation.
  """

  def cast(self, format: Literal['c', '@c'], shape: list[int] | tuple[int, ...]=...) -> memoryview[bytes]:
    """
    Cast a memoryview to a new format or shape.
    """
    ...

  def cast(self, format: Literal['f', '@f', 'd', '@d'], shape: list[int] | tuple[int, ...]=...) -> memoryview[float]:
    """
    Cast a memoryview to a new format or shape.
    """
    ...

  def cast(self, format: Literal['?'], shape: list[int] | tuple[int, ...]=...) -> memoryview[bool]:
    """
    Cast a memoryview to a new format or shape.
    """
    ...

  def cast(self, format: _IntegerFormats, shape: list[int] | tuple[int, ...]=...) -> memoryview:
    """
    Cast a memoryview to a new format or shape.
    """
    ...

  def tobytes(self, order: Literal['C', 'F', 'A'] | None='C') -> bytes:
    """
    Return the data in the buffer as a byte string.
    """
    ...

  def tolist(self) -> list[int]:
    """
    Return the data in the buffer as a list of elements.
    """
    ...

  def toreadonly(self) -> memoryview:
    """
    Return a readonly version of the memoryview.
    """
    ...

  def release(self) -> None:
    """
    Release the underlying buffer exposed by the memoryview object.
    """
    ...

  def hex(self, sep: str | bytes=..., bytes_per_sep: SupportsIndex=1) -> str:
    """
    Return the data in the buffer as a str of hexadecimal numbers.
    """
    ...

  def index(self, value: object, start: SupportsIndex=0, stop: SupportsIndex=sys.maxsize, /) -> int:
    """
    Return the index of the first occurrence of a value.
    """
    ...

  def count(self, value: object, /) -> int:
    """
    Count the number of occurrences of a value.
    """
    ...

  index: ClassVar[None]
  """
  Read `value.index` on a `memoryview` instance. Handle `None` before using the value.
  """

  count: ClassVar[None]
  """
  Read `value.count` on a `memoryview` instance. Handle `None` before using the value.
  """

class bool(int):
  """
  Returns True when the argument is true, False otherwise. The builtins True and False are the only two instances of the class bool. The class bool is a subclass of the class int, and cannot be subclassed.
  """

class slice:
  """
  Create a slice object.
  """

  start: _StartT_co
  """
  Start exposed by `slice`. Read it from the instance as `obj.start`.
  """

  step: _StepT_co
  """
  The value of the *step* parameter (or `1` if the parameter was not supplied)
  """

  stop: _StopT_co
  """
  Stop exposed by `slice`. Read it from the instance as `obj.stop`.
  """

  def indices(self, len: SupportsIndex, /) -> tuple[int, int, int]:
    """
    Assuming a sequence of length len, calculate the start and stop indices, and the stride length of the extended slice described by S. Out of bounds indices are clipped in a manner consistent with the handling of normal slices.
    """
    ...

class tuple:
  """
  Built-in immutable sequence.
  """

  def count(self, value: Any, /) -> int:
    """
    Return number of occurrences of value.
    """
    ...

  def index(self, value: Any, start: SupportsIndex=0, stop: SupportsIndex=sys.maxsize, /) -> int:
    """
    Return first index of value.
    """
    ...

class function:
  """
  Represents function in `builtins`. Refer to it as `builtins.function` in annotations and type checks.
  """

class list:
  """
  Built-in mutable sequence.
  """

  def copy(self) -> list[_T]:
    """
    Return a shallow copy of the list.
    """
    ...

  def append(self, object: _T, /) -> None:
    """
    Append object to the end of the list.
    """
    ...

  def extend(self, iterable: Iterable[_T], /) -> None:
    """
    Extend list by appending elements from the iterable.
    """
    ...

  def pop(self, index: SupportsIndex=-1, /) -> _T:
    """
    Remove and return item at index (default last).
    """
    ...

  def index(self, value: _T, start: SupportsIndex=0, stop: SupportsIndex=sys.maxsize, /) -> int:
    """
    Return first index of value.
    """
    ...

  def count(self, value: _T, /) -> int:
    """
    Return number of occurrences of value.
    """
    ...

  def insert(self, index: SupportsIndex, object: _T, /) -> None:
    """
    Insert object before index.
    """
    ...

  def remove(self, value: _T, /) -> None:
    """
    Remove first occurrence of value.
    """
    ...

  def sort(self, *, key: None=None, reverse: bool=False) -> None:
    """
    Sort the list in ascending order and return None.
    """
    ...

  def sort(self, *, key: Callable[[_T], SupportsRichComparison], reverse: bool=False) -> None:
    """
    Sort the list in ascending order and return None.
    """
    ...

class dict:
  """
  Return a new dictionary initialized from an optional positional argument and a possibly empty set of keyword arguments.
  """

  def copy(self) -> dict[_KT, _VT]:
    """
    Return a shallow copy of the dict.
    """
    ...

  def keys(self) -> dict_keys[_KT, _VT]:
    """
    Return a set-like object providing a view on the dict's keys.
    """
    ...

  def values(self) -> dict_values[_KT, _VT]:
    """
    Return an object providing a view on the dict's values.
    """
    ...

  def items(self) -> dict_items[_KT, _VT]:
    """
    Return a set-like object providing a view on the dict's items.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: None=None, /) -> dict[_T, Any | None]:
    """
    Create a new dictionary with keys from iterable and values set to value.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: _S, /) -> dict[_T, _S]:
    """
    Create a new dictionary with keys from iterable and values set to value.
    """
    ...

  def get(self, key: _KT, default: None=None, /) -> _VT | None:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def get(self, key: _KT, default: _VT, /) -> _VT:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def get(self, key: _KT, default: _T, /) -> _VT | _T:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def pop(self, key: _KT, /) -> _VT:
    """
    If the key is not found, return the default if given; otherwise, raise a KeyError.
    """
    ...

  def pop(self, key: _KT, default: _VT, /) -> _VT:
    """
    If the key is not found, return the default if given; otherwise, raise a KeyError.
    """
    ...

  def pop(self, key: _KT, default: _T, /) -> _VT | _T:
    """
    If the key is not found, return the default if given; otherwise, raise a KeyError.
    """
    ...

class frozendict:
  """
  Represents frozendict in `builtins`. Pass to `str.maketrans()` and `eval()`.
  """

  def copy(self) -> frozendict[_KT, _VT]:
    """
    Return a shallow copy of the dict.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: None=None, /) -> frozendict[_T, Any | None]:
    """
    Create a new dictionary with keys from iterable and values set to value.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: _S, /) -> frozendict[_T, _S]:
    """
    Create a new dictionary with keys from iterable and values set to value.
    """
    ...

  def get(self, key: _KT, default: None=None, /) -> _VT | None:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def get(self, key: _KT, default: _VT, /) -> _VT:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def get(self, key: _KT, default: _T, /) -> _VT | _T:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def keys(self) -> dict_keys[_KT, _VT]:
    """
    Return a set-like object providing a view on the dict's keys.
    """
    ...

  def values(self) -> dict_values[_KT, _VT]:
    """
    Return an object providing a view on the dict's values.
    """
    ...

  def items(self) -> dict_items[_KT, _VT]:
    """
    Return a set-like object providing a view on the dict's items.
    """
    ...

class set:
  """
  Build an unordered collection of unique elements.
  """

  def add(self, element: _T, /) -> None:
    """
    Add an element to a set.
    """
    ...

  def copy(self) -> set[_T]:
    """
    Return a shallow copy of a set.
    """
    ...

  def difference(self, *s: Iterable[object]) -> set[_T]:
    """
    Return a new set with elements in the set that are not in the others.
    """
    ...

  def difference_update(self, *s: Iterable[object]) -> None:
    """
    Update the set, removing elements found in others.
    """
    ...

  def discard(self, element: object, /) -> None:
    """
    Remove an element from a set if it is a member.
    """
    ...

  def intersection(self, *s: Iterable[object]) -> set[_T]:
    """
    Return a new set with elements common to the set and all others.
    """
    ...

  def intersection_update(self, *s: Iterable[object]) -> None:
    """
    Update the set, keeping only elements found in it and all others.
    """
    ...

  def isdisjoint(self, s: Iterable[object], /) -> bool:
    """
    Return True if two sets have a null intersection.
    """
    ...

  def issubset(self, s: Iterable[object], /) -> bool:
    """
    Report whether another set contains this set.
    """
    ...

  def issuperset(self, s: Iterable[object], /) -> bool:
    """
    Report whether this set contains another set.
    """
    ...

  def remove(self, element: _T, /) -> None:
    """
    Remove an element from a set; it must be a member.
    """
    ...

  def symmetric_difference(self, s: Iterable[_S], /) -> set[_T | _S]:
    """
    Return a new set with elements in either the set or other but not both.
    """
    ...

  def symmetric_difference_update(self, s: Iterable[_T], /) -> None:
    """
    Update the set, keeping only elements found in either set, but not in both.
    """
    ...

  def union(self, *s: Iterable[_S]) -> set[_T | _S]:
    """
    Return a new set with elements from the set and all others.
    """
    ...

  def update(self, *s: Iterable[_T]) -> None:
    """
    Update the set, adding elements from all others.
    """
    ...

class frozenset:
  """
  Build an immutable unordered collection of unique elements.
  """

  def copy(self) -> frozenset[_T_co]:
    """
    Return a shallow copy of a set.
    """
    ...

  def difference(self, *s: Iterable[object]) -> frozenset[_T_co]:
    """
    Return a new set with elements in the set that are not in the others.
    """
    ...

  def intersection(self, *s: Iterable[object]) -> frozenset[_T_co]:
    """
    Return a new set with elements common to the set and all others.
    """
    ...

  def isdisjoint(self, s: Iterable[object], /) -> bool:
    """
    Return True if two sets have a null intersection.
    """
    ...

  def issubset(self, s: Iterable[object], /) -> bool:
    """
    Report whether another set contains this set.
    """
    ...

  def issuperset(self, s: Iterable[object], /) -> bool:
    """
    Report whether this set contains another set.
    """
    ...

  def symmetric_difference(self, s: Iterable[_S], /) -> frozenset[_T_co | _S]:
    """
    Return a new set with elements in either the set or other but not both.
    """
    ...

  def union(self, *s: Iterable[_S]) -> frozenset[_T_co | _S]:
    """
    Return a new set with elements from the set and all others.
    """
    ...

class enumerate:
  """
  Return an enumerate object.
  """

class range:
  """
  Return an object that produces a sequence of integers from start (inclusive) to stop (exclusive) by step. range(i, j) produces i, i+1, i+2, ..., j-1. start defaults to 0, and stop is omitted! range(4) produces 0, 1, 2, 3. These are exactly the valid indices for a list of 4 elements. When step is given, it specifies the increment (or decrement).
  """

  start: int
  """
  Start exposed by `range`. Read it from the instance as `obj.start`.
  """

  stop: int
  """
  Stop exposed by `range`. Read it from the instance as `obj.stop`.
  """

  step: int
  """
  The value of the *step* parameter (or `1` if the parameter was not supplied)
  """

  def count(self, value: int, /) -> int:
    """
    rangeobject.count(value) -> integer -- return number of occurrences of value
    """
    ...

  def index(self, value: int, /) -> int:
    """
    rangeobject.index(value) -> integer -- return index of value. Raise ValueError if the value is not present.
    """
    ...

class property:
  """
  Property attribute.
  """

  fget: Callable[[Any], Any] | None
  """
  Read `value.fget` on a `property` instance. Handle `None` before using the value.
  """

  fset: Callable[[Any, Any], None] | None
  """
  Read `value.fset` on a `property` instance. Handle `None` before using the value.
  """

  fdel: Callable[[Any], None] | None
  """
  Read `value.fdel` on a `property` instance. Handle `None` before using the value.
  """

  def getter(self, fget: Callable[[Any], Any], /) -> property:
    """
    Descriptor to obtain a copy of the property with a different getter.
    """
    ...

  def setter(self, fset: Callable[[Any, Any], None], /) -> property:
    """
    Descriptor to obtain a copy of the property with a different setter.
    """
    ...

  def deleter(self, fdel: Callable[[Any], None], /) -> property:
    """
    Descriptor to obtain a copy of the property with a different deleter.
    """
    ...

def abs(x: SupportsAbs[_T], /) -> _T:
  """
  Return the absolute value of the argument.
  """
  ...

def all(iterable: Iterable[object], /) -> bool:
  """
  Return True if bool(x) is True for all values x in the iterable.
  """
  ...

def any(iterable: Iterable[object], /) -> bool:
  """
  Return True if bool(x) is True for any x in the iterable.
  """
  ...

def ascii(obj: object, /) -> str:
  """
  Return an ASCII-only representation of an object.
  """
  ...

def bin(integer: SupportsIndex, /) -> str:
  """
  Return the binary representation of an integer.
  """
  ...

def bin(number: SupportsIndex, /) -> str:
  """
  Return the binary representation of an integer.
  """
  ...

def breakpoint(*args: Any, **kws: Any) -> None:
  """
  Call sys.breakpointhook(*args, **kws). sys.breakpointhook() must accept whatever arguments are passed.
  """
  ...

def callable(obj: object, /) -> TypeIs[Callable[..., object]]:
  """
  Return whether the object is callable (i.e., some kind of function).
  """
  ...

def chr(i: SupportsIndex, /) -> str:
  """
  Return a Unicode string of one character with ordinal i; 0 <= i <= 0x10ffff.
  """
  ...

def aiter(async_iterable: SupportsAiter[_SupportsAnextT_co], /) -> _SupportsAnextT_co:
  """
  Return an AsyncIterator for an AsyncIterable object.
  """
  ...

def anext(i: _SupportsSynchronousAnext[_AwaitableT], /) -> _AwaitableT:
  """
  Return the next item from the async iterator.
  """
  ...

async def anext(i: SupportsAnext[_T], default: _VT, /) -> _T | _VT:
  """
  Call `await anext(i, default)`. The annotated result is `_T | _VT`.
  """
  ...

def compile(source: str | ReadableBuffer | _ast.Module | _ast.Expression | _ast.Interactive, filename: str | bytes | PathLike[Any], mode: str, flags: Literal[0], dont_inherit: bool=False, optimize: int=-1, *, module: str | None=None, _feature_version: int=-1) -> CodeType:
  """
  Compile source into a code object that can be executed by exec() or eval().
  """
  ...

def compile(source: str | ReadableBuffer | _ast.Module | _ast.Expression | _ast.Interactive, filename: str | bytes | PathLike[Any], mode: str, *, dont_inherit: bool=False, optimize: int=-1, module: str | None=None, _feature_version: int=-1) -> CodeType:
  """
  Compile source into a code object that can be executed by exec() or eval().
  """
  ...

def compile(source: str | ReadableBuffer | _ast.Module | _ast.Expression | _ast.Interactive, filename: str | bytes | PathLike[Any], mode: str, flags: Literal[1024], dont_inherit: bool=False, optimize: int=-1, *, module: str | None=None, _feature_version: int=-1) -> _ast.AST:
  """
  Compile source into a code object that can be executed by exec() or eval().
  """
  ...

def compile(source: str | ReadableBuffer | _ast.Module | _ast.Expression | _ast.Interactive, filename: str | bytes | PathLike[Any], mode: str, flags: int, dont_inherit: bool=False, optimize: int=-1, *, module: str | None=None, _feature_version: int=-1) -> Any:
  """
  Compile source into a code object that can be executed by exec() or eval().
  """
  ...

def compile(source: str | ReadableBuffer | _ast.Module | _ast.Expression | _ast.Interactive, filename: str | bytes | PathLike[Any], mode: str, flags: Literal[0], dont_inherit: bool=False, optimize: int=-1, *, _feature_version: int=-1) -> CodeType:
  """
  Compile source into a code object that can be executed by exec() or eval().
  """
  ...

def compile(source: str | ReadableBuffer | _ast.Module | _ast.Expression | _ast.Interactive, filename: str | bytes | PathLike[Any], mode: str, *, dont_inherit: bool=False, optimize: int=-1, _feature_version: int=-1) -> CodeType:
  """
  Compile source into a code object that can be executed by exec() or eval().
  """
  ...

def compile(source: str | ReadableBuffer | _ast.Module | _ast.Expression | _ast.Interactive, filename: str | bytes | PathLike[Any], mode: str, flags: Literal[1024], dont_inherit: bool=False, optimize: int=-1, *, _feature_version: int=-1) -> _ast.AST:
  """
  Compile source into a code object that can be executed by exec() or eval().
  """
  ...

def compile(source: str | ReadableBuffer | _ast.Module | _ast.Expression | _ast.Interactive, filename: str | bytes | PathLike[Any], mode: str, flags: int, dont_inherit: bool=False, optimize: int=-1, *, _feature_version: int=-1) -> Any:
  """
  Compile source into a code object that can be executed by exec() or eval().
  """
  ...

copyright: _sitebuiltins._Printer
"""
Access `copyright` as a `_sitebuiltins._Printer` value after importing `builtins`.
"""

credits: _sitebuiltins._Printer
"""
Access `credits` as a `_sitebuiltins._Printer` value after importing `builtins`.
"""

def delattr(obj: object, name: str, /) -> None:
  """
  Deletes the named attribute from the given object.
  """
  ...

def dir(o: object=..., /) -> list[str]:
  """
  dir([object]) -> list of strings
  """
  ...

def divmod(x: SupportsDivMod[_T_contra, _T_co], y: _T_contra, /) -> _T_co:
  """
  Return the tuple (x//y, x%y). Invariant: div*y + mod == x.
  """
  ...

def divmod(x: _T_contra, y: SupportsRDivMod[_T_contra, _T_co], /) -> _T_co:
  """
  Return the tuple (x//y, x%y). Invariant: div*y + mod == x.
  """
  ...

def eval(source: str | ReadableBuffer | CodeType, /, globals: dict[str, Any] | frozendict[str, Any] | None=None, locals: Mapping[str, object] | None=None) -> Any:
  """
  Evaluate the given source in the context of globals and locals.
  """
  ...

def eval(source: str | ReadableBuffer | CodeType, /, globals: dict[str, Any] | None=None, locals: Mapping[str, object] | None=None) -> Any:
  """
  Evaluate the given source in the context of globals and locals.
  """
  ...

def eval(source: str | ReadableBuffer | CodeType, globals: dict[str, Any] | None=None, locals: Mapping[str, object] | None=None, /) -> Any:
  """
  Evaluate the given source in the context of globals and locals.
  """
  ...

def exec(source: str | ReadableBuffer | CodeType, /, globals: dict[str, Any] | frozendict[str, Any] | None=None, locals: Mapping[str, object] | None=None, *, closure: tuple[CellType, ...] | None=None) -> None:
  """
  Execute the given source in the context of globals and locals.
  """
  ...

def exec(source: str | ReadableBuffer | CodeType, /, globals: dict[str, Any] | None=None, locals: Mapping[str, object] | None=None, *, closure: tuple[CellType, ...] | None=None) -> None:
  """
  Execute the given source in the context of globals and locals.
  """
  ...

def exec(source: str | ReadableBuffer | CodeType, globals: dict[str, Any] | None=None, locals: Mapping[str, object] | None=None, /, *, closure: tuple[CellType, ...] | None=None) -> None:
  """
  Execute the given source in the context of globals and locals.
  """
  ...

def exec(source: str | ReadableBuffer | CodeType, globals: dict[str, Any] | None=None, locals: Mapping[str, object] | None=None, /) -> None:
  """
  Execute the given source in the context of globals and locals.
  """
  ...

exit: _sitebuiltins.Quitter
"""
Access `exit` as a `_sitebuiltins.Quitter` value after importing `builtins`.
"""

class filter:
  """
  Return an iterator yielding those items of iterable for which function(item) is true. If function is None, return the items that are true.
  """

def format(value: object, format_spec: str='', /) -> str:
  """
  Return type(value).__format__(value, format_spec)
  """
  ...

def getattr(o: object, name: str, /) -> Any:
  """
  Get a named attribute from an object.
  """
  ...

def getattr(o: object, name: str, default: None, /) -> Any | None:
  """
  Get a named attribute from an object.
  """
  ...

def getattr(o: object, name: str, default: bool, /) -> Any | bool:
  """
  Get a named attribute from an object.
  """
  ...

def getattr(o: object, name: str, default: list[Any], /) -> Any | list[Any]:
  """
  Get a named attribute from an object.
  """
  ...

def getattr(o: object, name: str, default: dict[Any, Any], /) -> Any | dict[Any, Any]:
  """
  Get a named attribute from an object.
  """
  ...

def getattr(o: object, name: str, default: _T, /) -> Any | _T:
  """
  Get a named attribute from an object.
  """
  ...

def globals() -> dict[str, Any]:
  """
  Return the dictionary containing the current scope's global variables.
  """
  ...

def hasattr(obj: object, name: str, /) -> bool:
  """
  Return whether the object has an attribute with the given name.
  """
  ...

def hash(obj: object, /) -> int:
  """
  Return the integer hash value for the given object.
  """
  ...

help: _sitebuiltins._Helper
"""
Access `help` as a `_sitebuiltins._Helper` value after importing `builtins`.
"""

def hex(integer: SupportsIndex, /) -> str:
  """
  Return the hexadecimal representation of an integer.
  """
  ...

def hex(number: SupportsIndex, /) -> str:
  """
  Return the hexadecimal representation of an integer.
  """
  ...

def id(obj: object, /) -> int:
  """
  Return the identity of an object.
  """
  ...

def input(prompt: object='', /) -> str:
  """
  Read a string from standard input. The trailing newline is stripped.
  """
  ...

def iter(object: SupportsIter[_SupportsNextT_co], /) -> _SupportsNextT_co:
  """
  Get an iterator from an object. In the first form, the argument must supply its own iterator, or be a sequence. In the second form, the callable is called until it returns the sentinel.
  """
  ...

def iter(object: _GetItemIterable[_T], /) -> Iterator[_T]:
  """
  Get an iterator from an object. In the first form, the argument must supply its own iterator, or be a sequence. In the second form, the callable is called until it returns the sentinel.
  """
  ...

def iter(object: Callable[[], _T | None], sentinel: None, /) -> Iterator[_T]:
  """
  Get an iterator from an object. In the first form, the argument must supply its own iterator, or be a sequence. In the second form, the callable is called until it returns the sentinel.
  """
  ...

def iter(object: Callable[[], _T], sentinel: object, /) -> Iterator[_T]:
  """
  Get an iterator from an object. In the first form, the argument must supply its own iterator, or be a sequence. In the second form, the callable is called until it returns the sentinel.
  """
  ...

def isinstance(obj: object, class_or_tuple: _ClassInfo, /) -> bool:
  """
  Return whether an object is an instance of a class or of a subclass thereof.
  """
  ...

def issubclass(cls: type, class_or_tuple: _ClassInfo, /) -> bool:
  """
  Return whether 'cls' is derived from another class or is the same class.
  """
  ...

def len(obj: Sized, /) -> int:
  """
  Return the number of items in a container.
  """
  ...

license: _sitebuiltins._Printer
"""
Access `license` as a `_sitebuiltins._Printer` value after importing `builtins`.
"""

def locals() -> dict[str, Any]:
  """
  Return a dictionary containing the current scope's local variables.
  """
  ...

class map:
  """
  Make an iterator that computes the function using arguments from each of the iterables. Stops when the shortest iterable is exhausted.
  """

def max(arg1: SupportsRichComparisonT, arg2: SupportsRichComparisonT, /, *_args: SupportsRichComparisonT, key: None=None) -> SupportsRichComparisonT:
  """
  With a single iterable argument, return its biggest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the largest argument.
  """
  ...

def max(arg1: _T, arg2: _T, /, *_args: _T, key: Callable[[_T], SupportsRichComparison]) -> _T:
  """
  With a single iterable argument, return its biggest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the largest argument.
  """
  ...

def max(iterable: Iterable[SupportsRichComparisonT], /, *, key: None=None) -> SupportsRichComparisonT:
  """
  With a single iterable argument, return its biggest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the largest argument.
  """
  ...

def max(iterable: Iterable[_T], /, *, key: Callable[[_T], SupportsRichComparison]) -> _T:
  """
  With a single iterable argument, return its biggest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the largest argument.
  """
  ...

def max(iterable: Iterable[SupportsRichComparisonT], /, *, key: None=None, default: _T) -> SupportsRichComparisonT | _T:
  """
  With a single iterable argument, return its biggest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the largest argument.
  """
  ...

def max(iterable: Iterable[_T1], /, *, key: Callable[[_T1], SupportsRichComparison], default: _T2) -> _T1 | _T2:
  """
  With a single iterable argument, return its biggest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the largest argument.
  """
  ...

def min(arg1: SupportsRichComparisonT, arg2: SupportsRichComparisonT, /, *_args: SupportsRichComparisonT, key: None=None) -> SupportsRichComparisonT:
  """
  With a single iterable argument, return its smallest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the smallest argument.
  """
  ...

def min(arg1: _T, arg2: _T, /, *_args: _T, key: Callable[[_T], SupportsRichComparison]) -> _T:
  """
  With a single iterable argument, return its smallest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the smallest argument.
  """
  ...

def min(iterable: Iterable[SupportsRichComparisonT], /, *, key: None=None) -> SupportsRichComparisonT:
  """
  With a single iterable argument, return its smallest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the smallest argument.
  """
  ...

def min(iterable: Iterable[_T], /, *, key: Callable[[_T], SupportsRichComparison]) -> _T:
  """
  With a single iterable argument, return its smallest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the smallest argument.
  """
  ...

def min(iterable: Iterable[SupportsRichComparisonT], /, *, key: None=None, default: _T) -> SupportsRichComparisonT | _T:
  """
  With a single iterable argument, return its smallest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the smallest argument.
  """
  ...

def min(iterable: Iterable[_T1], /, *, key: Callable[[_T1], SupportsRichComparison], default: _T2) -> _T1 | _T2:
  """
  With a single iterable argument, return its smallest item. The default keyword-only argument specifies an object to return if the provided iterable is empty. With two or more positional arguments, return the smallest argument.
  """
  ...

def next(i: SupportsNext[_T], /) -> _T:
  """
  Return the next item from the iterator. If default is given and the iterator is exhausted, it is returned instead of raising StopIteration.
  """
  ...

def next(i: SupportsNext[_T], default: _VT, /) -> _T | _VT:
  """
  Return the next item from the iterator. If default is given and the iterator is exhausted, it is returned instead of raising StopIteration.
  """
  ...

def oct(integer: SupportsIndex, /) -> str:
  """
  Return the octal representation of an integer.
  """
  ...

def oct(number: SupportsIndex, /) -> str:
  """
  Return the octal representation of an integer.
  """
  ...

def open(file: FileDescriptorOrPath, mode: OpenTextMode='r', buffering: int=-1, encoding: str | None=None, errors: str | None=None, newline: str | None=None, closefd: bool=True, opener: _Opener | None=None) -> TextIOWrapper:
  """
  Open file and return a stream. Raise OSError upon failure.
  """
  ...

def open(file: FileDescriptorOrPath, mode: OpenBinaryMode, buffering: Literal[0], encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> FileIO:
  """
  Open file and return a stream. Raise OSError upon failure.
  """
  ...

def open(file: FileDescriptorOrPath, mode: OpenBinaryModeUpdating, buffering: Literal[-1, 1]=-1, encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> BufferedRandom:
  """
  Open file and return a stream. Raise OSError upon failure.
  """
  ...

def open(file: FileDescriptorOrPath, mode: OpenBinaryModeWriting, buffering: Literal[-1, 1]=-1, encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> BufferedWriter:
  """
  Open file and return a stream. Raise OSError upon failure.
  """
  ...

def open(file: FileDescriptorOrPath, mode: OpenBinaryModeReading, buffering: Literal[-1, 1]=-1, encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> BufferedReader:
  """
  Open file and return a stream. Raise OSError upon failure.
  """
  ...

def open(file: FileDescriptorOrPath, mode: OpenBinaryMode, buffering: int=-1, encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> BinaryIO:
  """
  Open file and return a stream. Raise OSError upon failure.
  """
  ...

def open(file: FileDescriptorOrPath, mode: str, buffering: int=-1, encoding: str | None=None, errors: str | None=None, newline: str | None=None, closefd: bool=True, opener: _Opener | None=None) -> IO[Any]:
  """
  Open file and return a stream. Raise OSError upon failure.
  """
  ...

def ord(c: str | bytes | bytearray, /) -> int:
  """
  Return the ordinal value of a character.
  """
  ...

def print(*values: object, sep: str | None=' ', end: str | None='\n', file: SupportsWrite[str] | None=None, flush: Literal[False]=False) -> None:
  """
  Prints the values to a stream, or to sys.stdout by default.
  """
  ...

def print(*values: object, sep: str | None=' ', end: str | None='\n', file: _SupportsWriteAndFlush[str] | None=None, flush: bool) -> None:
  """
  Prints the values to a stream, or to sys.stdout by default.
  """
  ...

def pow(base: int, exp: int, mod: int) -> int:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: int, exp: Literal[0], mod: None=None) -> Literal[1]:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: int, exp: _PositiveInteger, mod: None=None) -> int:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: int, exp: _NegativeInteger, mod: None=None) -> float:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: int, exp: int, mod: None=None) -> Any:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: _PositiveInteger, exp: float, mod: None=None) -> float:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: _NegativeInteger, exp: float, mod: None=None) -> complex:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: float, exp: int, mod: None=None) -> float:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: float, exp: complex | _SupportsSomeKindOfPow, mod: None=None) -> Any:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: complex, exp: complex | _SupportsSomeKindOfPow, mod: None=None) -> complex:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: _SupportsPow2[_E_contra, _T_co], exp: _E_contra, mod: None=None) -> _T_co:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: _SupportsPow3NoneOnly[_E_contra, _T_co], exp: _E_contra, mod: None=None) -> _T_co:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: _SupportsPow3[_E_contra, _M_contra, _T_co], exp: _E_contra, mod: _M_contra) -> _T_co:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: _SupportsSomeKindOfPow, exp: float, mod: None=None) -> Any:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

def pow(base: _SupportsSomeKindOfPow, exp: complex, mod: None=None) -> complex:
  """
  Equivalent to base**exp with 2 arguments or base**exp % mod with 3 arguments
  """
  ...

quit: _sitebuiltins.Quitter
"""
Access `quit` as a `_sitebuiltins.Quitter` value after importing `builtins`.
"""

class reversed:
  """
  Return a reverse iterator over the values of the given sequence.
  """

def repr(obj: object, /) -> str:
  """
  Return the canonical string representation of the object.
  """
  ...

def round(number: _SupportsRound1[_T], ndigits: None=None) -> _T:
  """
  Round a number to a given precision in decimal digits.
  """
  ...

def round(number: _SupportsRound2[_T], ndigits: SupportsIndex) -> _T:
  """
  Round a number to a given precision in decimal digits.
  """
  ...

def setattr(obj: object, name: str, value: Any, /) -> None:
  """
  Sets the named attribute on the given object to the specified value.
  """
  ...

class sentinel:
  """
  Represents sentinel in `builtins`. Pass to `iter()`.
  """

def sorted(iterable: Iterable[SupportsRichComparisonT], /, *, key: None=None, reverse: bool=False) -> list[SupportsRichComparisonT]:
  """
  Return a new list containing all items from the iterable in ascending order.
  """
  ...

def sorted(iterable: Iterable[_T], /, *, key: Callable[[_T], SupportsRichComparison], reverse: bool=False) -> list[_T]:
  """
  Return a new list containing all items from the iterable in ascending order.
  """
  ...

def sum(iterable: Iterable[bool | _LiteralInteger], /, start: int=0) -> int:
  """
  Return the sum of a 'start' value (default: 0) plus an iterable of numbers
  """
  ...

def sum(iterable: Iterable[_SupportsSumNoDefaultT], /) -> _SupportsSumNoDefaultT | Literal[0]:
  """
  Return the sum of a 'start' value (default: 0) plus an iterable of numbers
  """
  ...

def sum(iterable: Iterable[_AddableT1], /, start: _AddableT2) -> _AddableT1 | _AddableT2:
  """
  Return the sum of a 'start' value (default: 0) plus an iterable of numbers
  """
  ...

def vars(object: type, /) -> types.MappingProxyType[str, Any]:
  """
  Without arguments, equivalent to locals(). With an argument, equivalent to object.__dict__.
  """
  ...

def vars(object: Any=..., /) -> dict[str, Any]:
  """
  Without arguments, equivalent to locals(). With an argument, equivalent to object.__dict__.
  """
  ...

class zip:
  """
  The zip object yields n-length tuples, where n is the number of iterables passed as positional arguments to zip(). The i-th element in every tuple comes from the i-th iterable argument to zip(). This continues until the shortest argument is exhausted.
  """

ellipsis: EllipsisType
"""
Declared as `ellipsis = EllipsisType`.
"""

Ellipsis: EllipsisType
"""
Access `Ellipsis` as a `EllipsisType` value after importing `builtins`.
"""

NotImplemented: NotImplementedType
"""
Access `NotImplemented` as a `NotImplementedType` value after importing `builtins`.
"""

class BaseException:
  """
  Common base class for all exceptions
  """

  args: tuple[Any, ...]
  """
  Read `value.args` on a `BaseException` instance. The annotated type is `tuple[Any, ...]`.
  """

  def with_traceback(self, tb: TracebackType | None, /) -> BaseException:
    """
    Set self.__traceback__ to tb and return self.
    """
    ...

  def add_note(self, note: str, /) -> None:
    """
    Add a note to the exception
    """
    ...

class GeneratorExit(BaseException):
  """
  Request that a generator exit.
  """

class KeyboardInterrupt(BaseException):
  """
  Program interrupted by user.
  """

class SystemExit(BaseException):
  """
  Request to exit from the interpreter.
  """

  code: sys._ExitCode
  """
  Read `value.code` on a `SystemExit` instance. The annotated type is `sys._ExitCode`.
  """

class Exception(BaseException):
  """
  Common base class for all non-exit exceptions.
  """

class StopIteration(Exception):
  """
  Signal the end from iterator.__next__().
  """

  value: Any
  """
  Read `value.value` on a `StopIteration` instance. The annotated type is `Any`.
  """

class OSError(Exception):
  """
  Base class for I/O related errors.
  """

  errno: int | None
  """
  Read `value.errno` on a `OSError` instance. Handle `None` before using the value.
  """

  strerror: str | None
  """
  Read `value.strerror` on a `OSError` instance. Handle `None` before using the value.
  """

  filename: Any
  """
  Read `value.filename` on a `OSError` instance. The annotated type is `Any`.
  """

  filename2: Any
  """
  Read `value.filename2` on a `OSError` instance. The annotated type is `Any`.
  """

  winerror: int
  """
  Read `value.winerror` on a `OSError` instance. The annotated type is `int`.
  """

EnvironmentError: OSError
"""
Declared as `EnvironmentError = OSError`.
"""

IOError: OSError
"""
Declared as `IOError = OSError`.
"""

WindowsError: OSError
"""
Declared as `WindowsError = OSError`.
"""

class ArithmeticError(Exception):
  """
  Base class for arithmetic errors.
  """

class AssertionError(Exception):
  """
  Assertion failed.
  """

class AttributeError(Exception):
  """
  Attribute not found.
  """

  name: str | None
  """
  Read `value.name` on a `AttributeError` instance. Handle `None` before using the value.
  """

  obj: object
  """
  Read `value.obj` on a `AttributeError` instance. The annotated type is `object`.
  """

class BufferError(Exception):
  """
  Buffer error.
  """

class EOFError(Exception):
  """
  Read beyond end of file.
  """

class ImportError(Exception):
  """
  Import can't find module, or can't find name in module.
  """

  name: str | None
  """
  Read `value.name` on a `ImportError` instance. Handle `None` before using the value.
  """

  path: str | None
  """
  Read `value.path` on a `ImportError` instance. Handle `None` before using the value.
  """

  msg: str
  """
  Read `value.msg` on a `ImportError` instance. The annotated type is `str`.
  """

  name_from: str | None
  """
  Read `value.name_from` on a `ImportError` instance. Handle `None` before using the value.
  """

class ImportCycleError(ImportError):
  """
  Reports import cycle error conditions in `builtins`. Catch it as `ImportError` to handle related failures together.
  """

class LookupError(Exception):
  """
  Base class for lookup errors.
  """

class MemoryError(Exception):
  """
  Out of memory.
  """

class NameError(Exception):
  """
  Name not found globally.
  """

  name: str | None
  """
  Read `value.name` on a `NameError` instance. Handle `None` before using the value.
  """

class ReferenceError(Exception):
  """
  Weak ref proxy used after referent went away.
  """

class RuntimeError(Exception):
  """
  Unspecified run-time error.
  """

class StopAsyncIteration(Exception):
  """
  Signal the end from iterator.__anext__().
  """

class SyntaxError(Exception):
  """
  Invalid syntax.
  """

  msg: str
  """
  Read `value.msg` on a `SyntaxError` instance. The annotated type is `str`.
  """

  filename: str | None
  """
  Read `value.filename` on a `SyntaxError` instance. Handle `None` before using the value.
  """

  lineno: int | None
  """
  Read `value.lineno` on a `SyntaxError` instance. Handle `None` before using the value.
  """

  offset: int | None
  """
  Read `value.offset` on a `SyntaxError` instance. Handle `None` before using the value.
  """

  text: str | None
  """
  Read `value.text` on a `SyntaxError` instance. Handle `None` before using the value.
  """

  print_file_and_line: None
  """
  Read `value.print_file_and_line` on a `SyntaxError` instance. Handle `None` before using the value.
  """

  end_lineno: int | None
  """
  Read `value.end_lineno` on a `SyntaxError` instance. Handle `None` before using the value.
  """

  end_offset: int | None
  """
  Read `value.end_offset` on a `SyntaxError` instance. Handle `None` before using the value.
  """

class SystemError(Exception):
  """
  Internal error in the Python interpreter.
  """

class TypeError(Exception):
  """
  Inappropriate argument type.
  """

class ValueError(Exception):
  """
  Inappropriate argument value (of correct type).
  """

class FloatingPointError(ArithmeticError):
  """
  Floating-point operation failed.
  """

class OverflowError(ArithmeticError):
  """
  Result too large to be represented.
  """

class ZeroDivisionError(ArithmeticError):
  """
  Second argument to a division or modulo operation was zero.
  """

class ModuleNotFoundError(ImportError):
  """
  Module not found.
  """

class IndexError(LookupError):
  """
  Sequence index out of range.
  """

class KeyError(LookupError):
  """
  Mapping key not found.
  """

class UnboundLocalError(NameError):
  """
  Local name referenced but not bound to a value.
  """

class BlockingIOError(OSError):
  """
  I/O operation would block.
  """

  characters_written: int
  """
  Read `value.characters_written` on a `BlockingIOError` instance. The annotated type is `int`.
  """

class ChildProcessError(OSError):
  """
  Child process error.
  """

class ConnectionError(OSError):
  """
  Connection error.
  """

class BrokenPipeError(ConnectionError):
  """
  Broken pipe.
  """

class ConnectionAbortedError(ConnectionError):
  """
  Connection aborted.
  """

class ConnectionRefusedError(ConnectionError):
  """
  Connection refused.
  """

class ConnectionResetError(ConnectionError):
  """
  Connection reset.
  """

class FileExistsError(OSError):
  """
  File already exists.
  """

class FileNotFoundError(OSError):
  """
  File not found.
  """

class InterruptedError(OSError):
  """
  Interrupted by signal.
  """

class IsADirectoryError(OSError):
  """
  Operation doesn't work on directories.
  """

class NotADirectoryError(OSError):
  """
  Operation only works on directories.
  """

class PermissionError(OSError):
  """
  Not enough permissions.
  """

class ProcessLookupError(OSError):
  """
  Process not found.
  """

class TimeoutError(OSError):
  """
  Timeout expired.
  """

class NotImplementedError(RuntimeError):
  """
  Method or function hasn't been implemented yet.
  """

class RecursionError(RuntimeError):
  """
  Recursion limit exceeded.
  """

class IndentationError(SyntaxError):
  """
  Improper indentation.
  """

class TabError(IndentationError):
  """
  Improper mixture of spaces and tabs.
  """

class UnicodeError(ValueError):
  """
  Unicode related error.
  """

class UnicodeDecodeError(UnicodeError):
  """
  Unicode decoding error.
  """

  encoding: str
  """
  Read `value.encoding` on a `UnicodeDecodeError` instance. The annotated type is `str`.
  """

  object: bytes
  """
  Read `value.object` on a `UnicodeDecodeError` instance. The annotated type is `bytes`.
  """

  start: int
  """
  Read `value.start` on a `UnicodeDecodeError` instance. The annotated type is `int`.
  """

  end: int
  """
  Read `value.end` on a `UnicodeDecodeError` instance. The annotated type is `int`.
  """

  reason: str
  """
  Read `value.reason` on a `UnicodeDecodeError` instance. The annotated type is `str`.
  """

class UnicodeEncodeError(UnicodeError):
  """
  Unicode encoding error.
  """

  encoding: str
  """
  Read `value.encoding` on a `UnicodeEncodeError` instance. The annotated type is `str`.
  """

  object: str
  """
  Read `value.object` on a `UnicodeEncodeError` instance. The annotated type is `str`.
  """

  start: int
  """
  Read `value.start` on a `UnicodeEncodeError` instance. The annotated type is `int`.
  """

  end: int
  """
  Read `value.end` on a `UnicodeEncodeError` instance. The annotated type is `int`.
  """

  reason: str
  """
  Read `value.reason` on a `UnicodeEncodeError` instance. The annotated type is `str`.
  """

class UnicodeTranslateError(UnicodeError):
  """
  Unicode translation error.
  """

  encoding: None
  """
  Read `value.encoding` on a `UnicodeTranslateError` instance. Handle `None` before using the value.
  """

  object: str
  """
  Read `value.object` on a `UnicodeTranslateError` instance. The annotated type is `str`.
  """

  start: int
  """
  Read `value.start` on a `UnicodeTranslateError` instance. The annotated type is `int`.
  """

  end: int
  """
  Read `value.end` on a `UnicodeTranslateError` instance. The annotated type is `int`.
  """

  reason: str
  """
  Read `value.reason` on a `UnicodeTranslateError` instance. The annotated type is `str`.
  """

class Warning(Exception):
  """
  Base class for warning categories.
  """

class UserWarning(Warning):
  """
  Base class for warnings generated by user code.
  """

class DeprecationWarning(Warning):
  """
  Base class for warnings about deprecated features.
  """

class SyntaxWarning(Warning):
  """
  Base class for warnings about dubious syntax.
  """

class RuntimeWarning(Warning):
  """
  Base class for warnings about dubious runtime behavior.
  """

class FutureWarning(Warning):
  """
  Base class for warnings about constructs that will change semantically in the future.
  """

class PendingDeprecationWarning(Warning):
  """
  Base class for warnings about features which will be deprecated in the future.
  """

class ImportWarning(Warning):
  """
  Base class for warnings about probable mistakes in module imports
  """

class UnicodeWarning(Warning):
  """
  Base class for warnings about Unicode related problems, mostly related to conversion problems.
  """

class BytesWarning(Warning):
  """
  Base class for warnings about bytes and buffer related problems, mostly related to conversion from str or comparing to str.
  """

class ResourceWarning(Warning):
  """
  Base class for warnings about resource usage.
  """

class EncodingWarning(Warning):
  """
  Base class for warnings about encodings.
  """

class BaseExceptionGroup(BaseException):
  """
  A combination of multiple unrelated exceptions.
  """

  message: str
  """
  exception message
  """

  exceptions: tuple[_BaseExceptionT_co | BaseExceptionGroup[_BaseExceptionT_co], ...]
  """
  nested exceptions
  """

  def subgroup(self, matcher_value: type[_ExceptionT] | tuple[type[_ExceptionT], ...], /) -> ExceptionGroup[_ExceptionT] | None:
    """
    Returns an exception group that contains only the exceptions from the current group that match *condition*, or `None` if the result is empty.
    """
    ...

  def subgroup(self, matcher_value: type[_BaseExceptionT] | tuple[type[_BaseExceptionT], ...], /) -> BaseExceptionGroup[_BaseExceptionT] | None:
    """
    Returns an exception group that contains only the exceptions from the current group that match *condition*, or `None` if the result is empty.
    """
    ...

  def subgroup(self, matcher_value: Callable[[_BaseExceptionT_co | Self], bool], /) -> BaseExceptionGroup[_BaseExceptionT_co] | None:
    """
    Returns an exception group that contains only the exceptions from the current group that match *condition*, or `None` if the result is empty.
    """
    ...

  def split(self, matcher_value: type[_ExceptionT] | tuple[type[_ExceptionT], ...], /) -> tuple[ExceptionGroup[_ExceptionT] | None, BaseExceptionGroup[_BaseExceptionT_co] | None]:
    """
    Return a list of the words in the string, using *sep* as the delimiter string. If *maxsplit* is given, at most *maxsplit* splits are done (thus, the list will have at most `maxsplit+1` elements). If *maxsplit* is not specified or `-1`, then there is no limit on the number of splits (all possible splits are made).
    """
    ...

  def split(self, matcher_value: type[_BaseExceptionT] | tuple[type[_BaseExceptionT], ...], /) -> tuple[BaseExceptionGroup[_BaseExceptionT] | None, BaseExceptionGroup[_BaseExceptionT_co] | None]:
    """
    Return a list of the words in the string, using *sep* as the delimiter string. If *maxsplit* is given, at most *maxsplit* splits are done (thus, the list will have at most `maxsplit+1` elements). If *maxsplit* is not specified or `-1`, then there is no limit on the number of splits (all possible splits are made).
    """
    ...

  def split(self, matcher_value: Callable[[_BaseExceptionT_co | Self], bool], /) -> tuple[BaseExceptionGroup[_BaseExceptionT_co] | None, BaseExceptionGroup[_BaseExceptionT_co] | None]:
    """
    Return a list of the words in the string, using *sep* as the delimiter string. If *maxsplit* is given, at most *maxsplit* splits are done (thus, the list will have at most `maxsplit+1` elements). If *maxsplit* is not specified or `-1`, then there is no limit on the number of splits (all possible splits are made).
    """
    ...

  def derive(self, excs: Sequence[_ExceptionT], /) -> ExceptionGroup[_ExceptionT]:
    """
    Returns an exception group with the same `message`, but which wraps the exceptions in `excs`.
    """
    ...

  def derive(self, excs: Sequence[_BaseExceptionT], /) -> BaseExceptionGroup[_BaseExceptionT]:
    """
    Returns an exception group with the same `message`, but which wraps the exceptions in `excs`.
    """
    ...

class ExceptionGroup(Exception):
  """
  A combination of multiple unrelated exceptions.
  """

  exceptions: tuple[_ExceptionT_co | ExceptionGroup[_ExceptionT_co], ...]
  """
  nested exceptions
  """

  def subgroup(self, matcher_value: type[_ExceptionT] | tuple[type[_ExceptionT], ...], /) -> ExceptionGroup[_ExceptionT] | None:
    """
    Returns an exception group that contains only the exceptions from the current group that match *condition*, or `None` if the result is empty.
    """
    ...

  def subgroup(self, matcher_value: Callable[[_ExceptionT_co | Self], bool], /) -> ExceptionGroup[_ExceptionT_co] | None:
    """
    Returns an exception group that contains only the exceptions from the current group that match *condition*, or `None` if the result is empty.
    """
    ...

  def split(self, matcher_value: type[_ExceptionT] | tuple[type[_ExceptionT], ...], /) -> tuple[ExceptionGroup[_ExceptionT] | None, ExceptionGroup[_ExceptionT_co] | None]:
    """
    Return a list of the words in the string, using *sep* as the delimiter string. If *maxsplit* is given, at most *maxsplit* splits are done (thus, the list will have at most `maxsplit+1` elements). If *maxsplit* is not specified or `-1`, then there is no limit on the number of splits (all possible splits are made).
    """
    ...

  def split(self, matcher_value: Callable[[_ExceptionT_co | Self], bool], /) -> tuple[ExceptionGroup[_ExceptionT_co] | None, ExceptionGroup[_ExceptionT_co] | None]:
    """
    Return a list of the words in the string, using *sep* as the delimiter string. If *maxsplit* is given, at most *maxsplit* splits are done (thus, the list will have at most `maxsplit+1` elements). If *maxsplit* is not specified or `-1`, then there is no limit on the number of splits (all possible splits are made).
    """
    ...

class PythonFinalizationError(RuntimeError):
  """
  Operation blocked during Python finalization.
  """
