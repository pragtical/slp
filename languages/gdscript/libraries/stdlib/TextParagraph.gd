## Holds a paragraph of text.
class TextParagraph extends RefCounted:

  ## Adds inline object to the text buffer, `key` must be unique. In the text, object is represented as `length` object replacement characters.
  func add_object(key: Variant, size: Vector2, inline_align: int = 5, length: int = 1, baseline: float = 0.0) -> bool: pass

  ## Adds text span and font to draw it.
  func add_string(text: String, font: Font, font_size: int, language: String = "", meta: Variant = null) -> bool: pass

  ## Clears text paragraph (removes text and inline objects).
  func clear() -> void: pass

  ## Removes dropcap.
  func clear_dropcap() -> void: pass

  ## Draw all lines of the text and drop cap into a canvas item at a given position, with `color`. `pos` specifies the top left corner of the bounding box. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw(canvas: RID, pos: Vector2, color: Color = Color(1, 1, 1, 1), dc_color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draw drop cap into a canvas item at a given position, with `color`. `pos` specifies the top left corner of the bounding box. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_dropcap(canvas: RID, pos: Vector2, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draw drop cap outline into a canvas item at a given position, with `color`. `pos` specifies the top left corner of the bounding box. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_dropcap_outline(canvas: RID, pos: Vector2, outline_size: int = 1, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draw single line of text into a canvas item at a given position, with `color`. `pos` specifies the top left corner of the bounding box. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_line(canvas: RID, pos: Vector2, line: int, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draw outline of the single line of text into a canvas item at a given position, with `color`. `pos` specifies the top left corner of the bounding box. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_line_outline(canvas: RID, pos: Vector2, line: int, outline_size: int = 1, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draw outlines of all lines of the text and drop cap into a canvas item at a given position, with `color`. `pos` specifies the top left corner of the bounding box. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_outline(canvas: RID, pos: Vector2, outline_size: int = 1, color: Color = Color(1, 1, 1, 1), dc_color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Duplicates this `TextParagraph`.
  func duplicate() -> TextParagraph: pass

  ## Returns number of lines used by dropcap.
  func get_dropcap_lines() -> int: pass

  ## Returns drop cap text buffer RID.
  func get_dropcap_rid() -> RID: pass

  ## Returns drop cap bounding box size.
  func get_dropcap_size() -> Vector2: pass

  ## Returns the text writing direction inferred by the BiDi algorithm.
  func get_inferred_direction() -> int: pass

  ## Returns the text line ascent (number of pixels above the baseline for horizontal layout or to the left of baseline for vertical).
  func get_line_ascent(line: int) -> float: pass

  ## Returns number of lines in the paragraph.
  func get_line_count() -> int: pass

  ## Returns the text line descent (number of pixels below the baseline for horizontal layout or to the right of baseline for vertical).
  func get_line_descent(line: int) -> float: pass

  ## Returns bounding rectangle of the inline object.
  func get_line_object_rect(line: int, key: Variant) -> Rect2: pass

  ## Returns array of inline objects in the line.
  func get_line_objects(line: int) -> Array: pass

  ## Returns character range of the line.
  func get_line_range(line: int) -> Vector2i: pass

  ## Returns TextServer line buffer RID.
  func get_line_rid(line: int) -> RID: pass

  ## Returns size of the bounding box of the line of text. Returned size is rounded up.
  func get_line_size(line: int) -> Vector2: pass

  ## Returns pixel offset of the underline below the baseline.
  func get_line_underline_position(line: int) -> float: pass

  ## Returns thickness of the underline.
  func get_line_underline_thickness(line: int) -> float: pass

  ## Returns width (for horizontal layout) or height (for vertical) of the line of text.
  func get_line_width(line: int) -> float: pass

  ## Returns the size of the bounding box of the paragraph, without line breaks.
  func get_non_wrapped_size() -> Vector2: pass

  ## Returns the character range of the paragraph.
  func get_range() -> Vector2i: pass

  ## Returns TextServer full string buffer RID.
  func get_rid() -> RID: pass

  ## Returns the size of the bounding box of the paragraph.
  func get_size() -> Vector2: pass

  ## Returns `true` if an object with `key` is embedded in this shaped text buffer.
  func has_object(key: Variant) -> bool: pass

  ## Returns caret character offset at the specified coordinates. This function always returns a valid position.
  func hit_test(coords: Vector2) -> int: pass

  ## Sets new size and alignment of embedded object.
  func resize_object(key: Variant, size: Vector2, inline_align: int = 5, baseline: float = 0.0) -> bool: pass

  ## Overrides BiDi for the structured text.
  func set_bidi_override(override: Array) -> void: pass

  ## Sets drop cap, overrides previously set drop cap. Drop cap (dropped capital) is a decorative element at the beginning of a paragraph that is larger than the rest of the text.
  func set_dropcap(text: String, font: Font, font_size: int, dropcap_margins: Rect2 = Rect2(0, 0, 0, 0), language: String = "") -> bool: pass

  ## Aligns paragraph to the given tab-stops.
  func tab_align(tab_stops: PackedFloat32Array) -> void: pass

  ## Paragraph horizontal alignment.
  var alignment: int

  ## Line breaking rules. For more info see `TextServer`.
  var break_flags: int

  ## Custom punctuation character list, used for word breaking. If set to empty string, server defaults are used.
  var custom_punctuation: String

  ## Text writing direction.
  var direction: int

  ## Ellipsis character used for text clipping.
  var ellipsis_char: String

  ## Line fill alignment rules.
  var justification_flags: int

  ## Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be negative.
  var line_spacing: float

  ## Limits the lines of text shown.
  var max_lines_visible: int

  ## Text orientation.
  var orientation: int

  ## If set to `true` text will display control characters.
  var preserve_control: bool

  ## If set to `true` text will display invalid characters.
  var preserve_invalid: bool

  ## The clipping behavior when the text exceeds the paragraph's set width.
  var text_overrun_behavior: int

  ## Paragraph width.
  var width: float
