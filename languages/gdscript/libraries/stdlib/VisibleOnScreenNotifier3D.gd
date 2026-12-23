## A box-shaped region of 3D space that detects whether it is visible on screen.
class VisibleOnScreenNotifier3D extends VisualInstance3D:

  ## Returns `true` if the bounding box is on the screen.
  func is_on_screen() -> bool: pass

  ## Emitted when the `VisibleOnScreenNotifier3D` enters the screen.
  signal screen_entered()

  ## Emitted when the `VisibleOnScreenNotifier3D` exits the screen.
  signal screen_exited()

  ## The `VisibleOnScreenNotifier3D`'s bounding box.
  var aabb: AABB
