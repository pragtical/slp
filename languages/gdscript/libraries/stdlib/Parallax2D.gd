## A node used to create a parallax scrolling background.
class Parallax2D extends Node2D:

  ## Velocity at which the offset scrolls automatically, in pixels per second.
  var autoscroll: Vector2

  ## If `true`, this `Parallax2D` is offset by the current camera's position. If the `Parallax2D` is in a `CanvasLayer` separate from the current camera, it may be desired to match the value with `CanvasLayer.follow_viewport_enabled`.
  var follow_viewport: bool

  ## If `true`, `Parallax2D`'s position is not affected by the position of the camera.
  var ignore_camera_scroll: bool

  ## Top-left limits for scrolling to begin. If the camera is outside of this limit, the `Parallax2D` stops scrolling. Must be lower than `limit_end` minus the viewport size to work.
  var limit_begin: Vector2

  ## Bottom-right limits for scrolling to end. If the camera is outside of this limit, the `Parallax2D` will stop scrolling. Must be higher than `limit_begin` and the viewport size combined to work.
  var limit_end: Vector2

  ## Overrides `Node.physics_interpolation_mode` on `Parallax2D`. Defaults to `2`.
  var physics_interpolation_mode: int

  ## Repeats the `Texture2D` of each of this node's children and offsets them by this value. When scrolling, the node's position loops, giving the illusion of an infinite scrolling background if the values are larger than the screen size. If an axis is set to `0`, the `Texture2D` will not be repeated.
  var repeat_size: Vector2

  ## Overrides the amount of times the texture repeats. Each texture copy spreads evenly from the original by `repeat_size`. Useful for when zooming out with a camera.
  var repeat_times: int

  ## Offset used to scroll this `Parallax2D`. This value is updated automatically unless `ignore_camera_scroll` is `true`.
  var screen_offset: Vector2

  ## The `Parallax2D`'s offset. Similar to `screen_offset` and `Node2D.position`, but will not be overridden.
  var scroll_offset: Vector2

  ## Multiplier to the final `Parallax2D`'s offset. Can be used to simulate distance from the camera.
  var scroll_scale: Vector2
