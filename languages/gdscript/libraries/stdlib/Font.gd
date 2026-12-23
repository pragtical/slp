## Abstract base class for fonts and font variations.
class Font extends Resource:

  ## Draw a single Unicode character `char` into a canvas item using the font, at a given position, with `modulate` color. `pos` specifies the baseline, not the top. To draw from the top, ascent must be added to the Y axis. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_char(canvas_item: RID, pos: Vector2, char: int, font_size: int, modulate: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> float: pass

  ## Draw a single Unicode character `char` outline into a canvas item using the font, at a given position, with `modulate` color and `size` outline size. `pos` specifies the baseline, not the top. To draw from the top, ascent must be added to the Y axis. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_char_outline(canvas_item: RID, pos: Vector2, char: int, font_size: int, size: int = -1, modulate: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> float: pass

  ## Breaks `text` into lines using rules specified by `brk_flags` and draws it into a canvas item using the font, at a given position, with `modulate` color, optionally clipping the width and aligning horizontally. `pos` specifies the baseline of the first line, not the top. To draw from the top, ascent must be added to the Y axis. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_multiline_string(canvas_item: RID, pos: Vector2, text: String, alignment: int = 0, width: float = -1, font_size: int = 16, max_lines: int = -1, modulate: Color = Color(1, 1, 1, 1), brk_flags: int = 3, justification_flags: int = 3, direction: int = 0, orientation: int = 0, oversampling: float = 0.0) -> void: pass

  ## Breaks `text` to the lines using rules specified by `brk_flags` and draws text outline into a canvas item using the font, at a given position, with `modulate` color and `size` outline size, optionally clipping the width and aligning horizontally. `pos` specifies the baseline of the first line, not the top. To draw from the top, ascent must be added to the Y axis. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_multiline_string_outline(canvas_item: RID, pos: Vector2, text: String, alignment: int = 0, width: float = -1, font_size: int = 16, max_lines: int = -1, size: int = 1, modulate: Color = Color(1, 1, 1, 1), brk_flags: int = 3, justification_flags: int = 3, direction: int = 0, orientation: int = 0, oversampling: float = 0.0) -> void: pass

  ## Draw `text` into a canvas item using the font, at a given position, with `modulate` color, optionally clipping the width and aligning horizontally. `pos` specifies the baseline, not the top. To draw from the top, ascent must be added to the Y axis. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_string(canvas_item: RID, pos: Vector2, text: String, alignment: int = 0, width: float = -1, font_size: int = 16, modulate: Color = Color(1, 1, 1, 1), justification_flags: int = 3, direction: int = 0, orientation: int = 0, oversampling: float = 0.0) -> void: pass

  ## Draw `text` outline into a canvas item using the font, at a given position, with `modulate` color and `size` outline size, optionally clipping the width and aligning horizontally. `pos` specifies the baseline, not the top. To draw from the top, ascent must be added to the Y axis. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func draw_string_outline(canvas_item: RID, pos: Vector2, text: String, alignment: int = 0, width: float = -1, font_size: int = 16, size: int = 1, modulate: Color = Color(1, 1, 1, 1), justification_flags: int = 3, direction: int = 0, orientation: int = 0, oversampling: float = 0.0) -> void: pass

  ## Returns `TextServer` RID of the font cache for specific variation.
  func find_variation(variation_coordinates: Dictionary, face_index: int = 0, strength: float = 0.0, transform: Transform2D = Transform2D(1, 0, 0, 1, 0, 0), spacing_top: int = 0, spacing_bottom: int = 0, spacing_space: int = 0, spacing_glyph: int = 0, baseline_offset: float = 0.0, palette_index: int = 0, custom_colors: PackedColorArray = PackedColorArray()) -> RID: pass

  ## Returns the maximum font ascent (number of pixels above the baseline) of this font and all fallback fonts.
  func get_ascent(font_size: int = 16) -> float: pass

  ## Returns the size of a character. Does not take kerning into account.
  func get_char_size(char: int, font_size: int) -> Vector2: pass

  ## Returns the maximum font descent (number of pixels below the baseline) of this font and all fallback fonts.
  func get_descent(font_size: int = 16) -> float: pass

  ## Returns number of faces in the TrueType / OpenType collection.
  func get_face_count() -> int: pass

  ## Returns font family name.
  func get_font_name() -> String: pass

  ## Returns font stretch amount, compared to a normal width. A percentage value between `50%` and `200%`.
  func get_font_stretch() -> int: pass

  ## Returns font style flags.
  func get_font_style() -> int: pass

  ## Returns font style name.
  func get_font_style_name() -> String: pass

  ## Returns weight (boldness) of the font. A value in the `100...999` range, normal font weight is `400`, bold font weight is `700`.
  func get_font_weight() -> int: pass

  ## Returns the total average font height (ascent plus descent) in pixels.
  func get_height(font_size: int = 16) -> float: pass

  ## Returns the size of a bounding box of a string broken into the lines, taking kerning and advance into account.
  func get_multiline_string_size(text: String, alignment: int = 0, width: float = -1, font_size: int = 16, max_lines: int = -1, brk_flags: int = 3, justification_flags: int = 3, direction: int = 0, orientation: int = 0) -> Vector2: pass

  ## Returns a set of OpenType feature tags. More info: [url=https://docs.microsoft.com/en-us/typography/opentype/spec/featuretags]OpenType feature tags[/url].
  func get_opentype_features() -> Dictionary: pass

  ## Returns `Dictionary` with OpenType font name strings (localized font names, version, description, license information, sample text, etc.).
  func get_ot_name_strings() -> Dictionary: pass

  ## Returns the array in the predefined color palette at `index`. Palette contains all colors used to render font glyphs. Each palette has the same number of colors. Colors can be overridden using `FontVariation`.
  func get_palette_colors(index: int) -> PackedColorArray: pass

  ## Returns the number of predefined color palettes. Palette contains all colors used to render font glyphs. Each palette has the same number of colors.
  func get_palette_count() -> int: pass

  ## Returns the name of the predefined color palette at `index`. Palette contains all colors used to render font glyphs. Each palette has the same number of colors.
  func get_palette_name(index: int) -> String: pass

  ## Returns `Array` of valid `Font` `RID`s, which can be passed to the `TextServer` methods.
  func get_rids() -> RID[]: pass

  ## Returns the amount of spacing for the given `spacing` type.
  func get_spacing(spacing: int) -> int: pass

  ## Returns the size of a bounding box of a single-line string, taking kerning, advance and subpixel positioning into account. See also `get_multiline_string_size` and `draw_string`.
  func get_string_size(text: String, alignment: int = 0, width: float = -1, font_size: int = 16, justification_flags: int = 3, direction: int = 0, orientation: int = 0) -> Vector2: pass

  ## Returns a string containing all the characters available in the font.
  func get_supported_chars() -> String: pass

  ## Returns list of OpenType features supported by font.
  func get_supported_feature_list() -> Dictionary: pass

  ## Returns list of supported [url=https://docs.microsoft.com/en-us/typography/opentype/spec/dvaraxisreg]variation coordinates[/url], each coordinate is returned as `tag: Vector3i(min_value,max_value,default_value)`.
  func get_supported_variation_list() -> Dictionary: pass

  ## Returns average pixel offset of the underline below the baseline.
  func get_underline_position(font_size: int = 16) -> float: pass

  ## Returns average thickness of the underline.
  func get_underline_thickness(font_size: int = 16) -> float: pass

  ## Returns `true` if a Unicode `char` is available in the font.
  func has_char(char: int) -> bool: pass

  ## Returns `true` if the font supports the given language (as a [url=https://en.wikipedia.org/wiki/ISO_639-1]ISO 639[/url] code).
  func is_language_supported(language: String) -> bool: pass

  ## Returns `true` if the font supports the given script (as a [url=https://en.wikipedia.org/wiki/ISO_15924]ISO 15924[/url] code).
  func is_script_supported(script: String) -> bool: pass

  ## Sets LRU cache capacity for `draw_*` methods.
  func set_cache_capacity(single_line: int, multi_line: int) -> void: pass

  ## Array of fallback `Font`s to use as a substitute if a glyph is not found in this current `Font`.
  var fallbacks: Font[]
