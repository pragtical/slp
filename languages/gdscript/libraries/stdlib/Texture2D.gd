## Texture for 2D and 3D.
class Texture2D extends Texture:

  ## Called when the entire `Texture2D` is requested to be drawn over a `CanvasItem`, with the top-left offset specified in `pos`. `modulate` specifies a multiplier for the colors being drawn, while `transpose` specifies whether drawing should be performed in column-major order instead of row-major order (resulting in 90-degree clockwise rotation).
  func _draw(to_canvas_item: RID, pos: Vector2, modulate: Color, transpose: bool) -> void: pass

  ## Called when the `Texture2D` is requested to be drawn onto `CanvasItem`'s specified `rect`. `modulate` specifies a multiplier for the colors being drawn, while `transpose` specifies whether drawing should be performed in column-major order instead of row-major order (resulting in 90-degree clockwise rotation).
  func _draw_rect(to_canvas_item: RID, rect: Rect2, tile: bool, modulate: Color, transpose: bool) -> void: pass

  ## Called when a part of the `Texture2D` specified by `src_rect`'s coordinates is requested to be drawn onto `CanvasItem`'s specified `rect`. `modulate` specifies a multiplier for the colors being drawn, while `transpose` specifies whether drawing should be performed in column-major order instead of row-major order (resulting in 90-degree clockwise rotation).
  func _draw_rect_region(to_canvas_item: RID, rect: Rect2, src_rect: Rect2, modulate: Color, transpose: bool, clip_uv: bool) -> void: pass

  ## Called when `get_format` is called.
  func _get_format() -> int: pass

  ## Called when the `Texture2D`'s height is queried.
  func _get_height() -> int: pass

  ## Called when `get_image` is called.
  func _get_image() -> Image: pass

  ## Called when `get_mipmap_count` is called.
  func _get_mipmap_count() -> int: pass

  ## Called when the `Texture2D`'s width is queried.
  func _get_width() -> int: pass

  ## Called when the presence of an alpha channel in the `Texture2D` is queried.
  func _has_alpha() -> bool: pass

  ## Called when `has_mipmaps` is called.
  func _has_mipmaps() -> bool: pass

  ## Called when a pixel's opaque state in the `Texture2D` is queried at the specified `(x, y)` position.
  func _is_pixel_opaque(x: int, y: int) -> bool: pass

  ## Creates a placeholder version of this resource (`PlaceholderTexture2D`).
  func create_placeholder() -> Resource: pass

  ## Draws the texture using a `CanvasItem` with the `RenderingServer` API at the specified `position`.
  func draw(canvas_item: RID, position: Vector2, modulate: Color = Color(1, 1, 1, 1), transpose: bool = false) -> void: pass

  ## Draws the texture using a `CanvasItem` with the `RenderingServer` API.
  func draw_rect(canvas_item: RID, rect: Rect2, tile: bool, modulate: Color = Color(1, 1, 1, 1), transpose: bool = false) -> void: pass

  ## Draws a part of the texture using a `CanvasItem` with the `RenderingServer` API.
  func draw_rect_region(canvas_item: RID, rect: Rect2, src_rect: Rect2, modulate: Color = Color(1, 1, 1, 1), transpose: bool = false, clip_uv: bool = true) -> void: pass

  ## Returns the image format of the texture.
  func get_format() -> int: pass

  ## Returns the texture height in pixels.
  func get_height() -> int: pass

  ## Returns an `Image` that is a copy of data from this `Texture2D` (a new `Image` is created each time). `Image`s can be accessed and manipulated directly.
  func get_image() -> Image: pass

  ## Returns the number of mipmaps of the texture.
  func get_mipmap_count() -> int: pass

  ## Returns the texture size in pixels.
  func get_size() -> Vector2: pass

  ## Returns the texture width in pixels.
  func get_width() -> int: pass

  ## Returns `true` if this `Texture2D` has an alpha channel.
  func has_alpha() -> bool: pass

  ## Returns `true` if the texture has mipmaps.
  func has_mipmaps() -> bool: pass
