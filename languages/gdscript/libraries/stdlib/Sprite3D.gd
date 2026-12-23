## 2D sprite node in a 3D world.
class Sprite3D extends SpriteBase3D:

  ## Emitted when the `frame` changes.
  signal frame_changed()

  ## Emitted when the `texture` changes.
  signal texture_changed()

  ## Current frame to display from sprite sheet. `hframes` or `vframes` must be greater than 1. This property is automatically adjusted when `hframes` or `vframes` are changed to keep pointing to the same visual frame (same column and row). If that's impossible, this value is reset to `0`.
  var frame: int

  ## Coordinates of the frame to display from sprite sheet. This is as an alias for the `frame` property. `hframes` or `vframes` must be greater than 1.
  var frame_coords: Vector2i

  ## The number of columns in the sprite sheet. When this property is changed, `frame` is adjusted so that the same visual frame is maintained (same row and column). If that's impossible, `frame` is reset to `0`.
  var hframes: int

  ## If `true`, the sprite will use `region_rect` and display only the specified part of its texture.
  var region_enabled: bool

  ## The region of the atlas texture to display. `region_enabled` must be `true`.
  var region_rect: Rect2

  ## `Texture2D` object to draw. If `GeometryInstance3D.material_override` is used, this will be overridden. The size information is still used.
  var texture: Texture2D

  ## The number of rows in the sprite sheet. When this property is changed, `frame` is adjusted so that the same visual frame is maintained (same row and column). If that's impossible, `frame` is reset to `0`.
  var vframes: int
