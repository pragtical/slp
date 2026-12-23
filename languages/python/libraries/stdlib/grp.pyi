"""
The group database.
"""

class struct_group:
  """
  Represents struct group in `grp`. Returned by `grp.getgrall()` and `grp.getgrgid()`.
  """

  gr_name: str
  """
  Gr name exposed by `struct_group`. Read it from the instance as `obj.gr_name`.
  """

  gr_passwd: str | None
  """
  Gr passwd exposed by `struct_group`. The value can be absent. Check for `None` before use.
  """

  gr_gid: int
  """
  Gr gid exposed by `struct_group`. Read it from the instance as `obj.gr_gid`.
  """

  gr_mem: list[str]
  """
  Gr mem exposed by `struct_group`. Read it from the instance as `obj.gr_mem`.
  """

def getgrall() -> list[struct_group]:
  """
  Return a list of all available group entries, in arbitrary order.
  """
  ...

def getgrgid(id: int) -> struct_group:
  """
  Return the group database entry for the given numeric group ID. `KeyError` is raised if the entry asked for cannot be found.
  """
  ...

def getgrnam(name: str) -> struct_group:
  """
  Return the group database entry for the given group name. `KeyError` is raised if the entry asked for cannot be found.
  """
  ...
