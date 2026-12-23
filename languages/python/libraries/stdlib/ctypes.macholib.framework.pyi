"""
Generic framework path manipulation
"""

def framework_info(filename: str) -> _FrameworkInfo | None:
  """
  A framework name can take one of the following four forms: Location/Name.framework/Versions/SomeVersion/Name_Suffix Location/Name.framework/Versions/SomeVersion/Name Location/Name.framework/Name_Suffix Location/Name.framework/Name
  """
  ...
