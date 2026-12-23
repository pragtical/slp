"""
Removed in Python 3.13. Mailcap file handling. See RFC 1524.
"""

def findmatch(caps: Mapping[str, list[_Cap]], MIMEtype: str, key: str='view', filename: str='/dev/null', plist: Sequence[str]=[]) -> tuple[str | None, _Cap | None]:
  """
  Find a match for a mailcap entry.
  """
  ...

def getcaps() -> dict[str, list[_Cap]]:
  """
  Return a dictionary containing the mailcap database.
  """
  ...
