## Camera node for 2D scenes.
class Camera2D extends Node2D:

  ## Aligns the camera to the tracked node.
  func align() -> void: pass

  ## Forces the camera to update scroll immediately.
  func force_update_scroll() -> void: pass

  ## Returns the specified `Side`'s margin. See also `drag_bottom_margin`, `drag_top_margin`, `drag_left_margin`, and `drag_right_margin`.
  func get_drag_margin(margin: int) -> float: pass

  ## Returns the camera limit for the specified `Side`. See also `limit_bottom`, `limit_top`, `limit_left`, and `limit_right`.
  func get_limit(margin: int) -> int: pass

  ## Returns the center of the screen from this camera's point of view, in global coordinates.
  func get_screen_center_position() -> Vector2: pass

  ## Returns the current screen rotation from this camera's point of view.
  func get_screen_rotation() -> float: pass

  ## Returns this camera's target position, in global coordinates.
  func get_target_position() -> Vector2: pass

  ## Returns `true` if this `Camera2D` is the active camera (see `Viewport.get_camera_2d`).
  func is_current() -> bool: pass

  ## Forces this `Camera2D` to become the current active one. `enabled` must be `true`.
  func make_current() -> void: pass

  ## Sets the camera's position immediately to its current smoothing destination.
  func reset_smoothing() -> void: pass

  ## Sets the specified `Side`'s margin. See also `drag_bottom_margin`, `drag_top_margin`, `drag_left_margin`, and `drag_right_margin`.
  func set_drag_margin(margin: int, drag_margin: float) -> void: pass

  ## Sets the camera limit for the specified `Side`. See also `limit_bottom`, `limit_top`, `limit_left`, and `limit_right`.
  func set_limit(margin: int, limit: int) -> void: pass

  ## The Camera2D's anchor point.
  var anchor_mode: int

  ## The custom `Viewport` node attached to the `Camera2D`. If `null` or not a `Viewport`, uses the default viewport instead.
  var custom_viewport: Node

  ## Bottom margin needed to drag the camera. A value of `1` makes the camera move only when reaching the bottom edge of the screen.
  var drag_bottom_margin: float

  ## If `true`, the camera only moves when reaching the horizontal (left and right) drag margins. If `false`, the camera moves horizontally regardless of margins.
  var drag_horizontal_enabled: bool

  ## The relative horizontal drag offset of the camera between the right (`-1`) and left (`1`) drag margins.
  var drag_horizontal_offset: float

  ## Left margin needed to drag the camera. A value of `1` makes the camera move only when reaching the left edge of the screen.
  var drag_left_margin: float

  ## Right margin needed to drag the camera. A value of `1` makes the camera move only when reaching the right edge of the screen.
  var drag_right_margin: float

  ## Top margin needed to drag the camera. A value of `1` makes the camera move only when reaching the top edge of the screen.
  var drag_top_margin: float

  ## If `true`, the camera only moves when reaching the vertical (top and bottom) drag margins. If `false`, the camera moves vertically regardless of the drag margins.
  var drag_vertical_enabled: bool

  ## The relative vertical drag offset of the camera between the bottom (`-1`) and top (`1`) drag margins.
  var drag_vertical_offset: float

  ## If `true`, draws the camera's drag margin rectangle in the editor.
  var editor_draw_drag_margin: bool

  ## If `true`, draws the camera's limits rectangle in the editor.
  var editor_draw_limits: bool

  ## If `true`, draws the camera's screen rectangle in the editor.
  var editor_draw_screen: bool

  ## Controls whether the camera can be active or not. If `true`, the `Camera2D` will become the main camera when it enters the scene tree and there is no active camera currently (see `Viewport.get_camera_2d`).
  var enabled: bool

  ## If `true`, the camera's rendered view is not affected by its `Node2D.rotation` and `Node2D.global_rotation`.
  var ignore_rotation: bool

  ## Bottom scroll limit in pixels. The camera stops moving when reaching this value, but `offset` can push the view past the limit.
  var limit_bottom: int

  ## If `true`, the limits will be enabled. Disabling this will allow the camera to focus anywhere, when the four `limit_*` properties will not work.
  var limit_enabled: bool

  ## Left scroll limit in pixels. The camera stops moving when reaching this value, but `offset` can push the view past the limit.
  var limit_left: int

  ## Right scroll limit in pixels. The camera stops moving when reaching this value, but `offset` can push the view past the limit.
  var limit_right: int

  ## If `true`, the camera smoothly stops when reaches its limits.
  var limit_smoothed: bool

  ## Top scroll limit in pixels. The camera stops moving when reaching this value, but `offset` can push the view past the limit.
  var limit_top: int

  ## The camera's relative offset. Useful for looking around or camera shake animations. The offsetted camera can go past the limits defined in `limit_top`, `limit_bottom`, `limit_left` and `limit_right`.
  var offset: Vector2

  ## If `true`, the camera's view smoothly moves towards its target position at `position_smoothing_speed`.
  var position_smoothing_enabled: bool

  ## Speed in pixels per second of the camera's smoothing effect when `position_smoothing_enabled` is `true`.
  var position_smoothing_speed: float

  ## The camera's process callback.
  var process_callback: int

  ## If `true`, the camera's view smoothly rotates, via asymptotic smoothing, to align with its target rotation at `rotation_smoothing_speed`.
  var rotation_smoothing_enabled: bool

  ## The angular, asymptotic speed of the camera's rotation smoothing effect when `rotation_smoothing_enabled` is `true`.
  var rotation_smoothing_speed: float

  ## The camera's zoom. Higher values are more zoomed in. For example, a zoom of `Vector2(2.0, 2.0)` will be twice as zoomed in on each axis (the view covers an area four times smaller). In contrast, a zoom of `Vector2(0.5, 0.5)` will be twice as zoomed out on each axis (the view covers an area four times larger). The X and Y components should generally always be set to the same value, unless you wish to stretch the camera view.
  var zoom: Vector2

  ## The camera's position is fixed so that the top-left corner is always at the origin.
  const ANCHOR_MODE_FIXED_TOP_LEFT = 0

  ## The camera's position takes into account vertical/horizontal offsets and the screen size.
  const ANCHOR_MODE_DRAG_CENTER = 1

  ## The camera updates during physics frames (see `Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS`).
  const CAMERA2D_PROCESS_PHYSICS = 0

  ## The camera updates during process frames (see `Node.NOTIFICATION_INTERNAL_PROCESS`).
  const CAMERA2D_PROCESS_IDLE = 1
