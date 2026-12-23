"""
Word completion for GNU readline.
"""

class Completer:
  """
  Represents completer in `rlcompleter`. Use `complete`, `attr_matches` and `global_matches` to work with an instance.
  """

  def complete(self, text: str, state: int) -> str | None:
    """
    Return the next possible completion for 'text'.
    """
    ...

  def attr_matches(self, text: str) -> list[str]:
    """
    Compute matches when text contains a dot.
    """
    ...

  def global_matches(self, text: str) -> list[str]:
    """
    Compute matches when text is a simple name.
    """
    ...
