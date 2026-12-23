## A parallax scrolling layer to be used with `ParallaxBackground`.
class ParallaxLayer extends Node2D:

  ## The interval, in pixels, at which the `ParallaxLayer` is drawn repeatedly. Useful for creating an infinitely scrolling background. If an axis is set to `0`, the `ParallaxLayer` will be drawn only once along that direction.
  var motion_mirroring: Vector2

  ## The ParallaxLayer's offset relative to the parent ParallaxBackground's `ParallaxBackground.scroll_offset`.
  var motion_offset: Vector2

  ## Multiplies the ParallaxLayer's motion. If an axis is set to `0`, it will not scroll.
  var motion_scale: Vector2

  ## Overrides `Node.physics_interpolation_mode` on `ParallaxLayer`. Defaults to `2`.
  var physics_interpolation_mode: int
