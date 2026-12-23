"""
Removed in Python 3.12. Provides classes to represent module version numbers (one class for each style of version numbering). There are currently two such classes implemented: StrictVersion and LooseVersion.
"""

class Version:
  """
  Abstract base class for version numbering classes. Just provides constructor (__init__) and reproducer (__repr__), because those seem to be the same for all version numbering classes; and route rich comparisons to _cmp.
  """

  def parse(self, vstring: str) -> Version:
    """
    Process input using the syntax recognized by `Version`.
    """
    ...

class StrictVersion(Version):
  """
  Version numbering for anal retentives and software idealists. Implements the standard interface for version number classes as described above. A version number consists of two or three dot-separated numeric components, with an optional "pre-release" tag on the end. The pre-release tag consists of the letter 'a' or 'b' followed by a number.
  """

  version_re: Pattern[str]
  """
  Read `value.version_re` on a `StrictVersion` instance. The annotated type is `Pattern[str]`.
  """

  version: tuple[int, int, int]
  """
  Read `value.version` on a `StrictVersion` instance. The annotated type is `tuple[int, int, int]`.
  """

  prerelease: tuple[str, int] | None
  """
  Read `value.prerelease` on a `StrictVersion` instance. Handle `None` before using the value.
  """

  def parse(self, vstring: str) -> StrictVersion:
    """
    Process input using the syntax recognized by `StrictVersion`.
    """
    ...

class LooseVersion(Version):
  """
  Version numbering for anarchists and software realists. Implements the standard interface for version number classes as described above. A version number consists of a series of numbers, separated by either periods or strings of letters. When comparing version numbers, the numeric components will be compared numerically, and the alphabetic components lexically.
  """

  component_re: Pattern[str]
  """
  Read `value.component_re` on a `LooseVersion` instance. The annotated type is `Pattern[str]`.
  """

  vstring: str
  """
  Read `value.vstring` on a `LooseVersion` instance. The annotated type is `str`.
  """

  version: tuple[str | int, ...]
  """
  Read `value.version` on a `LooseVersion` instance. The annotated type is `tuple[str | int, ...]`.
  """

  def parse(self, vstring: str) -> LooseVersion:
    """
    Process input using the syntax recognized by `LooseVersion`.
    """
    ...
