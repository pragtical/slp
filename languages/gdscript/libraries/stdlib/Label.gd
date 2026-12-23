## A control for displaying plain text.
class Label extends Control:

  ## Returns the bounding rectangle of the character at position `pos` in the label's local coordinate system. If the character is a non-visual character or `pos` is outside the valid range, an empty `Rect2` is returned. If the character is a part of a composite grapheme, the bounding rectangle of the whole grapheme is returned.
  func get_character_bounds(pos: int) -> Rect2: pass

  ## Returns the number of lines of text the Label has.
  func get_line_count() -> int: pass

  ## Returns the height of the line `line`.
  func get_line_height(line: int = -1) -> int: pass

  ## Returns the font size that is currently used for rendering. When `resize_font_to_fit` is enabled, this returns the automatically calculated font size. Otherwise, it returns the theme font size.
  func get_rendered_font_size() -> int: pass

  ## Returns the total number of printable characters in the text (excluding spaces and newlines).
  func get_total_character_count() -> int: pass

  ## Returns the number of lines shown. Useful if the `Label`'s height cannot currently display all lines.
  func get_visible_line_count() -> int: pass

  ## If set to something other than `TextServer.AUTOWRAP_OFF`, the text gets wrapped inside the node's bounding rectangle. If you resize the node, it will change its height automatically to show all the text.
  var autowrap_mode: int

  ## Autowrap space trimming flags. See `TextServer.BREAK_TRIM_START_EDGE_SPACES` and `TextServer.BREAK_TRIM_END_EDGE_SPACES` for more info.
  var autowrap_trim_flags: int

  ## If `true`, the Label only shows the text that fits inside its bounding rectangle and will clip text horizontally.
  var clip_text: bool

  ## Ellipsis character used for text clipping.
  var ellipsis_char: String

  ## Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
  var horizontal_alignment: int

  ## Line fill alignment rules.
  var justification_flags: int

  ## A `LabelSettings` resource that can be shared between multiple `Label` nodes. Takes priority over theme properties.
  var label_settings: LabelSettings

  ## Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## The number of the lines ignored and not displayed from the start of the `text` value.
  var lines_skipped: int

  ## Limits the lines of text the node shows on screen.
  var max_lines_visible: int

  ## The maximum font size used when `resize_font_to_fit` is enabled. If `minimum_font_size` is greater than `maximum_font_size`, the minimum font size takes precedence.
  var maximum_font_size: int

  ## The minimum font size used when `resize_font_to_fit` is enabled. Also determines the minimum vertical size of this `Label`, potentially used by a parent `Container`. If `minimum_font_size` is greater than `maximum_font_size`, the minimum font size takes precedence.
  var minimum_font_size: int

  ## Overrides `Control.mouse_filter` on `Label`. Defaults to `2`.
  var mouse_filter: int

  ## String used as a paragraph separator. Each paragraph is processed independently, in its own BiDi context.
  var paragraph_separator: String

  ## If `true`, the text size will automatically shrink or grow to fit within the node's bounding rectangle. It will pick the largest font size between `minimum_font_size` and `maximum_font_size` that doesn't cause the text to be truncated.
  var resize_font_to_fit: bool

  ## Overrides `Control.size_flags_vertical` on `Label`. Defaults to `4`.
  var size_flags_vertical: int

  ## Set BiDi algorithm override for the structured text.
  var structured_text_bidi_override: int

  ## Set additional options for BiDi override.
  var structured_text_bidi_override_options: Array

  ## Aligns text to the given tab-stops.
  var tab_stops: PackedFloat32Array

  ## The text to display on screen.
  var text: String

  ## Base text writing direction.
  var text_direction: int

  ## The clipping behavior when the text exceeds the node's bounding rectangle.
  var text_overrun_behavior: int

  ## If `true`, all the text displays as UPPERCASE.
  var uppercase: bool

  ## Controls the text's vertical alignment. Supports top, center, bottom, and fill.
  var vertical_alignment: int

  ## The number of characters to display. If set to `-1`, all characters are displayed. This can be useful when animating the text appearing in a dialog box.
  var visible_characters: int

  ## The clipping behavior when `visible_characters` or `visible_ratio` is set.
  var visible_characters_behavior: int

  ## The fraction of characters to display, relative to the total number of characters (see `get_total_character_count`). If set to `1.0`, all characters are displayed. If set to `0.5`, only half of the characters will be displayed. This can be useful when animating the text appearing in a dialog box.
  var visible_ratio: float
