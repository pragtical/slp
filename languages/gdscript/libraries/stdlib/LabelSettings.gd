## Provides common settings to customize the text in a `Label`.
class LabelSettings extends Resource:

  ## Adds a new stacked outline to the label at the given `index`. If `index` is `-1`, the new stacked outline will be added at the end of the list.
  func add_stacked_outline(index: int = -1) -> void: pass

  ## Adds a new stacked shadow to the label at the given `index`. If `index` is `-1`, the new stacked shadow will be added at the end of the list.
  func add_stacked_shadow(index: int = -1) -> void: pass

  ## Returns the color of the stacked outline at `index`.
  func get_stacked_outline_color(index: int) -> Color: pass

  ## Returns the size of the stacked outline at `index`.
  func get_stacked_outline_size(index: int) -> int: pass

  ## Returns the color of the stacked shadow at `index`.
  func get_stacked_shadow_color(index: int) -> Color: pass

  ## Returns the offset of the stacked shadow at `index`.
  func get_stacked_shadow_offset(index: int) -> Vector2: pass

  ## Returns the outline size of the stacked shadow at `index`.
  func get_stacked_shadow_outline_size(index: int) -> int: pass

  ## Moves the stacked outline at index `from_index` to the given position `to_position` in the array.
  func move_stacked_outline(from_index: int, to_position: int) -> void: pass

  ## Moves the stacked shadow at index `from_index` to the given position `to_position` in the array.
  func move_stacked_shadow(from_index: int, to_position: int) -> void: pass

  ## Removes the stacked outline at index `index`.
  func remove_stacked_outline(index: int) -> void: pass

  ## Removes the stacked shadow at index `index`.
  func remove_stacked_shadow(index: int) -> void: pass

  ## Sets the color of the stacked outline identified by the given `index` to `color`.
  func set_stacked_outline_color(index: int, color: Color) -> void: pass

  ## Sets the size of the stacked outline identified by the given `index` to `size`.
  func set_stacked_outline_size(index: int, size: int) -> void: pass

  ## Sets the color of the stacked shadow identified by the given `index` to `color`.
  func set_stacked_shadow_color(index: int, color: Color) -> void: pass

  ## Sets the offset of the stacked shadow identified by the given `index` to `offset`.
  func set_stacked_shadow_offset(index: int, offset: Vector2) -> void: pass

  ## Sets the outline size of the stacked shadow identified by the given `index` to `size`.
  func set_stacked_shadow_outline_size(index: int, size: int) -> void: pass

  ## `Font` used for the text.
  var font: Font

  ## Color of the text.
  var font_color: Color

  ## Size of the text.
  var font_size: int

  ## Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be negative.
  var line_spacing: float

  ## The color of the outline.
  var outline_color: Color

  ## Text outline size.
  var outline_size: int

  ## Vertical space between paragraphs. Added on top of `line_spacing`.
  var paragraph_spacing: float

  ## Color of the shadow effect. If alpha is `0`, no shadow will be drawn.
  var shadow_color: Color

  ## Offset of the shadow effect, in pixels.
  var shadow_offset: Vector2

  ## Size of the shadow effect.
  var shadow_size: int

  ## The number of stacked outlines.
  var stacked_outline_count: int

  ## The color of the outline at `index`.
  var stacked_outline_{index}/color: Color

  ## The size of the outline at `index`.
  var stacked_outline_{index}/size: int

  ## The number of stacked shadows.
  var stacked_shadow_count: int

  ## The color of the shadow at `index`.
  var stacked_shadow_{index}/color: Color

  ## The offset of the shadow at `index`.
  var stacked_shadow_{index}/offset: Vector2

  ## The size of the shadow outline at `index`.
  var stacked_shadow_{index}/outline_size: int
