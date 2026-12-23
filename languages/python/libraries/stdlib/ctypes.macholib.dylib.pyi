"""
Generic dylib path manipulation
"""

def dylib_info(filename: str) -> _DylibInfo | None:
  """
  A dylib name can take one of the following four forms: Location/Name.SomeVersion_Suffix.dylib Location/Name.SomeVersion.dylib Location/Name_Suffix.dylib Location/Name.dylib
  """
  ...
