"""
The password database.
"""

class struct_passwd:
  """
  Represents struct passwd in `pwd`. Returned by `pwd.getpwall()` and `pwd.getpwuid()`.
  """

  pw_name: str
  """
  Pw name exposed by `struct_passwd`. Read it from the instance as `obj.pw_name`.
  """

  pw_passwd: str
  """
  Pw passwd exposed by `struct_passwd`. Read it from the instance as `obj.pw_passwd`.
  """

  pw_uid: int
  """
  Pw uid exposed by `struct_passwd`. Read it from the instance as `obj.pw_uid`.
  """

  pw_gid: int
  """
  Pw gid exposed by `struct_passwd`. Read it from the instance as `obj.pw_gid`.
  """

  pw_gecos: str
  """
  Pw gecos exposed by `struct_passwd`. Read it from the instance as `obj.pw_gecos`.
  """

  pw_dir: str
  """
  Pw directory exposed by `struct_passwd`. Read it from the instance as `obj.pw_dir`.
  """

  pw_shell: str
  """
  Pw shell exposed by `struct_passwd`. Read it from the instance as `obj.pw_shell`.
  """

def getpwall() -> list[struct_passwd]:
  """
  Return a list of all available password database entries, in arbitrary order.
  """
  ...

def getpwuid(uid: int, /) -> struct_passwd:
  """
  Return the password database entry for the given numeric user ID.
  """
  ...

def getpwnam(name: str, /) -> struct_passwd:
  """
  Return the password database entry for the given user name.
  """
  ...
