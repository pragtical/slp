## A node used to create a parallax scrolling background.
class ParallaxBackground extends CanvasLayer:

  ## Overrides `CanvasLayer.layer` on `ParallaxBackground`. Defaults to `-100`.
  var layer: int

  ## The base position offset for all `ParallaxLayer` children.
  var scroll_base_offset: Vector2

  ## The base motion scale for all `ParallaxLayer` children.
  var scroll_base_scale: Vector2

  ## If `true`, elements in `ParallaxLayer` child aren't affected by the zoom level of the camera.
  var scroll_ignore_camera_zoom: bool

  ## Top-left limits for scrolling to begin. If the camera is outside of this limit, the background will stop scrolling. Must be lower than `scroll_limit_end` to work.
  var scroll_limit_begin: Vector2

  ## Bottom-right limits for scrolling to end. If the camera is outside of this limit, the background will stop scrolling. Must be higher than `scroll_limit_begin` to work.
  var scroll_limit_end: Vector2

  ## The ParallaxBackground's scroll value. Calculated automatically when using a `Camera2D`, but can be used to manually manage scrolling when no camera is present.
  var scroll_offset: Vector2
