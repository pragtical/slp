"""
This module contains functions that can read and write Python values in a binary format. The format is specific to Python, but independent of machine architecture issues.
"""

version: int
"""
Indicates the format that the module uses. Version 0 is the historical first version; subsequent versions add new features. Generally, a new version becomes the default when it is introduced.
"""

def dump(value: _Marshallable, file: SupportsWrite[bytes], version: int=6, /, *, allow_code: bool=True) -> None:
  """
  Write the value on the open file.
  """
  ...

def dumps(value: _Marshallable, version: int=6, /, *, allow_code: bool=True) -> bytes:
  """
  Return the bytes object that would be written to a file by dump(value, file).
  """
  ...

def dump(value: _Marshallable, file: SupportsWrite[bytes], version: int=5, /, *, allow_code: bool=True) -> None:
  """
  Write the value on the open file.
  """
  ...

def dumps(value: _Marshallable, version: int=5, /, *, allow_code: bool=True) -> bytes:
  """
  Return the bytes object that would be written to a file by dump(value, file).
  """
  ...

def dump(value: _Marshallable, file: SupportsWrite[bytes], version: int=4, /, *, allow_code: bool=True) -> None:
  """
  Write the value on the open file.
  """
  ...

def dumps(value: _Marshallable, version: int=4, /, *, allow_code: bool=True) -> bytes:
  """
  Return the bytes object that would be written to a file by dump(value, file).
  """
  ...

def dump(value: _Marshallable, file: SupportsWrite[bytes], version: int=4, /) -> None:
  """
  Write the value on the open file.
  """
  ...

def dumps(value: _Marshallable, version: int=4, /) -> bytes:
  """
  Return the bytes object that would be written to a file by dump(value, file).
  """
  ...

def load(file: SupportsRead[bytes], /, *, allow_code: bool=True) -> Any:
  """
  Read one value from the open file and return it.
  """
  ...

def loads(bytes: ReadableBuffer, /, *, allow_code: bool=True) -> Any:
  """
  Convert the bytes-like object to a value.
  """
  ...

def load(file: SupportsRead[bytes], /) -> Any:
  """
  Read one value from the open file and return it.
  """
  ...

def loads(bytes: ReadableBuffer, /) -> Any:
  """
  Convert the bytes-like object to a value.
  """
  ...
