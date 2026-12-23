"""
This module implements specialized container datatypes providing alternatives to Python's general purpose built-in containers, dict, list, set, and tuple.
"""

def namedtuple(typename: str, field_names: str | Iterable[str], *, rename: bool=False, module: str | None=None, defaults: Iterable[Any] | None=None) -> type[tuple[Any, ...]]:
  """
  Returns a new subclass of tuple with named fields.
  """
  ...

class UserDict:
  """
  A MutableMapping is a generic container for associating key/value pairs.
  """

  data: dict[_KT, _VT]
  """
  A real dictionary used to store the contents of the `UserDict` class.
  """

  def copy(self) -> UserDict:
    """
    Return a shallow copy of the dict.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: None=None) -> UserDict[_T, Any | None]:
    """
    Create a new dictionary with keys from iterable and values set to value.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: _S) -> UserDict[_T, _S]:
    """
    Create a new dictionary with keys from iterable and values set to value.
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

class UserList:
  """
  A more or less complete user-defined wrapper around list objects.
  """

  data: list[_T]
  """
  A real `list` object used to store the contents of the
  """

  def append(self, item: _T) -> None:
    """
    S.append(value) -- append value to the end of the sequence
    """
    ...

  def insert(self, i: int, item: _T) -> None:
    """
    S.insert(index, value) -- insert value before index
    """
    ...

  def pop(self, i: int=-1) -> _T:
    """
    S.pop([index]) -> item -- remove and return item at index (default last). Raise IndexError if list is empty or index is out of range.
    """
    ...

  def remove(self, item: _T) -> None:
    """
    S.remove(value) -- remove first occurrence of value. Raise ValueError if the value is not present.
    """
    ...

  def copy(self) -> UserList:
    """
    Return a shallow copy of the list.
    """
    ...

  def count(self, item: _T) -> int:
    """
    S.count(value) -> integer -- return number of occurrences of value
    """
    ...

  def index(self, item: _T, start: SupportsIndex=0, stop: SupportsIndex=sys.maxsize, /) -> int:
    """
    Supporting start and stop arguments is optional, but recommended.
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

  def extend(self, other: Iterable[_T]) -> None:
    """
    S.extend(iterable) -- extend sequence by appending elements from the iterable
    """
    ...

