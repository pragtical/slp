"""
This module handles dialog boxes.
"""

class Dialog(Toplevel):
  """
  Class to open dialogs.
  """

  def body(self, master: Frame) -> Misc | None:
    """
    create dialog body.
    """
    ...

  def buttonbox(self) -> None:
    """
    add standard button box.
    """
    ...

  def ok(self, event: Event[Misc] | None=None) -> None:
    """
    Ok for `Dialog`. For a `Dialog` instance, call `obj.ok(event)`.
    """
    ...

  def cancel(self, event: Event[Misc] | None=None) -> None:
    """
    Cancel for `Dialog`. For a `Dialog` instance, call `obj.cancel(event)`.
    """
    ...

  def validate(self) -> bool:
    """
    validate the data
    """
    ...

  def apply(self) -> None:
    """
    process the data
    """
    ...

class SimpleDialog:
  """
  A simple modal dialog that displays the message *text* above a row of push buttons whose labels are given by *buttons*, and returns the index of the button the user presses. *default* is the index of the button activated by the Return key, *cancel* the index returned when the window is closed through the window manager, *title* the window title, and *class_* the Tk class name of the window.
  """

  def go(self) -> int | None:
    """
    Display the dialog, wait until the user presses a button or closes the window, and return the index of the chosen button.
    """
    ...

  def return_event(self, event: Event[Misc]) -> None:
    """
    Return event for `SimpleDialog`. For a `SimpleDialog` instance, call `obj.return_event(event)`.
    """
    ...

  def wm_delete_window(self) -> None:
    """
    Wm delete window using `SimpleDialog`. Use `simpledialog.SimpleDialog.wm_delete_window` from `tkinter.simpledialog`.
    """
    ...

  def done(self, num: int) -> None:
    """
    Done for `SimpleDialog`. For a `SimpleDialog` instance, call `obj.done(num)`.
    """
    ...

def askfloat(title: str | None, prompt: str, *, initialvalue: float | None=..., minvalue: float | None=..., maxvalue: float | None=..., parent: Misc | None=...) -> float | None:
  """
  get a float from the user
  """
  ...

def askinteger(title: str | None, prompt: str, *, initialvalue: int | None=..., minvalue: int | None=..., maxvalue: int | None=..., parent: Misc | None=...) -> int | None:
  """
  get an integer from the user
  """
  ...

def askstring(title: str | None, prompt: str, *, initialvalue: str | None=..., show: str | None=..., parent: Misc | None=...) -> str | None:
  """
  get a string from the user
  """
  ...
