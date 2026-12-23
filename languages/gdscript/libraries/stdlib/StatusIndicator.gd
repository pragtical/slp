## Application status indicator (also known as notification area icon, or tray icon).
class StatusIndicator extends Node:

  ## Returns the status indicator rectangle in screen coordinates. If this status indicator is not visible, returns an empty `Rect2`.
  func get_rect() -> Rect2: pass

  ## Emitted when the status indicator is pressed.
  signal pressed(mouse_button: int, mouse_position: Vector2i)

  ## Status indicator icon.
  var icon: Texture2D

  ## Status indicator native popup menu. If this is set, the `pressed` signal is not emitted.
  var menu: NodePath

  ## Status indicator tooltip.
  var tooltip: String

  ## If `true`, the status indicator is visible.
  var visible: bool
