## Abstract base class for defining stylized boxes for UI elements.
class StyleBox extends Resource:
  ## Implement the backend hook for `draw`. Draws this stylebox using a canvas item identified by the given `RID`.
  func _draw(to_canvas_item: RID, rect: Rect2) -> void: pass
  ## Return the draw rect requested by Godot from this `StyleBox` implementation.
  func _get_draw_rect(rect: Rect2) -> Rect2: pass

  ## Virtual method to be implemented by the user. Returns a custom minimum size that the stylebox must respect when drawing. By default `get_minimum_size` only takes content margins into account. This method can be overridden to add another size restriction. A combination of the default behavior and the output of this method will be used, to account for both sizes.
  func _get_minimum_size() -> Vector2: pass
  ## Implement the backend hook for `test_mask`. Test a position in a rectangle, return whether it passes the mask test.
  func _test_mask(point: Vector2, rect: Rect2) -> bool: pass

  ## Draws this stylebox using a canvas item identified by the given `RID`.
  func draw(canvas_item: RID, rect: Rect2) -> void: pass

  ## Returns the default margin of the specified `Side`.
  func get_content_margin(margin: int) -> float: pass

  ## Returns the `CanvasItem` that handles its `CanvasItem.NOTIFICATION_DRAW` or `CanvasItem._draw` callback at this moment.
  func get_current_item_drawn() -> CanvasItem: pass

  ## Returns the content margin offset for the specified `Side`.
  func get_margin(margin: int) -> float: pass

  ## Returns the minimum size that this stylebox can be shrunk to.
  func get_minimum_size() -> Vector2: pass

  ## Returns the "offset" of a stylebox. This helper function returns a value equivalent to `Vector2(style.get_margin(MARGIN_LEFT), style.get_margin(MARGIN_TOP))`.
  func get_offset() -> Vector2: pass

  ## Sets the default value of the specified `Side` to `offset` pixels.
  func set_content_margin(margin: int, offset: float) -> void: pass

  ## Sets the default margin to `offset` pixels for all sides.
  func set_content_margin_all(offset: float) -> void: pass

  ## Test a position in a rectangle, return whether it passes the mask test.
  func test_mask(point: Vector2, rect: Rect2) -> bool: pass

  ## The bottom margin for the contents of this style box. Increasing this value reduces the space available to the contents from the bottom.
  var content_margin_bottom: float

  ## The left margin for the contents of this style box. Increasing this value reduces the space available to the contents from the left.
  var content_margin_left: float

  ## The right margin for the contents of this style box. Increasing this value reduces the space available to the contents from the right.
  var content_margin_right: float

  ## The top margin for the contents of this style box. Increasing this value reduces the space available to the contents from the top.
  var content_margin_top: float
