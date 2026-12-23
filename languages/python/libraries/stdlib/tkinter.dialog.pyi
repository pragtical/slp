"""
Classic Tk dialog box, wrapping the tk_dialog script.
"""

DIALOG_ICON: str
"""
Declared as `DIALOG_ICON = 'questhead'`. Use the symbolic name because values can differ between platforms or releases.
"""

class Dialog(Widget):
  """
  A modal dialog box built from the classic (non-themed) Tk widgets.
  """

  widgetName: str
  """
  Read `value.widgetName` on a `Dialog` instance. The annotated type is `str`.
  """

  num: int
  """
  Read `value.num` on a `Dialog` instance. The annotated type is `int`.
  """

  def destroy(self) -> None:
    """
    Do nothing; the dialog window is already destroyed.
    """
    ...
