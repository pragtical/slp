"""
Base class for the Tk common dialogs.
"""

class Dialog:
  """
  Represents dialog in `tkinter.commondialog`. Use `show` to work with an instance.
  """

  command: ClassVar[str | None]
  """
  Read `value.command` on a `Dialog` instance. Handle `None` before using the value.
  """

  master: Misc | None
  """
  Read `value.master` on a `Dialog` instance. Handle `None` before using the value.
  """

  options: Mapping[str, Any]
  """
  Read `value.options` on a `Dialog` instance. The annotated type is `Mapping[str, Any]`.
  """

  def show(self, **options: Any) -> Any:
    """
    Render the Dialog window.
    """
    ...
