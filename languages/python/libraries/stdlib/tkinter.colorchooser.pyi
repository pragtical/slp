"""
Interface to the native Tk color selection dialog.
"""

class Chooser(Dialog):
  """
  Create a dialog for the tk_chooseColor command.
  """

  command: ClassVar[str]
  """
  Class attribute. Access it on the class with `tkinter.colorchooser.Chooser.command`.
  """

def askcolor(color: str | bytes | None=None, *, initialcolor: str=..., parent: Misc=..., title: str=...) -> tuple[None, None] | tuple[tuple[int, int, int], str]:
  """
  Display dialog window for selection of a color.
  """
  ...
