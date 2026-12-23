"""
Removed in Python 3.13. Interface to Sun’s NIS (Yellow Pages).
"""

def cat(map: str, domain: str=...) -> dict[str, str]:
  """
  Return a dictionary mapping *key* to *value* such that `match(key, mapname)==value`. Note that both keys and values of the dictionary are arbitrary arrays of bytes.
  """
  ...

def get_default_domain() -> str:
  """
  Return the system default NIS domain.
  """
  ...

def maps(domain: str=...) -> list[str]:
  """
  Return a list of all valid maps.
  """
  ...

def match(key: str, map: str, domain: str=...) -> str:
  """
  Return the match for *key* in map *mapname*, or raise an error (`nis.error`) if there is none. Both should be strings, *key* is 8-bit clean. Return value is an arbitrary array of bytes (may contain `NULL` and other joys).
  """
  ...

class error(Exception):
  """
  An error raised when a NIS function returns an error code.
  """