class UserString:
  """
  All the operations on a read-only sequence.
  """

  data: str
  """
  A real `str` object used to store the contents of the
  """

  def capitalize(self) -> UserString:
    """
    Return a capitalized version of the string.
    """
    ...

  def casefold(self) -> UserString:
    """
    Return a version of the string suitable for caseless comparisons.
    """
    ...

  def center(self, width: int, *args: Any) -> UserString:
    """
    Return a centered string of length width.
    """
    ...

  def count(self, sub: str | UserString, start: int=0, end: int=sys.maxsize) -> int:
    """
    S.count(value) -> integer -- return number of occurrences of value
    """
    ...

  def encode(self, encoding: str | None='utf-8', errors: str | None='strict') -> bytes:
    """
    Encode the string using the codec registered for encoding.
    """
    ...

  def endswith(self, suffix: str | tuple[str, ...], start: int | None=0, end: int | None=sys.maxsize) -> bool:
    """
    Return True if the string ends with the specified suffix, False otherwise.
    """
    ...

  def expandtabs(self, tabsize: int=8) -> UserString:
    """
    Return a copy where all tab characters are expanded using spaces.
    """
    ...

  def find(self, sub: str | UserString, start: int=0, end: int=sys.maxsize) -> int:
    """
    Return the lowest index in S where substring sub is found, such that sub is contained within S[start:end].
    """
    ...

  def format(self, *args: Any, **kwds: Any) -> str:
    """
    Return a formatted version of the string, using substitutions from args and kwargs. The substitutions are identified by braces ('{' and '}').
    """
    ...

  def format_map(self, mapping: Mapping[str, Any]) -> str:
    """
    Return a formatted version of the string, using substitutions from mapping. The substitutions are identified by braces ('{' and '}').
    """
    ...

  def index(self, sub: str, start: int=0, end: int=sys.maxsize) -> int:
    """
    Supporting start and stop arguments is optional, but recommended.
    """
    ...

  def isalpha(self) -> bool:
    """
    Return True if the string is an alphabetic string, False otherwise.
    """
    ...

  def isalnum(self) -> bool:
    """
    Return True if the string is an alpha-numeric string, False otherwise.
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

  def isascii(self) -> bool:
    """
    Return True if all characters in the string are ASCII, False otherwise.
    """
    ...

  def join(self, seq: Iterable[str]) -> str:
    """
    Concatenate any number of strings.
    """
    ...

  def ljust(self, width: int, *args: Any) -> UserString:
    """
    Return a left-justified string of length width.
    """
    ...

  def lower(self) -> UserString:
    """
    Return a copy of the string converted to lowercase.
    """
    ...

  def lstrip(self, chars: str | None=None) -> UserString:
    """
    Return a copy of the string with leading whitespace removed.
    """
    ...

  maketrans: str.maketrans
  """
  Declared as `maketrans = str.maketrans`.
  """

  def partition(self, sep: str) -> tuple[str, str, str]:
    """
    Partition the string into three parts using the given separator.
    """
    ...

  def removeprefix(self, prefix: str | UserString, /) -> UserString:
    """
    Return a str with the given prefix string removed if present.
    """
    ...

  def removesuffix(self, suffix: str | UserString, /) -> UserString:
    """
    Return a str with the given suffix string removed if present.
    """
    ...

  def replace(self, old: str | UserString, new: str | UserString, maxsplit: int=-1) -> UserString:
    """
    Return a copy with all occurrences of substring old replaced by new.
    """
    ...

  def rfind(self, sub: str | UserString, start: int=0, end: int=sys.maxsize) -> int:
    """
    Return the highest index in S where substring sub is found, such that sub is contained within S[start:end].
    """
    ...

  def rindex(self, sub: str | UserString, start: int=0, end: int=sys.maxsize) -> int:
    """
    Return the highest index in S where substring sub is found, such that sub is contained within S[start:end].
    """
    ...

  def rjust(self, width: int, *args: Any) -> UserString:
    """
    Return a right-justified string of length width.
    """
    ...

  def rpartition(self, sep: str) -> tuple[str, str, str]:
    """
    Partition the string into three parts using the given separator.
    """
    ...

  def rstrip(self, chars: str | None=None) -> UserString:
    """
    Return a copy of the string with trailing whitespace removed.
    """
    ...

  def split(self, sep: str | None=None, maxsplit: int=-1) -> list[str]:
    """
    Return a list of the substrings in the string, using sep as the separator string.
    """
    ...

  def rsplit(self, sep: str | None=None, maxsplit: int=-1) -> list[str]:
    """
    Return a list of the substrings in the string, using sep as the separator string.
    """
    ...

  def splitlines(self, keepends: bool=False) -> list[str]:
    """
    Return a list of the lines in the string, breaking at line boundaries.
    """
    ...

  def startswith(self, prefix: str | tuple[str, ...], start: int | None=0, end: int | None=sys.maxsize) -> bool:
    """
    Return True if the string starts with the specified prefix, False otherwise.
    """
    ...

  def strip(self, chars: str | None=None) -> UserString:
    """
    Return a copy of the string with leading and trailing whitespace removed.
    """
    ...

  def swapcase(self) -> UserString:
    """
    Convert uppercase characters to lowercase and lowercase characters to uppercase.
    """
    ...

  def title(self) -> UserString:
    """
    Return a version of the string where each word is titlecased.
    """
    ...

  def translate(self, *args: Any) -> UserString:
    """
    Replace each character in the string using the given translation table.
    """
    ...

  def upper(self) -> UserString:
    """
    Return a copy of the string converted to uppercase.
    """
    ...

  def zfill(self, width: int) -> UserString:
    """
    Pad a numeric string with zeros on the left, to fill a field of the given width.
    """
    ...

class deque:
  """
  A list-like sequence optimized for data accesses near its endpoints.
  """

  maxlen: int | None
  """
  maximum size of a deque or None if unbounded
  """

  def append(self, x: _T, /) -> None:
    """
    Add an element to the right side of the deque.
    """
    ...

  def appendleft(self, x: _T, /) -> None:
    """
    Add an element to the left side of the deque.
    """
    ...

  def copy(self) -> deque:
    """
    Return a shallow copy of a deque.
    """
    ...

  def count(self, x: _T, /) -> int:
    """
    Return number of occurrences of value.
    """
    ...

  def extend(self, iterable: Iterable[_T], /) -> None:
    """
    Extend the right side of the deque with elements from the iterable.
    """
    ...

  def extendleft(self, iterable: Iterable[_T], /) -> None:
    """
    Extend the left side of the deque with elements from the iterable.
    """
    ...

  def insert(self, i: int, x: _T, /) -> None:
    """
    Insert value before index.
    """
    ...

  def index(self, x: _T, start: int=0, stop: int=..., /) -> int:
    """
    Return first index of value.
    """
    ...

  def pop(self) -> _T:
    """
    Remove and return the rightmost element.
    """
    ...

  def popleft(self) -> _T:
    """
    Remove and return the leftmost element.
    """
    ...

  def remove(self, value: _T, /) -> None:
    """
    Remove first occurrence of value.
    """
    ...

  def rotate(self, n: int=1, /) -> None:
    """
    Rotate the deque n steps to the right. If n is negative, rotates left.
    """
    ...

class Counter:
  """
  Dict subclass for counting hashable items. Sometimes called a bag or multiset. Elements are stored as dictionary keys and their counts are stored as dictionary values.
  """

  def copy(self) -> Counter:
    """
    Return a shallow copy.
    """
    ...

  def elements(self) -> Iterator[_T]:
    """
    Iterator over elements repeating each as many times as its count.
    """
    ...

  def most_common(self, n: int | None=None) -> list[tuple[_T, int]]:
    """
    List the n most common elements and their counts from the most common to the least. If n is None, then list all element counts.
    """
    ...

  def fromkeys(self, iterable: Any, v: int | None=None) -> NoReturn:
    """
    Create a new dictionary with keys from iterable and values set to value.
    """
    ...

  def subtract(self, iterable: None=None, /) -> None:
    """
    Like dict.update() but subtracts counts instead of replacing them. Counts can be reduced below zero. Both the inputs and outputs are allowed to contain zero and negative counts.
    """
    ...

  def subtract(self, mapping: Mapping[_T, int], /) -> None:
    """
    Like dict.update() but subtracts counts instead of replacing them. Counts can be reduced below zero. Both the inputs and outputs are allowed to contain zero and negative counts.
    """
    ...

  def subtract(self, iterable: Iterable[_T], /) -> None:
    """
    Like dict.update() but subtracts counts instead of replacing them. Counts can be reduced below zero. Both the inputs and outputs are allowed to contain zero and negative counts.
    """
    ...

  def update(self, m: Mapping[_T, int], /, **kwargs: int) -> None:
    """
    Like dict.update() but add counts instead of replacing them.
    """
    ...

  def update(self, iterable: Iterable[_T], /, **kwargs: int) -> None:
    """
    Like dict.update() but add counts instead of replacing them.
    """
    ...

  def update(self, iterable: None=None, /, **kwargs: int) -> None:
    """
    Like dict.update() but add counts instead of replacing them.
    """
    ...

  def total(self) -> int:
    """
    Sum of the counts
    """
    ...

class OrderedDict:
  """
  Dictionary that remembers insertion order
  """

  def popitem(self, last: bool=True) -> tuple[_KT, _VT]:
    """
    Remove and return a (key, value) pair from the dictionary.
    """
    ...

  def move_to_end(self, key: _KT, last: bool=True) -> None:
    """
    Move an existing element to the end (or beginning if last is false).
    """
    ...

  def copy(self) -> OrderedDict:
    """
    A shallow copy of ordered dict.
    """
    ...

  def keys(self) -> _odict_keys[_KT, _VT]:
    """
    Return a set-like object providing a view on the dict's keys.
    """
    ...

  def items(self) -> _odict_items[_KT, _VT]:
    """
    Return a set-like object providing a view on the dict's items.
    """
    ...

  def values(self) -> _odict_values[_KT, _VT]:
    """
    Return an object providing a view on the dict's values.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: None=None) -> OrderedDict[_T, Any | None]:
    """
    Create a new ordered dictionary with keys from iterable and values set to value.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: _S) -> OrderedDict[_T, _S]:
    """
    Create a new ordered dictionary with keys from iterable and values set to value.
    """
    ...

  def setdefault(self, key: _KT, default: None=None) -> _T | None:
    """
    Insert key with a value of default if key is not in the dictionary.
    """
    ...

  def setdefault(self, key: _KT, default: _VT) -> _VT:
    """
    Insert key with a value of default if key is not in the dictionary.
    """
    ...

  def pop(self, key: _KT) -> _VT:
    """
    If the key is not found, return the default if given; otherwise, raise a KeyError.
    """
    ...

  def pop(self, key: _KT, default: _VT) -> _VT:
    """
    If the key is not found, return the default if given; otherwise, raise a KeyError.
    """
    ...

  def pop(self, key: _KT, default: _T) -> _VT | _T:
    """
    If the key is not found, return the default if given; otherwise, raise a KeyError.
    """
    ...

class defaultdict:
  """
  The default factory is called without arguments to produce a new value when a key is not present, in __getitem__ only. A defaultdict compares equal to a dict with the same items. All remaining arguments are treated the same as if they were passed to the dict constructor, including keyword arguments.
  """

  default_factory: Callable[[], _VT] | None
  """
  This attribute is used by the `defaultdict.__missing__` method; it is initialized from the first argument to the constructor, if present, or to `None`, if absent.
  """

  def copy(self) -> defaultdict:
    """
    D.copy() -> a shallow copy of D.
    """
    ...

class ChainMap:
  """
  A ChainMap groups multiple dicts (or other mappings) together to create a single, updateable view.
  """

  maps: list[MutableMapping[_KT, _VT]]
  """
  A user updateable list of mappings.  The list is ordered from first-searched to last-searched.  It is the only stored state and can be modified to change which mappings are searched.  The list should always contain at least one mapping.
  """

  def new_child(self, m: MutableMapping[_KT, _VT] | None=None) -> ChainMap:
    """
    New ChainMap with a new map followed by all previous maps. If no map is provided, an empty dict is used. Keyword arguments update the map or new empty dict.
    """
    ...

  parents: ChainMap
  """
  New ChainMap from maps[1:].
  """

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

  def setdefault(self, key: _KT, default: None=None) -> _T | None:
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
    Remove *key* from maps[0] and return its value. Raise KeyError if *key* not in maps[0].
    """
    ...

  def pop(self, key: _KT, default: _VT) -> _VT:
    """
    Remove *key* from maps[0] and return its value. Raise KeyError if *key* not in maps[0].
    """
    ...

  def pop(self, key: _KT, default: _T) -> _VT | _T:
    """
    Remove *key* from maps[0] and return its value. Raise KeyError if *key* not in maps[0].
    """
    ...

  def copy(self) -> ChainMap:
    """
    New ChainMap or subclass with a new copy of maps[0] and refs to maps[1:]
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], /) -> ChainMap[_T, Any | None]:
    """
    Create a new ChainMap with keys from iterable and values set to value.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T]) -> ChainMap[_T, Any | None]:
    """
    Create a new ChainMap with keys from iterable and values set to value.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: None, /) -> ChainMap[_T, Any | None]:
    """
    Create a new ChainMap with keys from iterable and values set to value.
    """
    ...

  def fromkeys(self, iterable: Iterable[_T], value: _S, /) -> ChainMap[_T, _S]:
    """
    Create a new ChainMap with keys from iterable and values set to value.
    """
    ...
