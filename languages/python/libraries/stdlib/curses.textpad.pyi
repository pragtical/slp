"""
Simple textbox editing widget with Emacs-like keybindings.
"""

def rectangle(win: window, uly: int, ulx: int, lry: int, lrx: int) -> None:
  """
  Draw a rectangle with corners at the provided upper-left and lower-right coordinates.
  """
  ...

class Textbox:
  """
  Ctrl-A Go to left edge of window. Ctrl-B Cursor left, wrapping to previous line if appropriate. Ctrl-D Delete character under cursor. Ctrl-E Go to right edge (stripspaces off) or end of line (stripspaces on). Ctrl-F Cursor right, wrapping to next line when appropriate. Ctrl-G Terminate, returning the window contents. Ctrl-H Delete character backward.
  """

  stripspaces: bool
  """
  This attribute is a flag which controls the interpretation of blanks in the window.  When it is on, trailing blanks on each line are ignored; any cursor motion that would land the cursor on a trailing blank goes to the end of that line instead, and trailing blanks are stripped when the window contents are gathered.
  """

  def edit(self, validate: Callable[[int], int] | None=None) -> str:
    """
    Edit in the widget window and collect the results.
    """
    ...

  def do_command(self, ch: str | int) -> None:
    """
    Process a single editing command.
    """
    ...

  def gather(self) -> str:
    """
    Collect and return the contents of the window.
    """
    ...
