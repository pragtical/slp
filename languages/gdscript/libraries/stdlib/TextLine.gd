## Holds a line of text.
class TextLine extends RefCounted:

  ## Adds inline object to the text buffer, `key` must be unique. In the text, object is represented as `length` object replacement characters.
  func add_object(key: Variant, size: Vector2, inline_align: int = 5, length: int = 1, baseline: float = 0.0) -> bool: pass

  ## Adds text span and font to draw it.
  func add_string(text: String, font: Font, font_size: int, language: String = "", meta: Variant = null) -> bool: pass

  ## Clears text line (removes text and inline objects).
  func clear() -> void: pass

  ## Draw text into a canvas item at a given position, with `color`. `pos` specifies the top left corner of the bounding box. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw(canvas: RID, pos: Vector2, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draw text into a canvas item at a given position, with `color`. `pos` specifies the top left corner of the bounding box. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_outline(canvas: RID, pos: Vector2, outline_size: int = 1, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Duplicates this `TextLine`.
  func duplicate() -> TextLine: pass

  ## Returns the text writing direction inferred by the BiDi algorithm.
  func get_inferred_direction() -> int: pass

  ## Returns the text ascent (number of pixels above the baseline for horizontal layout or to the left of baseline for vertical).
  func get_line_ascent() -> float: pass

  ## Returns the text descent (number of pixels below the baseline for horizontal layout or to the right of baseline for vertical).
  func get_line_descent() -> float: pass

  ## Returns pixel offset of the underline below the baseline.
  func get_line_underline_position() -> float: pass

  ## Returns thickness of the underline.
  func get_line_underline_thickness() -> float: pass

  ## Returns width (for horizontal layout) or height (for vertical) of the text.
  func get_line_width() -> float: pass

  ## Returns bounding rectangle of the inline object.
  func get_object_rect(key: Variant) -> Rect2: pass

  ## Returns array of inline objects.
  func get_objects() -> Array: pass

  ## Returns TextServer buffer RID.
  func get_rid() -> RID: pass

  ## Returns size of the bounding box of the text.
  func get_size() -> Vector2: pass

  ## Returns `true` if an object with `key` is embedded in this line.
  func has_object(key: Variant) -> bool: pass

  ## Returns caret character offset at the specified pixel offset at the baseline. This function always returns a valid position.
  func hit_test(coords: float) -> int: pass

  ## Sets new size and alignment of embedded object.
  func resize_object(key: Variant, size: Vector2, inline_align: int = 5, baseline: float = 0.0) -> bool: pass

  ## Overrides BiDi for the structured text.
  func set_bidi_override(override: Array) -> void: pass

  ## Aligns text to the given tab-stops.
  func tab_align(tab_stops: PackedFloat32Array) -> void: pass

  ## Sets text alignment within the line as if the line was horizontal.
  var alignment: int

  ## Text writing direction.
  var direction: int

  ## Ellipsis character used for text clipping.
  var ellipsis_char: String

  ## Line alignment rules. For more info see `TextServer`.
  var flags: int

  ## Text orientation.
  var orientation: int

  ## If set to `true` text will display control characters.
  var preserve_control: bool

  ## If set to `true` text will display invalid characters.
  var preserve_invalid: bool

  ## The clipping behavior when the text exceeds the text line's set width.
  var text_overrun_behavior: int

  ## Text line width.
  var width: float
