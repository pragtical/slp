"""
Removed in Python 3.13. The shadow password database.
"""

class struct_spwd:
  """
  Represents struct spwd in `spwd`. Returned by `spwd.getspall()` and `spwd.getspnam()`.
  """

  sp_namp: str
  """
  Sp namp exposed by `struct_spwd`. Read it from the instance as `obj.sp_namp`.
  """

  sp_pwdp: str
  """
  Sp pwdp exposed by `struct_spwd`. Read it from the instance as `obj.sp_pwdp`.
  """

  sp_lstchg: int
  """
  Sp lstchg exposed by `struct_spwd`. Read it from the instance as `obj.sp_lstchg`.
  """

  sp_min: int
  """
  Sp minimum exposed by `struct_spwd`. Read it from the instance as `obj.sp_min`.
  """

  sp_max: int
  """
  Sp maximum exposed by `struct_spwd`. Read it from the instance as `obj.sp_max`.
  """

  sp_warn: int
  """
  Sp warn exposed by `struct_spwd`. Read it from the instance as `obj.sp_warn`.
  """

  sp_inact: int
  """
  Sp inact exposed by `struct_spwd`. Read it from the instance as `obj.sp_inact`.
  """

  sp_expire: int
  """
  Sp expire exposed by `struct_spwd`. Read it from the instance as `obj.sp_expire`.
  """

  sp_flag: int
  """
  Sp flag exposed by `struct_spwd`. Read it from the instance as `obj.sp_flag`.
  """

  sp_nam: str
  """
  Sp nam exposed by `struct_spwd`. Read it from the instance as `obj.sp_nam`.
  """

  sp_pwd: str
  """
  Sp pwd exposed by `struct_spwd`. Read it from the instance as `obj.sp_pwd`.
  """

def getspall() -> list[struct_spwd]:
  """
  Return a list of all available shadow password database entries, in arbitrary order.
  """
  ...

def getspnam(arg: str, /) -> struct_spwd:
  """
  Return the shadow password database entry for the given user name.
  """
  ...
