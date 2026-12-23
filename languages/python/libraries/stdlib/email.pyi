"""
A package for parsing, handling, and generating email messages.
"""

def message_from_string(s: str) -> Message:
  """
  Parse a string into a Message object model.
  """
  ...

def message_from_string(s: str, _class: Callable[[], _MessageT]) -> _MessageT:
  """
  Parse a string into a Message object model.
  """
  ...

def message_from_string(s: str, _class: Callable[[], _MessageT]=..., *, policy: Policy[_MessageT]) -> _MessageT:
  """
  Parse a string into a Message object model.
  """
  ...

def message_from_bytes(s: bytes | bytearray) -> Message:
  """
  Parse a bytes string into a Message object model.
  """
  ...

def message_from_bytes(s: bytes | bytearray, _class: Callable[[], _MessageT]) -> _MessageT:
  """
  Parse a bytes string into a Message object model.
  """
  ...

def message_from_bytes(s: bytes | bytearray, _class: Callable[[], _MessageT]=..., *, policy: Policy[_MessageT]) -> _MessageT:
  """
  Parse a bytes string into a Message object model.
  """
  ...

def message_from_file(fp: IO[str]) -> Message:
  """
  Read a file and parse its contents into a Message object model.
  """
  ...

def message_from_file(fp: IO[str], _class: Callable[[], _MessageT]) -> _MessageT:
  """
  Read a file and parse its contents into a Message object model.
  """
  ...

def message_from_file(fp: IO[str], _class: Callable[[], _MessageT]=..., *, policy: Policy[_MessageT]) -> _MessageT:
  """
  Read a file and parse its contents into a Message object model.
  """
  ...

def message_from_binary_file(fp: IO[bytes]) -> Message:
  """
  Read a binary file and parse its contents into a Message object model.
  """
  ...

def message_from_binary_file(fp: IO[bytes], _class: Callable[[], _MessageT]) -> _MessageT:
  """
  Read a binary file and parse its contents into a Message object model.
  """
  ...

def message_from_binary_file(fp: IO[bytes], _class: Callable[[], _MessageT]=..., *, policy: Policy[_MessageT]) -> _MessageT:
  """
  Read a binary file and parse its contents into a Message object model.
  """
  ...
