"""
Removed in Python 3.13. Fixer for imports of itertools.(imap|ifilter|izip|ifilterfalse)
"""

class FixItertoolsImports:
  """
  Fixer for imports of itertools.(imap|ifilter|izip|ifilterfalse)
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_itertools_imports.FixItertoolsImports.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_itertools_imports.FixItertoolsImports.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for imports of itertools.(imap|ifilter|izip|ifilterfalse)
    """
    ...
