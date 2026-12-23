## A rectangular region of 2D space that detects whether it is visible on screen.
class VisibleOnScreenNotifier2D extends Node2D:

  ## If `true`, the bounding rectangle is on the screen.
  func is_on_screen() -> bool: pass

  ## Emitted when the VisibleOnScreenNotifier2D enters the screen.
  signal screen_entered()

  ## Emitted when the VisibleOnScreenNotifier2D exits the screen.
  signal screen_exited()

  ## The VisibleOnScreenNotifier2D's bounding rectangle.
  var rect: Rect2

  ## If `true`, shows the rectangle area of `rect` in the editor with a translucent magenta fill. Unlike changing the visibility of the VisibleOnScreenNotifier2D, this does not affect the screen culling detection.
  var show_rect: bool
