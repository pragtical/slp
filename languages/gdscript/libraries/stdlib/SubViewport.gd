## An interface to a game world that doesn't create a window or draw to the screen directly.
class SubViewport extends Viewport:

  ## The clear mode when the sub-viewport is used as a render target.
  var render_target_clear_mode: int

  ## The update mode when the sub-viewport is used as a render target.
  var render_target_update_mode: int

  ## The width and height of the sub-viewport. Must be set to a value greater than or equal to 2 pixels on both dimensions. Otherwise, nothing will be displayed.
  var size: Vector2i

  ## The 2D size override of the sub-viewport. If either the width or height is `0`, the override is disabled.
  var size_2d_override: Vector2i

  ## If `true`, the 2D size override affects stretch as well.
  var size_2d_override_stretch: bool

  ## The number of view layers we are rendering to. Set this to `2` to enable stereo rendering.
  var view_count: int

  ## Always clear the render target before drawing.
  const CLEAR_MODE_ALWAYS = 0

  ## Never clear the render target.
  const CLEAR_MODE_NEVER = 1

  ## Clear the render target on the next frame, then switch to `CLEAR_MODE_NEVER`.
  const CLEAR_MODE_ONCE = 2

  ## Do not update the render target.
  const UPDATE_DISABLED = 0

  ## Update the render target once, then switch to `UPDATE_DISABLED`.
  const UPDATE_ONCE = 1

  ## Update the render target only when it is visible. This is the default value.
  const UPDATE_WHEN_VISIBLE = 2

  ## Update the render target only when its parent is visible.
  const UPDATE_WHEN_PARENT_VISIBLE = 3

  ## Always update the render target.
  const UPDATE_ALWAYS = 4
