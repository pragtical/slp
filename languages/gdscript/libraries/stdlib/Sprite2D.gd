## General-purpose sprite node.
class Sprite2D extends Node2D:

  ## Returns a `Rect2` representing the Sprite2D's boundary in local coordinates.
  func get_rect() -> Rect2: pass

  ## Returns `true` if the pixel at the given position is opaque, `false` otherwise. Also returns `false` if the given position is out of bounds or this sprite's `texture` is `null`. `pos` is in local coordinates.
  func is_pixel_opaque(pos: Vector2) -> bool: pass

  ## Emitted when the `frame` changes.
  signal frame_changed()

  ## Emitted when the `texture` changes.
  signal texture_changed()

  ## If `true`, texture is centered.
  var centered: bool

  ## If `true`, texture is flipped horizontally.
  var flip_h: bool

  ## If `true`, texture is flipped vertically.
  var flip_v: bool

  ## Current frame to display from sprite sheet. `hframes` or `vframes` must be greater than 1. This property is automatically adjusted when `hframes` or `vframes` are changed to keep pointing to the same visual frame (same column and row). If that's impossible, this value is reset to `0`.
  var frame: int

  ## Coordinates of the frame to display from sprite sheet. This is as an alias for the `frame` property. `hframes` or `vframes` must be greater than 1.
  var frame_coords: Vector2i

  ## The number of columns in the sprite sheet. When this property is changed, `frame` is adjusted so that the same visual frame is maintained (same row and column). If that's impossible, `frame` is reset to `0`.
  var hframes: int

  ## The texture's drawing offset.
  var offset: Vector2

  ## If `true`, texture is cut from a larger atlas texture. See `region_rect`.
  var region_enabled: bool

  ## If `true`, the area outside of the `region_rect` is clipped to avoid bleeding of the surrounding texture pixels. `region_enabled` must be `true`.
  var region_filter_clip_enabled: bool

  ## The region of the atlas texture to display. `region_enabled` must be `true`.
  var region_rect: Rect2

  ## `Texture2D` object to draw.
  var texture: Texture2D

  ## The number of rows in the sprite sheet. When this property is changed, `frame` is adjusted so that the same visual frame is maintained (same row and column). If that's impossible, `frame` is reset to `0`.
  var vframes: int
