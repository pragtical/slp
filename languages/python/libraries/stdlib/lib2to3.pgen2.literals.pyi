"""
Removed in Python 3.13. Safely evaluate Python string literals without using eval().
"""

simple_escapes: dict[str, str]
"""
Access `lib2to3.pgen2.literals.simple_escapes` as a `dict[str, str]` value after importing `lib2to3.pgen2.literals`.
"""

def escape(m: Match[str]) -> str:
  """
  Escape for `literals`. For a `literals` instance, call `obj.escape(m)`.
  """
  ...

def evalString(s: str) -> str:
  """
  Eval string for `literals`. For a `literals` instance, call `obj.evalString(s)`.
  """
  ...

def test() -> None:
  """
  Test using `literals`. Use `literals.test` from `lib2to3.pgen2.literals`.
  """
  ...
