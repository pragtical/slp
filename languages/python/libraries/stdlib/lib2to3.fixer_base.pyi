"""
Removed in Python 3.13. Base class for fixers (optional, but recommended).
"""

class BaseFix:
  """
  Optional base class for fixers.
  """

  PATTERN: ClassVar[str | None]
  """
  Read `value.PATTERN` on a `BaseFix` instance. Handle `None` before using the value.
  """

  pattern: Incomplete | None
  """
  Read `value.pattern` on a `BaseFix` instance. Handle `None` before using the value.
  """

  pattern_tree: Incomplete | None
  """
  Read `value.pattern_tree` on a `BaseFix` instance. Handle `None` before using the value.
  """

  options: Incomplete | None
  """
  Read `value.options` on a `BaseFix` instance. Handle `None` before using the value.
  """

  filename: Incomplete | None
  """
  Read `value.filename` on a `BaseFix` instance. Handle `None` before using the value.
  """

  numbers: Incomplete
  """
  Read `value.numbers` on a `BaseFix` instance. The annotated type is `Incomplete`.
  """

  used_names: Incomplete
  """
  Read `value.used_names` on a `BaseFix` instance. The annotated type is `Incomplete`.
  """

  order: ClassVar[Literal['post', 'pre']]
  """
  Class attribute. Access it on the class with `lib2to3.fixer_base.BaseFix.order`.
  """

  explicit: ClassVar[bool]
  """
  Class attribute. Access it on the class with `lib2to3.fixer_base.BaseFix.explicit`.
  """

  run_order: ClassVar[int]
  """
  Class attribute. Access it on the class with `lib2to3.fixer_base.BaseFix.run_order`.
  """

  keep_line_order: ClassVar[bool]
  """
  Class attribute. Access it on the class with `lib2to3.fixer_base.BaseFix.keep_line_order`.
  """

  BM_compatible: ClassVar[bool]
  """
  Class attribute. Access it on the class with `lib2to3.fixer_base.BaseFix.BM_compatible`.
  """

  syms: Incomplete
  """
  Read `value.syms` on a `BaseFix` instance. The annotated type is `Incomplete`.
  """

  log: Incomplete
  """
  Read `value.log` on a `BaseFix` instance. The annotated type is `Incomplete`.
  """

  def compile_pattern(self) -> None:
    """
    Compiles self.PATTERN into self.pattern.
    """
    ...

  def set_filename(self, filename: StrPath) -> None:
    """
    Set the filename.
    """
    ...

  def match(self, node: _N) -> Literal[False] | dict[str, _N]:
    """
    Returns match for a given parse tree node.
    """
    ...

  def transform(self, node: Base, results: dict[str, Base]) -> Node | Leaf | None:
    """
    Returns the transformation for a given parse tree node.
    """
    ...

  def new_name(self, template: str='xxx_todo_changeme') -> str:
    """
    Return a string suitable for use as an identifier
    """
    ...

  first_log: bool
  """
  Read `value.first_log` on a `BaseFix` instance. The annotated type is `bool`.
  """

  def log_message(self, message: str) -> None:
    """
    Log message for `BaseFix`. For a `BaseFix` instance, call `obj.log_message(message)`.
    """
    ...

  def cannot_convert(self, node: Base, reason: str | None=None) -> None:
    """
    Warn the user that a given chunk of code is not valid Python 3, but that it cannot be converted automatically.
    """
    ...

  def warning(self, node: Base, reason: str) -> None:
    """
    Used for warning the user about possible uncertainty in the translation.
    """
    ...

  def start_tree(self, tree: Node, filename: StrPath) -> None:
    """
    Some fixers need to maintain tree-wide state. This method is called once, at the start of tree fix-up.
    """
    ...

  def finish_tree(self, tree: Node, filename: StrPath) -> None:
    """
    Some fixers need to maintain tree-wide state. This method is called once, at the conclusion of tree fix-up.
    """
    ...

class ConditionalFix(BaseFix):
  """
  Base class for fixers which not execute if an import is found.
  """

  skip_on: ClassVar[str | None]
  """
  Read `value.skip_on` on a `ConditionalFix` instance. Handle `None` before using the value.
  """

  def start_tree(self, tree: Node, filename: StrPath, /) -> None:
    """
    Some fixers need to maintain tree-wide state. This method is called once, at the start of tree fix-up.
    """
    ...

  def should_skip(self, node: Base) -> bool:
    """
    Should skip for `ConditionalFix`. For a `ConditionalFix` instance, call `obj.should_skip(node)`.
    """
    ...
