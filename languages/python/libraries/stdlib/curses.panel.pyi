"""
A panel stack extension that adds depth to  curses windows.
"""

version: str
"""
A bytes object representing the current version of the module.
"""

class error(Exception):
  """
  Exception raised when a curses panel library function returns an error.
  """

class panel:
  """
  Panel objects, as returned by `new_panel` above, are windows with a stacking order.  There's always a window associated with a panel which determines the content, while the panel methods are responsible for the window's depth in the panel stack.
  """

  def above(self) -> panel:
    """
    Returns the panel above the current panel.
    """
    ...

  def below(self) -> panel:
    """
    Returns the panel below the current panel.
    """
    ...

  def bottom(self) -> None:
    """
    Push the panel to the bottom of the stack.
    """
    ...

  def hidden(self) -> bool:
    """
    Returns `True` if the panel is hidden (not visible), `False` otherwise.
    """
    ...

  def hide(self) -> None:
    """
    Hide the panel. This does not delete the object, it just makes the window on screen invisible.
    """
    ...

  def move(self, y: int, x: int, /) -> None:
    """
    Move the panel to the screen coordinates `(y, x)`.
    """
    ...

  def replace(self, win: window, /) -> None:
    """
    Change the window associated with the panel to the window *win*.
    """
    ...

  def set_userptr(self, obj: object, /) -> None:
    """
    Set the panel's user pointer to *obj*. This is used to associate an arbitrary piece of data with the panel, and can be any Python object.
    """
    ...

  def show(self) -> None:
    """
    Display the panel (which might have been hidden), placing it on top of the panel stack.
    """
    ...

  def top(self) -> None:
    """
    Push panel to the top of the stack.
    """
    ...

  def userptr(self) -> object:
    """
    Returns the user pointer for the panel.  This might be any Python object.
    """
    ...

  def window(self) -> window:
    """
    Returns the window object associated with the panel.
    """
    ...

def bottom_panel() -> panel:
  """
  Returns the bottom panel in the panel stack.
  """
  ...

def new_panel(win: window, /) -> panel:
  """
  Returns a panel object, associating it with the given window *win* and placing the new panel on top of the panel stack.  Be aware that you need to keep the returned panel object referenced explicitly.  If you don't, the panel object is garbage collected and removed from the panel stack.
  """
  ...

def top_panel() -> panel:
  """
  Returns the top panel in the panel stack.
  """
  ...

def update_panels() -> panel:
  """
  Updates the virtual screen after changes in the panel stack. This does not call
  """
  ...
