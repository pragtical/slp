"""
Drag-and-drop support for Tkinter.
"""

class DndHandler:
  """
  The *DndHandler* class handles drag-and-drop events tracking Motion and ButtonRelease events on the root of the event widget.
  """

  root: ClassVar[Tk | None]
  """
  Read `value.root` on a `DndHandler` instance. Handle `None` before using the value.
  """

  def cancel(self, event: Event[Misc] | None=None) -> None:
    """
    Cancel the drag-and-drop process.
    """
    ...

  def finish(self, event: Event[Misc] | None, commit: int=0) -> None:
    """
    Execute end of drag-and-drop functions.
    """
    ...

  def on_motion(self, event: Event[Misc]) -> None:
    """
    Inspect area below mouse for target objects while a drag is performed.
    """
    ...

  def on_release(self, event: Event[Misc]) -> None:
    """
    Signal end of drag when the release pattern is triggered.
    """
    ...

def dnd_start(source: _DndSource, event: Event[Misc]) -> DndHandler | None:
  """
  Factory function for the drag-and-drop process. Return the `DndHandler` instance managing the drag, or `None` if a drag could not be started.
  """
  ...
