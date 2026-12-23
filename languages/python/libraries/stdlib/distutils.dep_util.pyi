"""
Removed in Python 3.12. Import `distutils.dep_util` for dep util support. Its public interface includes `newer`, `newer_pairwise` and `newer_group`.
"""

def newer(source: StrOrBytesPath, target: StrOrBytesPath) -> bool | Literal[1]:
  """
  Return true if 'source' exists and is more recently modified than 'target', or if 'source' exists and 'target' doesn't. Return false if both exist and 'target' is the same age or younger than 'source'. Raise DistutilsFileError if 'source' does not exist.
  """
  ...

def newer_pairwise(sources: SupportsLenAndGetItem[_SourcesT], targets: SupportsLenAndGetItem[_TargetsT]) -> tuple[list[_SourcesT], list[_TargetsT]]:
  """
  Walk two filename lists in parallel, testing if each source is newer than its corresponding target. Return a pair of lists (sources, targets) where source is newer than target, according to the semantics of 'newer()'.
  """
  ...

def newer_group(sources: Iterable[StrOrBytesPath], target: StrOrBytesPath, missing: Literal['error', 'ignore', 'newer']='error') -> Literal[0, 1]:
  """
  Return true if 'target' is out-of-date with respect to any file listed in 'sources'. In other words, if 'target' exists and is newer than every file in 'sources', return false; otherwise return true.
  """
  ...
