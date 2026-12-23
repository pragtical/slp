"""
plistlib.py -- a tool to generate and parse MacOSX .plist files.
"""

class PlistFormat(Enum):
  """
  Extends `Enum` for plist format. Pass to `plistlib.load()` and `plistlib.loads()`.
  """

  FMT_XML: int
  """
  Declared as `FMT_XML = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  FMT_BINARY: int
  """
  Declared as `FMT_BINARY = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

FMT_XML: PlistFormat.FMT_XML
"""
Declared as `FMT_XML = PlistFormat.FMT_XML`. Use the symbolic name because values can differ between platforms or releases.
"""

FMT_BINARY: PlistFormat.FMT_BINARY
"""
Declared as `FMT_BINARY = PlistFormat.FMT_BINARY`. Use the symbolic name because values can differ between platforms or releases.
"""

def load(fp: IO[bytes], *, fmt: PlistFormat | None=None, dict_type: type[MutableMapping[str, Any]]=..., aware_datetime: bool=False) -> Any:
  """
  Read a .plist file. 'fp' should be a readable and binary file object. Return the unpacked root object (which usually is a dictionary).
  """
  ...

def loads(value: ReadableBuffer | str, *, fmt: PlistFormat | None=None, dict_type: type[MutableMapping[str, Any]]=..., aware_datetime: bool=False) -> Any:
  """
  Read a .plist file from a bytes object. Return the unpacked root object (which usually is a dictionary).
  """
  ...

def load(fp: IO[bytes], *, fmt: PlistFormat | None=None, dict_type: type[MutableMapping[str, Any]]=...) -> Any:
  """
  Read a .plist file. 'fp' should be a readable and binary file object. Return the unpacked root object (which usually is a dictionary).
  """
  ...

def loads(value: ReadableBuffer, *, fmt: PlistFormat | None=None, dict_type: type[MutableMapping[str, Any]]=...) -> Any:
  """
  Read a .plist file from a bytes object. Return the unpacked root object (which usually is a dictionary).
  """
  ...

def dump(value: Mapping[str, Any] | list[Any] | tuple[Any, ...] | str | bool | float | bytes | bytearray | datetime, fp: IO[bytes], *, fmt: PlistFormat=..., sort_keys: bool=True, skipkeys: bool=False, aware_datetime: bool=False) -> None:
  """
  Write 'value' to a .plist file. 'fp' should be a writable, binary file object.
  """
  ...

def dumps(value: Mapping[str, Any] | list[Any] | tuple[Any, ...] | str | bool | float | bytes | bytearray | datetime, *, fmt: PlistFormat=..., skipkeys: bool=False, sort_keys: bool=True, aware_datetime: bool=False) -> bytes:
  """
  Return a bytes object with the contents for a .plist file.
  """
  ...

def dump(value: Mapping[str, Any] | list[Any] | tuple[Any, ...] | str | bool | float | bytes | bytearray | datetime, fp: IO[bytes], *, fmt: PlistFormat=..., sort_keys: bool=True, skipkeys: bool=False) -> None:
  """
  Write 'value' to a .plist file. 'fp' should be a writable, binary file object.
  """
  ...

def dumps(value: Mapping[str, Any] | list[Any] | tuple[Any, ...] | str | bool | float | bytes | bytearray | datetime, *, fmt: PlistFormat=..., skipkeys: bool=False, sort_keys: bool=True) -> bytes:
  """
  Return a bytes object with the contents for a .plist file.
  """
  ...

class UID:
  """
  Wraps an `int`.  This is used when reading or writing NSKeyedArchiver encoded data, which contains UID (see PList manual).
  """

  data: int
  """
  Int value of the UID.  It must be in the range `0 <= data < 2**64`.
  """

class InvalidFileException(ValueError):
  """
  Raised when a file cannot be parsed.
  """
