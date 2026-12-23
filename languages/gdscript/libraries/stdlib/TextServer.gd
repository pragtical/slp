## A server interface for font management and text rendering.
class TextServer extends RefCounted:

  ## Creates a new, empty font cache entry resource. To free the resulting resource, use the `free_rid` method.
  func create_font() -> RID: pass

  ## Creates a new variation existing font which is reusing the same glyph cache and font data. To free the resulting resource, use the `free_rid` method.
  func create_font_linked_variation(font_rid: RID) -> RID: pass

  ## Creates a new buffer for complex text layout, with the given `direction` and `orientation`. To free the resulting buffer, use `free_rid` method.
  func create_shaped_text(direction: int = 0, orientation: int = 0) -> RID: pass

  ## Draws box displaying character hexadecimal code. Used for replacing missing characters.
  func draw_hex_code_box(canvas: RID, size: int, pos: Vector2, index: int, color: Color) -> void: pass

  ## Removes all rendered glyph information from the cache entry.
  func font_clear_glyphs(font_rid: RID, size: Vector2i) -> void: pass

  ## Removes all kerning overrides.
  func font_clear_kerning_map(font_rid: RID, size: int) -> void: pass

  ## Removes all font sizes from the cache entry.
  func font_clear_size_cache(font_rid: RID) -> void: pass

  ## Frees all automatically loaded system fonts.
  func font_clear_system_fallback_cache() -> void: pass

  ## Removes all textures from font cache entry.
  func font_clear_textures(font_rid: RID, size: Vector2i) -> void: pass

  ## Draws single glyph into a canvas item at the position, using `font_rid` at the size `size`. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func font_draw_glyph(font_rid: RID, canvas: RID, size: int, pos: Vector2, index: int, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draws single glyph outline of size `outline_size` into a canvas item at the position, using `font_rid` at the size `size`. If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func font_draw_glyph_outline(font_rid: RID, canvas: RID, size: int, outline_size: int, pos: Vector2, index: int, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Returns font anti-aliasing mode.
  func font_get_antialiasing(font_rid: RID) -> int: pass

  ## Returns the font ascent (number of pixels above the baseline).
  func font_get_ascent(font_rid: RID, size: int) -> float: pass

  ## Returns extra baseline offset (as a fraction of font height).
  func font_get_baseline_offset(font_rid: RID) -> float: pass

  ## Returns character code associated with `glyph_index`, or `0` if `glyph_index` is invalid. See `font_get_glyph_index`.
  func font_get_char_from_glyph_index(font_rid: RID, size: int, glyph_index: int) -> int: pass

  ## Returns the font descent (number of pixels below the baseline).
  func font_get_descent(font_rid: RID, size: int) -> float: pass

  ## Returns whether the font's embedded bitmap loading is disabled.
  func font_get_disable_embedded_bitmaps(font_rid: RID) -> bool: pass

  ## Returns font embolden strength.
  func font_get_embolden(font_rid: RID) -> float: pass

  ## Returns number of faces in the TrueType / OpenType collection.
  func font_get_face_count(font_rid: RID) -> int: pass

  ## Returns an active face index in the TrueType / OpenType collection.
  func font_get_face_index(font_rid: RID) -> int: pass

  ## Returns bitmap font fixed size.
  func font_get_fixed_size(font_rid: RID) -> int: pass

  ## Returns bitmap font scaling mode.
  func font_get_fixed_size_scale_mode(font_rid: RID) -> int: pass

  ## Returns `true` if font texture mipmap generation is enabled.
  func font_get_generate_mipmaps(font_rid: RID) -> bool: pass

  ## This method does nothing and always returns `1.0`.
  func font_get_global_oversampling() -> float: pass

  ## Returns glyph advance (offset of the next glyph).
  func font_get_glyph_advance(font_rid: RID, size: int, glyph: int) -> Vector2: pass

  ## Returns outline contours of the glyph as a `Dictionary` with the following contents:
  func font_get_glyph_contours(font: RID, size: int, index: int) -> Dictionary: pass

  ## Returns the glyph index of a `char`, optionally modified by the `variation_selector`. See `font_get_char_from_glyph_index`.
  func font_get_glyph_index(font_rid: RID, size: int, char: int, variation_selector: int) -> int: pass

  ## Returns list of rendered glyphs in the cache entry.
  func font_get_glyph_list(font_rid: RID, size: Vector2i) -> PackedInt32Array: pass

  ## Returns glyph offset from the baseline.
  func font_get_glyph_offset(font_rid: RID, size: Vector2i, glyph: int) -> Vector2: pass

  ## Returns size of the glyph.
  func font_get_glyph_size(font_rid: RID, size: Vector2i, glyph: int) -> Vector2: pass

  ## Returns index of the cache texture containing the glyph.
  func font_get_glyph_texture_idx(font_rid: RID, size: Vector2i, glyph: int) -> int: pass

  ## Returns resource ID of the cache texture containing the glyph.
  func font_get_glyph_texture_rid(font_rid: RID, size: Vector2i, glyph: int) -> RID: pass

  ## Returns size of the cache texture containing the glyph.
  func font_get_glyph_texture_size(font_rid: RID, size: Vector2i, glyph: int) -> Vector2: pass

  ## Returns rectangle in the cache texture containing the glyph.
  func font_get_glyph_uv_rect(font_rid: RID, size: Vector2i, glyph: int) -> Rect2: pass

  ## Returns the font hinting mode. Used by dynamic fonts only.
  func font_get_hinting(font_rid: RID) -> int: pass

  ## Returns glyph position rounding behavior. If set to `true`, when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
  func font_get_keep_rounding_remainders(font_rid: RID) -> bool: pass

  ## Returns kerning for the pair of glyphs.
  func font_get_kerning(font_rid: RID, size: int, glyph_pair: Vector2i) -> Vector2: pass

  ## Returns list of the kerning overrides.
  func font_get_kerning_list(font_rid: RID, size: int) -> Vector2i[]: pass

  ## Returns `true` if support override is enabled for the `language`.
  func font_get_language_support_override(font_rid: RID, language: String) -> bool: pass

  ## Returns list of language support overrides.
  func font_get_language_support_overrides(font_rid: RID) -> PackedStringArray: pass

  ## Returns the width of the range around the shape between the minimum and maximum representable signed distance.
  func font_get_msdf_pixel_range(font_rid: RID) -> int: pass

  ## Returns source font size used to generate MSDF textures.
  func font_get_msdf_size(font_rid: RID) -> int: pass

  ## Returns font family name.
  func font_get_name(font_rid: RID) -> String: pass

  ## Returns font OpenType feature set override.
  func font_get_opentype_feature_overrides(font_rid: RID) -> Dictionary: pass

  ## Returns `Dictionary` with OpenType font name strings (localized font names, version, description, license information, sample text, etc.).
  func font_get_ot_name_strings(font_rid: RID) -> Dictionary: pass

  ## Returns oversampling factor override. If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See `Viewport.oversampling`. This value doesn't override the [code skip-lint]oversampling[/code] parameter of [code skip-lint]draw_*[/code] methods. Used by dynamic fonts only.
  func font_get_oversampling(font_rid: RID) -> float: pass

  ## Returns the array in the predefined color palette at `index`. Palette contains all colors used to render font glyphs. Each palette has the same number of colors. Colors can be overridden using `font_set_palette_custom_colors`.
  func font_get_palette_colors(font_rid: RID, index: int) -> PackedColorArray: pass

  ## Returns the number of predefined color palettes. Palette contains all colors used to render font glyphs. Each palette has the same number of colors.
  func font_get_palette_count(font_rid: RID) -> int: pass

  ## Returns array of custom colors to override predefined palette.
  func font_get_palette_custom_colors(font_rid: RID) -> PackedColorArray: pass

  ## Returns the name of the predefined color palette at `index`. Palette contains all colors used to render font glyphs. Each palette has the same number of colors.
  func font_get_palette_name(font_rid: RID, index: int) -> String: pass

  ## Returns scaling factor of the color bitmap font.
  func font_get_scale(font_rid: RID, size: int) -> float: pass

  ## Returns `true` if support override is enabled for the `script`.
  func font_get_script_support_override(font_rid: RID, script: String) -> bool: pass

  ## Returns list of script support overrides.
  func font_get_script_support_overrides(font_rid: RID) -> PackedStringArray: pass

  ## Returns font cache information, each entry contains the following fields: `Vector2i size_px` - font size in pixels, `float viewport_oversampling` - viewport oversampling factor, `int glyphs` - number of rendered glyphs, `int textures` - number of used textures, `int textures_size` - size of texture data in bytes.
  func font_get_size_cache_info(font_rid: RID) -> Dictionary[]: pass

  ## Returns list of the font sizes in the cache. Each size is `Vector2i` with font size and outline size.
  func font_get_size_cache_list(font_rid: RID) -> Vector2i[]: pass

  ## Returns the spacing for `spacing` in pixels (not relative to the font size).
  func font_get_spacing(font_rid: RID, spacing: int) -> int: pass

  ## Returns font stretch amount, compared to a normal width. A percentage value between `50%` and `200%`.
  func font_get_stretch(font_rid: RID) -> int: pass

  ## Returns font style flags.
  func font_get_style(font_rid: RID) -> int: pass

  ## Returns font style name.
  func font_get_style_name(font_rid: RID) -> String: pass

  ## Returns font subpixel glyph positioning mode.
  func font_get_subpixel_positioning(font_rid: RID) -> int: pass

  ## Returns a string containing all the characters available in the font.
  func font_get_supported_chars(font_rid: RID) -> String: pass

  ## Returns an array containing all glyph indices in the font.
  func font_get_supported_glyphs(font_rid: RID) -> PackedInt32Array: pass

  ## Returns number of textures used by font cache entry.
  func font_get_texture_count(font_rid: RID, size: Vector2i) -> int: pass

  ## Returns font cache texture image data.
  func font_get_texture_image(font_rid: RID, size: Vector2i, texture_index: int) -> Image: pass

  ## Returns array containing glyph packing data.
  func font_get_texture_offsets(font_rid: RID, size: Vector2i, texture_index: int) -> PackedInt32Array: pass

  ## Returns 2D transform applied to the font outlines.
  func font_get_transform(font_rid: RID) -> Transform2D: pass

  ## Returns pixel offset of the underline below the baseline.
  func font_get_underline_position(font_rid: RID, size: int) -> float: pass

  ## Returns thickness of the underline in pixels.
  func font_get_underline_thickness(font_rid: RID, size: int) -> float: pass

  ## Returns `true`, if the font uses a built-in `.notdef` glyph to substitute missing glyphs.
  func font_get_use_missing_glyph(font_rid: RID) -> bool: pass

  ## Returns used palette index.
  func font_get_used_palette(font_rid: RID) -> int: pass

  ## Returns variation coordinates for the specified font cache entry. See `font_supported_variation_list` for more info.
  func font_get_variation_coordinates(font_rid: RID) -> Dictionary: pass

  ## Returns weight (boldness) of the font. A value in the `100...999` range, normal font weight is `400`, bold font weight is `700`.
  func font_get_weight(font_rid: RID) -> int: pass

  ## Returns `true` if a Unicode `char` is available in the font.
  func font_has_char(font_rid: RID, char: int) -> bool: pass

  ## Returns `true` if system fonts can be automatically used as fallbacks.
  func font_is_allow_system_fallback(font_rid: RID) -> bool: pass

  ## Returns `true` if auto-hinting is supported and preferred over font built-in hinting. Used by dynamic fonts only.
  func font_is_force_autohinter(font_rid: RID) -> bool: pass

  ## Returns `true` if the font supports the given language (as a [url=https://en.wikipedia.org/wiki/ISO_639-1]ISO 639[/url] code).
  func font_is_language_supported(font_rid: RID, language: String) -> bool: pass

  ## Returns `true` if color modulation is applied when drawing the font's colored glyphs.
  func font_is_modulate_color_glyphs(font_rid: RID) -> bool: pass

  ## Returns `true` if glyphs of all sizes are rendered using single multichannel signed distance field generated from the dynamic font vector data.
  func font_is_multichannel_signed_distance_field(font_rid: RID) -> bool: pass

  ## Returns `true` if the font supports the given script (as a [url=https://en.wikipedia.org/wiki/ISO_15924]ISO 15924[/url] code).
  func font_is_script_supported(font_rid: RID, script: String) -> bool: pass

  ## Removes specified rendered glyph information from the cache entry.
  func font_remove_glyph(font_rid: RID, size: Vector2i, glyph: int) -> void: pass

  ## Removes kerning override for the pair of glyphs.
  func font_remove_kerning(font_rid: RID, size: int, glyph_pair: Vector2i) -> void: pass

  ## Remove language support override.
  func font_remove_language_support_override(font_rid: RID, language: String) -> void: pass

  ## Removes script support override.
  func font_remove_script_support_override(font_rid: RID, script: String) -> void: pass

  ## Removes specified font size from the cache entry.
  func font_remove_size_cache(font_rid: RID, size: Vector2i) -> void: pass

  ## Removes specified texture from the cache entry.
  func font_remove_texture(font_rid: RID, size: Vector2i, texture_index: int) -> void: pass

  ## Renders specified glyph to the font cache texture.
  func font_render_glyph(font_rid: RID, size: Vector2i, index: int) -> void: pass

  ## Renders the range of characters to the font cache texture.
  func font_render_range(font_rid: RID, size: Vector2i, start: int, end: int) -> void: pass

  ## If set to `true`, system fonts can be automatically used as fallbacks.
  func font_set_allow_system_fallback(font_rid: RID, allow_system_fallback: bool) -> void: pass

  ## Sets font anti-aliasing mode.
  func font_set_antialiasing(font_rid: RID, antialiasing: int) -> void: pass

  ## Sets the font ascent (number of pixels above the baseline).
  func font_set_ascent(font_rid: RID, size: int, ascent: float) -> void: pass

  ## Sets extra baseline offset (as a fraction of font height).
  func font_set_baseline_offset(font_rid: RID, baseline_offset: float) -> void: pass

  ## Sets font source data, e.g contents of the dynamic font source file.
  func font_set_data(font_rid: RID, data: PackedByteArray) -> void: pass

  ## Sets the font descent (number of pixels below the baseline).
  func font_set_descent(font_rid: RID, size: int, descent: float) -> void: pass

  ## If set to `true`, embedded font bitmap loading is disabled (bitmap-only and color fonts ignore this property).
  func font_set_disable_embedded_bitmaps(font_rid: RID, disable_embedded_bitmaps: bool) -> void: pass

  ## Sets font embolden strength. If `strength` is not equal to zero, emboldens the font outlines. Negative values reduce the outline thickness.
  func font_set_embolden(font_rid: RID, strength: float) -> void: pass

  ## Sets an active face index in the TrueType / OpenType collection.
  func font_set_face_index(font_rid: RID, face_index: int) -> void: pass

  ## Sets bitmap font fixed size. If set to value greater than zero, same cache entry will be used for all font sizes.
  func font_set_fixed_size(font_rid: RID, fixed_size: int) -> void: pass

  ## Sets bitmap font scaling mode. This property is used only if `fixed_size` is greater than zero.
  func font_set_fixed_size_scale_mode(font_rid: RID, fixed_size_scale_mode: int) -> void: pass

  ## If set to `true` auto-hinting is preferred over font built-in hinting.
  func font_set_force_autohinter(font_rid: RID, force_autohinter: bool) -> void: pass

  ## If set to `true` font texture mipmap generation is enabled.
  func font_set_generate_mipmaps(font_rid: RID, generate_mipmaps: bool) -> void: pass

  ## This method does nothing.
  func font_set_global_oversampling(oversampling: float) -> void: pass

  ## Sets glyph advance (offset of the next glyph).
  func font_set_glyph_advance(font_rid: RID, size: int, glyph: int, advance: Vector2) -> void: pass

  ## Sets glyph offset from the baseline.
  func font_set_glyph_offset(font_rid: RID, size: Vector2i, glyph: int, offset: Vector2) -> void: pass

  ## Sets size of the glyph.
  func font_set_glyph_size(font_rid: RID, size: Vector2i, glyph: int, gl_size: Vector2) -> void: pass

  ## Sets index of the cache texture containing the glyph.
  func font_set_glyph_texture_idx(font_rid: RID, size: Vector2i, glyph: int, texture_idx: int) -> void: pass

  ## Sets rectangle in the cache texture containing the glyph.
  func font_set_glyph_uv_rect(font_rid: RID, size: Vector2i, glyph: int, uv_rect: Rect2) -> void: pass

  ## Sets font hinting mode. Used by dynamic fonts only.
  func font_set_hinting(font_rid: RID, hinting: int) -> void: pass

  ## Sets glyph position rounding behavior. If set to `true`, when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
  func font_set_keep_rounding_remainders(font_rid: RID, keep_rounding_remainders: bool) -> void: pass

  ## Sets kerning for the pair of glyphs.
  func font_set_kerning(font_rid: RID, size: int, glyph_pair: Vector2i, kerning: Vector2) -> void: pass

  ## Adds override for `font_is_language_supported`.
  func font_set_language_support_override(font_rid: RID, language: String, supported: bool) -> void: pass

  ## If set to `true`, color modulation is applied when drawing colored glyphs, otherwise it's applied to the monochrome glyphs only.
  func font_set_modulate_color_glyphs(font_rid: RID, modulate: bool) -> void: pass

  ## Sets the width of the range around the shape between the minimum and maximum representable signed distance.
  func font_set_msdf_pixel_range(font_rid: RID, msdf_pixel_range: int) -> void: pass

  ## Sets source font size used to generate MSDF textures.
  func font_set_msdf_size(font_rid: RID, msdf_size: int) -> void: pass

  ## If set to `true`, glyphs of all sizes are rendered using single multichannel signed distance field generated from the dynamic font vector data. MSDF rendering allows displaying the font at any scaling factor without blurriness, and without incurring a CPU cost when the font size changes (since the font no longer needs to be rasterized on the CPU). As a downside, font hinting is not available with MSDF. The lack of font hinting may result in less crisp and less readable fonts at small sizes.
  func font_set_multichannel_signed_distance_field(font_rid: RID, msdf: bool) -> void: pass

  ## Sets the font family name.
  func font_set_name(font_rid: RID, name: String) -> void: pass

  ## Sets font OpenType feature set override.
  func font_set_opentype_feature_overrides(font_rid: RID, overrides: Dictionary) -> void: pass

  ## If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See `Viewport.oversampling`. This value doesn't override the [code skip-lint]oversampling[/code] parameter of [code skip-lint]draw_*[/code] methods. Used by dynamic fonts only.
  func font_set_oversampling(font_rid: RID, oversampling: float) -> void: pass

  ## Sets array of custom colors to override predefined palette. Set to empty array to reset overrides. Use `Color(0, 0, 0, 0)`, to keep predefined palette color at specific position.
  func font_set_palette_custom_colors(font_rid: RID, colors: PackedColorArray) -> void: pass

  ## Sets scaling factor of the color bitmap font.
  func font_set_scale(font_rid: RID, size: int, scale: float) -> void: pass

  ## Adds override for `font_is_script_supported`.
  func font_set_script_support_override(font_rid: RID, script: String, supported: bool) -> void: pass

  ## Sets the spacing for `spacing` to `value` in pixels (not relative to the font size).
  func font_set_spacing(font_rid: RID, spacing: int, value: int) -> void: pass

  ## Sets font stretch amount, compared to a normal width. A percentage value between `50%` and `200%`.
  func font_set_stretch(font_rid: RID, weight: int) -> void: pass

  ## Sets the font style flags.
  func font_set_style(font_rid: RID, style: int) -> void: pass

  ## Sets the font style name.
  func font_set_style_name(font_rid: RID, name: String) -> void: pass

  ## Sets font subpixel glyph positioning mode.
  func font_set_subpixel_positioning(font_rid: RID, subpixel_positioning: int) -> void: pass

  ## Sets font cache texture image data.
  func font_set_texture_image(font_rid: RID, size: Vector2i, texture_index: int, image: Image) -> void: pass

  ## Sets array containing glyph packing data.
  func font_set_texture_offsets(font_rid: RID, size: Vector2i, texture_index: int, offset: PackedInt32Array) -> void: pass

  ## Sets 2D transform, applied to the font outlines, can be used for slanting, flipping, and rotating glyphs.
  func font_set_transform(font_rid: RID, transform: Transform2D) -> void: pass

  ## Sets pixel offset of the underline below the baseline.
  func font_set_underline_position(font_rid: RID, size: int, underline_position: float) -> void: pass

  ## Sets thickness of the underline in pixels.
  func font_set_underline_thickness(font_rid: RID, size: int, underline_thickness: float) -> void: pass

  ## If set to `true`, font uses a built-in `.notdef` glyph to substitute missing glyphs, otherwise a hex code box is used.
  func font_set_use_missing_glyph(font_rid: RID, use_missing_glyph: bool) -> void: pass

  ## Sets used palette index.
  func font_set_used_palette(font_rid: RID, index: int) -> void: pass

  ## Sets variation coordinates for the specified font cache entry. See `font_supported_variation_list` for more info.
  func font_set_variation_coordinates(font_rid: RID, variation_coordinates: Dictionary) -> void: pass

  ## Sets weight (boldness) of the font. A value in the `100...999` range, normal font weight is `400`, bold font weight is `700`.
  func font_set_weight(font_rid: RID, weight: int) -> void: pass

  ## Returns the dictionary of the supported OpenType features.
  func font_supported_feature_list(font_rid: RID) -> Dictionary: pass

  ## Returns the dictionary of the supported OpenType variation coordinates.
  func font_supported_variation_list(font_rid: RID) -> Dictionary: pass

  ## Converts a number from Western Arabic (0..9) to the numeral system used in the given `language`.
  func format_number(number: String, language: String = "") -> String: pass

  ## Frees an object created by this `TextServer`.
  func free_rid(rid: RID) -> void: pass

  ## Returns text server features, see `Feature`.
  func get_features() -> int: pass

  ## Returns size of the replacement character (box with character hexadecimal code that is drawn in place of invalid characters).
  func get_hex_code_box_size(size: int, index: int) -> Vector2: pass

  ## Returns the name of the server interface.
  func get_name() -> String: pass

  ## Returns the short name of the server interface. This short name can be used as a value for the `--text-driver` [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url] (the full name is also supported for compatibility, but it must be quoted if it contains spaces).
  func get_short_name() -> String: pass

  ## Returns default TextServer database (e.g. ICU break iterators and dictionaries).
  func get_support_data() -> PackedByteArray: pass

  ## Returns default TextServer database (e.g. ICU break iterators and dictionaries) filename.
  func get_support_data_filename() -> String: pass

  ## Returns TextServer database (e.g. ICU break iterators and dictionaries) description.
  func get_support_data_info() -> String: pass

  ## Returns `true` if `rid` is valid resource owned by this text server.
  func has(rid: RID) -> bool: pass

  ## Returns `true` if the server supports a feature.
  func has_feature(feature: int) -> bool: pass

  ## Returns index of the first string in `dict` which is visually confusable with the `string`, or `-1` if none is found.
  func is_confusable(string: String, dict: PackedStringArray) -> int: pass

  ## Returns `true` if locale is right-to-left.
  func is_locale_right_to_left(locale: String) -> bool: pass

  ## Returns `true` if the locale requires text server support data for line/word breaking.
  func is_locale_using_support_data(locale: String) -> bool: pass

  ## Returns `true` if `string` is a valid identifier.
  func is_valid_identifier(string: String) -> bool: pass

  ## Returns `true` if the given code point is a valid letter, i.e. it belongs to the Unicode category "L".
  func is_valid_letter(unicode: int) -> bool: pass

  ## Loads optional TextServer database (e.g. ICU break iterators and dictionaries).
  func load_support_data(filename: String) -> bool: pass

  ## Converts the given readable name of a feature, variation, script, or language to an OpenType tag.
  func name_to_tag(name: String) -> int: pass

  ## Converts `number` from the numeral system used in the given `language` to Western Arabic (0..9).
  func parse_number(number: String, language: String = "") -> String: pass

  ## Default implementation of the BiDi algorithm override function.
  func parse_structured_text(parser_type: int, args: Array, text: String) -> Vector3i[]: pass

  ## Returns the percent sign used in the given `language`.
  func percent_sign(language: String = "") -> String: pass

  ## Saves optional TextServer database (e.g. ICU break iterators and dictionaries) to the file.
  func save_support_data(filename: String) -> bool: pass

  ## Returns the number of uniform text runs in the buffer.
  func shaped_get_run_count(shaped: RID) -> int: pass

  ## Returns the direction of the `index` text run (in visual order).
  func shaped_get_run_direction(shaped: RID, index: int) -> int: pass

  ## Returns the font RID of the `index` text run (in visual order).
  func shaped_get_run_font_rid(shaped: RID, index: int) -> RID: pass

  ## Returns the font size of the `index` text run (in visual order).
  func shaped_get_run_font_size(shaped: RID, index: int) -> int: pass

  ## Returns the glyph range of the `index` text run (in visual order).
  func shaped_get_run_glyph_range(shaped: RID, index: int) -> Vector2i: pass

  ## Returns the language of the `index` text run (in visual order).
  func shaped_get_run_language(shaped: RID, index: int) -> String: pass

  ## Returns the embedded object of the `index` text run (in visual order).
  func shaped_get_run_object(shaped: RID, index: int) -> Variant: pass

  ## Returns the source text range of the `index` text run (in visual order).
  func shaped_get_run_range(shaped: RID, index: int) -> Vector2i: pass

  ## Returns the source text of the `index` text run (in visual order).
  func shaped_get_run_text(shaped: RID, index: int) -> String: pass

  ## Returns number of text spans added using `shaped_text_add_string` or `shaped_text_add_object`.
  func shaped_get_span_count(shaped: RID) -> int: pass

  ## Returns text embedded object key.
  func shaped_get_span_embedded_object(shaped: RID, index: int) -> Variant: pass

  ## Returns text span metadata.
  func shaped_get_span_meta(shaped: RID, index: int) -> Variant: pass

  ## Returns the text span embedded object key.
  func shaped_get_span_object(shaped: RID, index: int) -> Variant: pass

  ## Returns the text span source text.
  func shaped_get_span_text(shaped: RID, index: int) -> String: pass

  ## Returns the text buffer source text, including object replacement characters.
  func shaped_get_text(shaped: RID) -> String: pass

  ## Changes text span font, font size, and OpenType features, without changing the text.
  func shaped_set_span_update_font(shaped: RID, index: int, fonts: RID[], size: int, opentype_features: Dictionary = {}) -> void: pass

  ## Adds inline object to the text buffer, `key` must be unique. In the text, object is represented as `length` object replacement characters.
  func shaped_text_add_object(shaped: RID, key: Variant, size: Vector2, inline_align: int = 5, length: int = 1, baseline: float = 0.0) -> bool: pass

  ## Adds text span and font to draw it to the text buffer.
  func shaped_text_add_string(shaped: RID, text: String, fonts: RID[], size: int, opentype_features: Dictionary = {}, language: String = "", meta: Variant = null) -> bool: pass

  ## Clears text buffer (removes text and inline objects).
  func shaped_text_clear(rid: RID) -> void: pass

  ## Returns composite character position closest to the `pos`.
  func shaped_text_closest_character_pos(shaped: RID, pos: int) -> int: pass

  ## Draw shaped text into a canvas item at a given position, with `color`. `pos` specifies the leftmost point of the baseline (for horizontal layout) or topmost point of the baseline (for vertical layout). If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func shaped_text_draw(shaped: RID, canvas: RID, pos: Vector2, clip_l: float = -1, clip_r: float = -1, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Draw the outline of the shaped text into a canvas item at a given position, with `color`. `pos` specifies the leftmost point of the baseline (for horizontal layout) or topmost point of the baseline (for vertical layout). If `oversampling` is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
  func shaped_text_draw_outline(shaped: RID, canvas: RID, pos: Vector2, clip_l: float = -1, clip_r: float = -1, outline_size: int = 1, color: Color = Color(1, 1, 1, 1), oversampling: float = 0.0) -> void: pass

  ## Duplicates shaped text buffer.
  func shaped_text_duplicate(rid: RID) -> RID: pass

  ## Adjusts text width to fit to specified width, returns new text width.
  func shaped_text_fit_to_width(shaped: RID, width: float, justification_flags: int = 3) -> float: pass

  ## Returns the text ascent (number of pixels above the baseline for horizontal layout or to the left of baseline for vertical).
  func shaped_text_get_ascent(shaped: RID) -> float: pass

  ## Returns shapes of the carets corresponding to the character offset `position` in the text. Returned caret shape is 1 pixel wide rectangle.
  func shaped_text_get_carets(shaped: RID, position: int) -> Dictionary: pass

  ## Returns array of the composite character boundaries.
  func shaped_text_get_character_breaks(shaped: RID) -> PackedInt32Array: pass

  ## Returns ellipsis character used for text clipping.
  func shaped_text_get_custom_ellipsis(shaped: RID) -> int: pass

  ## Returns custom punctuation character list, used for word breaking. If set to empty string, server defaults are used.
  func shaped_text_get_custom_punctuation(shaped: RID) -> String: pass

  ## Returns the text descent (number of pixels below the baseline for horizontal layout or to the right of baseline for vertical).
  func shaped_text_get_descent(shaped: RID) -> float: pass

  ## Returns direction of the text.
  func shaped_text_get_direction(shaped: RID) -> int: pass

  ## Returns dominant direction of in the range of text.
  func shaped_text_get_dominant_direction_in_range(shaped: RID, start: int, end: int) -> int: pass

  ## Returns number of glyphs in the ellipsis.
  func shaped_text_get_ellipsis_glyph_count(shaped: RID) -> int: pass

  ## Returns array of the glyphs in the ellipsis.
  func shaped_text_get_ellipsis_glyphs(shaped: RID) -> Dictionary[]: pass

  ## Returns position of the ellipsis.
  func shaped_text_get_ellipsis_pos(shaped: RID) -> int: pass

  ## Returns number of glyphs in the buffer.
  func shaped_text_get_glyph_count(shaped: RID) -> int: pass

  ## Returns an array of glyphs in the visual order.
  func shaped_text_get_glyphs(shaped: RID) -> Dictionary[]: pass

  ## Returns composite character's bounds as offsets from the start of the line.
  func shaped_text_get_grapheme_bounds(shaped: RID, pos: int) -> Vector2: pass

  ## Returns direction of the text, inferred by the BiDi algorithm.
  func shaped_text_get_inferred_direction(shaped: RID) -> int: pass

  ## Breaks text to the lines and returns character ranges for each line.
  func shaped_text_get_line_breaks(shaped: RID, width: float, start: int = 0, break_flags: int = 3) -> PackedInt32Array: pass

  ## Breaks text to the lines and columns. Returns character ranges for each segment.
  func shaped_text_get_line_breaks_adv(shaped: RID, width: PackedFloat32Array, start: int = 0, once: bool = true, break_flags: int = 3) -> PackedInt32Array: pass

  ## Returns the glyph index of the inline object.
  func shaped_text_get_object_glyph(shaped: RID, key: Variant) -> int: pass

  ## Returns the character range of the inline object.
  func shaped_text_get_object_range(shaped: RID, key: Variant) -> Vector2i: pass

  ## Returns bounding rectangle of the inline object.
  func shaped_text_get_object_rect(shaped: RID, key: Variant) -> Rect2: pass

  ## Returns array of inline objects.
  func shaped_text_get_objects(shaped: RID) -> Array: pass

  ## Returns text orientation.
  func shaped_text_get_orientation(shaped: RID) -> int: pass

  ## Returns the parent buffer from which the substring originates.
  func shaped_text_get_parent(shaped: RID) -> RID: pass

  ## Returns `true` if text buffer is configured to display control characters.
  func shaped_text_get_preserve_control(shaped: RID) -> bool: pass

  ## Returns `true` if text buffer is configured to display hexadecimal codes in place of invalid characters.
  func shaped_text_get_preserve_invalid(shaped: RID) -> bool: pass

  ## Returns substring buffer character range in the parent buffer.
  func shaped_text_get_range(shaped: RID) -> Vector2i: pass

  ## Returns selection rectangles for the specified character range.
  func shaped_text_get_selection(shaped: RID, start: int, end: int) -> PackedVector2Array: pass

  ## Returns size of the text.
  func shaped_text_get_size(shaped: RID) -> Vector2: pass

  ## Returns extra spacing added between glyphs or lines in pixels.
  func shaped_text_get_spacing(shaped: RID, spacing: int) -> int: pass

  ## Returns the position of the overrun trim.
  func shaped_text_get_trim_pos(shaped: RID) -> int: pass

  ## Returns pixel offset of the underline below the baseline.
  func shaped_text_get_underline_position(shaped: RID) -> float: pass

  ## Returns thickness of the underline.
  func shaped_text_get_underline_thickness(shaped: RID) -> float: pass

  ## Returns width (for horizontal layout) or height (for vertical) of the text.
  func shaped_text_get_width(shaped: RID) -> float: pass

  ## Breaks text into words and returns array of character ranges. Use `grapheme_flags` to set what characters are used for breaking.
  func shaped_text_get_word_breaks(shaped: RID, grapheme_flags: int = 264, skip_grapheme_flags: int = 4) -> PackedInt32Array: pass

  ## Returns `true` if an object with `key` is embedded in this shaped text buffer.
  func shaped_text_has_object(shaped: RID, key: Variant) -> bool: pass

  ## Returns `true` if text buffer contains any visible characters.
  func shaped_text_has_visible_chars(shaped: RID) -> bool: pass

  ## Returns grapheme index at the specified pixel offset at the baseline, or `-1` if none is found.
  func shaped_text_hit_test_grapheme(shaped: RID, coords: float) -> int: pass

  ## Returns caret character offset at the specified pixel offset at the baseline. This function always returns a valid position.
  func shaped_text_hit_test_position(shaped: RID, coords: float) -> int: pass

  ## Returns `true` if buffer is successfully shaped.
  func shaped_text_is_ready(shaped: RID) -> bool: pass

  ## Returns composite character end position closest to the `pos`.
  func shaped_text_next_character_pos(shaped: RID, pos: int) -> int: pass

  ## Returns grapheme end position closest to the `pos`.
  func shaped_text_next_grapheme_pos(shaped: RID, pos: int) -> int: pass

  ## Trims text if it exceeds the given width.
  func shaped_text_overrun_trim_to_width(shaped: RID, width: float = 0, overrun_trim_flags: int = 0) -> void: pass

  ## Returns composite character start position closest to the `pos`.
  func shaped_text_prev_character_pos(shaped: RID, pos: int) -> int: pass

  ## Returns grapheme start position closest to the `pos`.
  func shaped_text_prev_grapheme_pos(shaped: RID, pos: int) -> int: pass

  ## Sets new size and alignment of embedded object.
  func shaped_text_resize_object(shaped: RID, key: Variant, size: Vector2, inline_align: int = 5, baseline: float = 0.0) -> bool: pass

  ## Overrides BiDi for the structured text.
  func shaped_text_set_bidi_override(shaped: RID, override: Array) -> void: pass

  ## Sets ellipsis character used for text clipping.
  func shaped_text_set_custom_ellipsis(shaped: RID, char: int) -> void: pass

  ## Sets custom punctuation character list, used for word breaking. If set to empty string, server defaults are used.
  func shaped_text_set_custom_punctuation(shaped: RID, punct: String) -> void: pass

  ## Sets desired text direction. If set to `DIRECTION_AUTO`, direction will be detected based on the buffer contents and current locale.
  func shaped_text_set_direction(shaped: RID, direction: int = 0) -> void: pass

  ## Sets desired text orientation.
  func shaped_text_set_orientation(shaped: RID, orientation: int = 0) -> void: pass

  ## If set to `true` text buffer will display control characters.
  func shaped_text_set_preserve_control(shaped: RID, enabled: bool) -> void: pass

  ## If set to `true` text buffer will display invalid characters as hexadecimal codes, otherwise nothing is displayed.
  func shaped_text_set_preserve_invalid(shaped: RID, enabled: bool) -> void: pass

  ## Sets extra spacing added between glyphs or lines in pixels.
  func shaped_text_set_spacing(shaped: RID, spacing: int, value: int) -> void: pass

  ## Shapes buffer if it's not shaped. Returns `true` if the string is shaped successfully.
  func shaped_text_shape(shaped: RID) -> bool: pass

  ## Returns text glyphs in the logical order.
  func shaped_text_sort_logical(shaped: RID) -> Dictionary[]: pass

  ## Returns text buffer for the substring of the text in the `shaped` text buffer (including inline objects).
  func shaped_text_substr(shaped: RID, start: int, length: int) -> RID: pass

  ## Aligns shaped text to the given tab-stops.
  func shaped_text_tab_align(shaped: RID, tab_stops: PackedFloat32Array) -> float: pass

  ## Returns `true` if `string` is likely to be an attempt at confusing the reader.
  func spoof_check(string: String) -> bool: pass

  ## Returns array of the composite character boundaries.
  func string_get_character_breaks(string: String, language: String = "") -> PackedInt32Array: pass

  ## Returns an array of the word break boundaries. Elements in the returned array are the offsets of the start and end of words. Therefore the length of the array is always even.
  func string_get_word_breaks(string: String, language: String = "", chars_per_line: int = 0) -> PackedInt32Array: pass

  ## Returns the string converted to `lowercase`.
  func string_to_lower(string: String, language: String = "") -> String: pass

  ## Returns the string converted to `Title Case`.
  func string_to_title(string: String, language: String = "") -> String: pass

  ## Returns the string converted to `UPPERCASE`.
  func string_to_upper(string: String, language: String = "") -> String: pass

  ## Strips diacritics from the string.
  func strip_diacritics(string: String) -> String: pass

  ## Converts the given OpenType tag to the readable name of a feature, variation, script, or language.
  func tag_to_name(tag: int) -> String: pass

  ## Font glyphs are rasterized as 1-bit bitmaps.
  const FONT_ANTIALIASING_NONE = 0

  ## Font glyphs are rasterized as 8-bit grayscale anti-aliased bitmaps.
  const FONT_ANTIALIASING_GRAY = 1

  ## Font glyphs are rasterized for LCD screens.
  const FONT_ANTIALIASING_LCD = 2

  ## Unknown or unsupported subpixel layout, LCD subpixel antialiasing is disabled.
  const FONT_LCD_SUBPIXEL_LAYOUT_NONE = 0

  ## Horizontal RGB subpixel layout.
  const FONT_LCD_SUBPIXEL_LAYOUT_HRGB = 1

  ## Horizontal BGR subpixel layout.
  const FONT_LCD_SUBPIXEL_LAYOUT_HBGR = 2

  ## Vertical RGB subpixel layout.
  const FONT_LCD_SUBPIXEL_LAYOUT_VRGB = 3

  ## Vertical BGR subpixel layout.
  const FONT_LCD_SUBPIXEL_LAYOUT_VBGR = 4

  ## Represents the size of the `FontLCDSubpixelLayout` enum.
  const FONT_LCD_SUBPIXEL_LAYOUT_MAX = 5

  ## Text direction is determined based on contents and current locale.
  const DIRECTION_AUTO = 0

  ## Text is written from left to right.
  const DIRECTION_LTR = 1

  ## Text is written from right to left.
  const DIRECTION_RTL = 2

  ## Text writing direction is the same as base string writing direction. Used for BiDi override only.
  const DIRECTION_INHERITED = 3

  ## Text is written horizontally.
  const ORIENTATION_HORIZONTAL = 0

  ## Left to right text is written vertically from top to bottom.
  const ORIENTATION_VERTICAL = 1

  ## Do not justify text.
  const JUSTIFICATION_NONE = 0

  ## Justify text by adding and removing kashidas.
  const JUSTIFICATION_KASHIDA = 1

  ## Justify text by changing width of the spaces between the words.
  const JUSTIFICATION_WORD_BOUND = 2

  ## Remove trailing and leading spaces from the justified text.
  const JUSTIFICATION_TRIM_EDGE_SPACES = 4

  ## Only apply justification to the part of the text after the last tab.
  const JUSTIFICATION_AFTER_LAST_TAB = 8

  ## Apply justification to the trimmed line with ellipsis.
  const JUSTIFICATION_CONSTRAIN_ELLIPSIS = 16

  ## Do not apply justification to the last line of the paragraph.
  const JUSTIFICATION_SKIP_LAST_LINE = 32

  ## Do not apply justification to the last line of the paragraph with visible characters (takes precedence over `JUSTIFICATION_SKIP_LAST_LINE`).
  const JUSTIFICATION_SKIP_LAST_LINE_WITH_VISIBLE_CHARS = 64

  ## Always apply justification to the paragraphs with a single line (`JUSTIFICATION_SKIP_LAST_LINE` and `JUSTIFICATION_SKIP_LAST_LINE_WITH_VISIBLE_CHARS` are ignored).
  const JUSTIFICATION_DO_NOT_SKIP_SINGLE_LINE = 128

  ## Autowrap is disabled.
  const AUTOWRAP_OFF = 0

  ## Wraps the text inside the node's bounding rectangle by allowing to break lines at arbitrary positions, which is useful when very limited space is available.
  const AUTOWRAP_ARBITRARY = 1

  ## Wraps the text inside the node's bounding rectangle by soft-breaking between words.
  const AUTOWRAP_WORD = 2

  ## Behaves similarly to `AUTOWRAP_WORD`, but force-breaks a word if that single word does not fit in one line.
  const AUTOWRAP_WORD_SMART = 3

  ## Do not break the line.
  const BREAK_NONE = 0

  ## Break the line at the line mandatory break characters (e.g. `"\n"`).
  const BREAK_MANDATORY = 1

  ## Break the line between the words.
  const BREAK_WORD_BOUND = 2

  ## Break the line between any unconnected graphemes.
  const BREAK_GRAPHEME_BOUND = 4

  ## Should be used only in conjunction with `BREAK_WORD_BOUND`, break the line between any unconnected graphemes, if it's impossible to break it between the words.
  const BREAK_ADAPTIVE = 8

  ## Remove edge spaces from the broken line segments.
  const BREAK_TRIM_EDGE_SPACES = 16

  ## Subtract first line indentation width from all lines after the first one.
  const BREAK_TRIM_INDENT = 32

  ## Remove spaces and line break characters from the start of broken line segments.
  const BREAK_TRIM_START_EDGE_SPACES = 64

  ## Remove spaces and line break characters from the end of broken line segments.
  const BREAK_TRIM_END_EDGE_SPACES = 128

  ## Trims text before the shaping. e.g, increasing `Label.visible_characters` or `RichTextLabel.visible_characters` value is visually identical to typing the text.
  const VC_CHARS_BEFORE_SHAPING = 0

  ## Displays glyphs that are mapped to the first `Label.visible_characters` or `RichTextLabel.visible_characters` characters from the beginning of the text.
  const VC_CHARS_AFTER_SHAPING = 1

  ## Displays `Label.visible_ratio` or `RichTextLabel.visible_ratio` glyphs, starting from the left or from the right, depending on `Control.layout_direction` value.
  const VC_GLYPHS_AUTO = 2

  ## Displays `Label.visible_ratio` or `RichTextLabel.visible_ratio` glyphs, starting from the left.
  const VC_GLYPHS_LTR = 3

  ## Displays `Label.visible_ratio` or `RichTextLabel.visible_ratio` glyphs, starting from the right.
  const VC_GLYPHS_RTL = 4

  ## No text trimming is performed.
  const OVERRUN_NO_TRIMMING = 0

  ## Trims the text per character.
  const OVERRUN_TRIM_CHAR = 1

  ## Trims the text per word.
  const OVERRUN_TRIM_WORD = 2

  ## Trims the text per character and adds an ellipsis to indicate that parts are hidden if trimmed text is 6 characters or longer.
  const OVERRUN_TRIM_ELLIPSIS = 3

  ## Trims the text per word and adds an ellipsis to indicate that parts are hidden if trimmed text is 6 characters or longer.
  const OVERRUN_TRIM_WORD_ELLIPSIS = 4

  ## Trims the text per character and adds an ellipsis to indicate that parts are hidden regardless of trimmed text length.
  const OVERRUN_TRIM_ELLIPSIS_FORCE = 5

  ## Trims the text per word and adds an ellipsis to indicate that parts are hidden regardless of trimmed text length.
  const OVERRUN_TRIM_WORD_ELLIPSIS_FORCE = 6

  ## No trimming is performed.
  const OVERRUN_NO_TRIM = 0

  ## Trims the text when it exceeds the given width.
  const OVERRUN_TRIM = 1

  ## Trims the text per word instead of per grapheme.
  const OVERRUN_TRIM_WORD_ONLY = 2

  ## Determines whether an ellipsis should be added at the end of the text.
  const OVERRUN_ADD_ELLIPSIS = 4

  ## Determines whether the ellipsis at the end of the text is enforced and may not be hidden.
  const OVERRUN_ENFORCE_ELLIPSIS = 8

  ## Accounts for the text being justified before attempting to trim it (see `JustificationFlag`).
  const OVERRUN_JUSTIFICATION_AWARE = 16

  ## Determines whether the ellipsis should be added regardless of the string length, otherwise it is added only if the string is 6 characters or longer.
  const OVERRUN_SHORT_STRING_ELLIPSIS = 32

  ## Grapheme is supported by the font, and can be drawn.
  const GRAPHEME_IS_VALID = 1

  ## Grapheme is part of right-to-left or bottom-to-top run.
  const GRAPHEME_IS_RTL = 2

  ## Grapheme is not part of source text, it was added by justification process.
  const GRAPHEME_IS_VIRTUAL = 4

  ## Grapheme is whitespace.
  const GRAPHEME_IS_SPACE = 8

  ## Grapheme is mandatory break point (e.g. `"\n"`).
  const GRAPHEME_IS_BREAK_HARD = 16

  ## Grapheme is optional break point (e.g. space).
  const GRAPHEME_IS_BREAK_SOFT = 32

  ## Grapheme is the tabulation character.
  const GRAPHEME_IS_TAB = 64

  ## Grapheme is kashida.
  const GRAPHEME_IS_ELONGATION = 128

  ## Grapheme is punctuation character.
  const GRAPHEME_IS_PUNCTUATION = 256

  ## Grapheme is underscore character.
  const GRAPHEME_IS_UNDERSCORE = 512

  ## Grapheme is connected to the previous grapheme. Breaking line before this grapheme is not safe.
  const GRAPHEME_IS_CONNECTED = 1024

  ## It is safe to insert a U+0640 before this grapheme for elongation.
  const GRAPHEME_IS_SAFE_TO_INSERT_TATWEEL = 2048

  ## Grapheme is an object replacement character for the embedded object.
  const GRAPHEME_IS_EMBEDDED_OBJECT = 4096

  ## Grapheme is a soft hyphen.
  const GRAPHEME_IS_SOFT_HYPHEN = 8192

  ## Disables font hinting (smoother but less crisp).
  const HINTING_NONE = 0

  ## Use the light font hinting mode.
  const HINTING_LIGHT = 1

  ## Use the default font hinting mode (crisper but less smooth).
  const HINTING_NORMAL = 2

  ## Glyph horizontal position is rounded to the whole pixel size, each glyph is rasterized once.
  const SUBPIXEL_POSITIONING_DISABLED = 0

  ## Glyph horizontal position is rounded based on font size.
  const SUBPIXEL_POSITIONING_AUTO = 1

  ## Glyph horizontal position is rounded to one half of the pixel size, each glyph is rasterized up to two times.
  const SUBPIXEL_POSITIONING_ONE_HALF = 2

  ## Glyph horizontal position is rounded to one quarter of the pixel size, each glyph is rasterized up to four times.
  const SUBPIXEL_POSITIONING_ONE_QUARTER = 3

  ## Maximum font size which will use "one half of the pixel" subpixel positioning in `SUBPIXEL_POSITIONING_AUTO` mode.
  const SUBPIXEL_POSITIONING_ONE_HALF_MAX_SIZE = 20

  ## Maximum font size which will use "one quarter of the pixel" subpixel positioning in `SUBPIXEL_POSITIONING_AUTO` mode.
  const SUBPIXEL_POSITIONING_ONE_QUARTER_MAX_SIZE = 16

  ## TextServer supports simple text layouts.
  const FEATURE_SIMPLE_LAYOUT = 1

  ## TextServer supports bidirectional text layouts.
  const FEATURE_BIDI_LAYOUT = 2

  ## TextServer supports vertical layouts.
  const FEATURE_VERTICAL_LAYOUT = 4

  ## TextServer supports complex text shaping.
  const FEATURE_SHAPING = 8

  ## TextServer supports justification using kashidas.
  const FEATURE_KASHIDA_JUSTIFICATION = 16

  ## TextServer supports complex line/word breaking rules (e.g. dictionary based).
  const FEATURE_BREAK_ITERATORS = 32

  ## TextServer supports loading bitmap fonts.
  const FEATURE_FONT_BITMAP = 64

  ## TextServer supports loading dynamic (TrueType, OpeType, etc.) fonts.
  const FEATURE_FONT_DYNAMIC = 128

  ## TextServer supports multichannel signed distance field dynamic font rendering.
  const FEATURE_FONT_MSDF = 256

  ## TextServer supports loading system fonts.
  const FEATURE_FONT_SYSTEM = 512

  ## TextServer supports variable fonts.
  const FEATURE_FONT_VARIABLE = 1024

  ## TextServer supports locale dependent and context sensitive case conversion.
  const FEATURE_CONTEXT_SENSITIVE_CASE_CONVERSION = 2048

  ## TextServer require external data file for some features, see `load_support_data`.
  const FEATURE_USE_SUPPORT_DATA = 4096

  ## TextServer supports UAX #31 identifier validation, see `is_valid_identifier`.
  const FEATURE_UNICODE_IDENTIFIERS = 8192

  ## TextServer supports [url=https://unicode.org/reports/tr36/]Unicode Technical Report #36[/url] and [url=https://unicode.org/reports/tr39/]Unicode Technical Standard #39[/url] based spoof detection features.
  const FEATURE_UNICODE_SECURITY = 16384

  ## Contour point is on the curve.
  const CONTOUR_CURVE_TAG_ON = 1

  ## Contour point isn't on the curve, but serves as a control point for a conic (quadratic) Bézier arc.
  const CONTOUR_CURVE_TAG_OFF_CONIC = 0

  ## Contour point isn't on the curve, but serves as a control point for a cubic Bézier arc.
  const CONTOUR_CURVE_TAG_OFF_CUBIC = 2

  ## Spacing for each glyph.
  const SPACING_GLYPH = 0

  ## Spacing for the space character.
  const SPACING_SPACE = 1

  ## Spacing at the top of the line.
  const SPACING_TOP = 2

  ## Spacing at the bottom of the line.
  const SPACING_BOTTOM = 3

  ## Represents the size of the `SpacingType` enum.
  const SPACING_MAX = 4

  ## Font is bold.
  const FONT_BOLD = 1

  ## Font is italic or oblique.
  const FONT_ITALIC = 2

  ## Font has fixed-width characters (also known as monospace).
  const FONT_FIXED_WIDTH = 4

  ## Use default Unicode BiDi algorithm.
  const STRUCTURED_TEXT_DEFAULT = 0

  ## BiDi override for URI.
  const STRUCTURED_TEXT_URI = 1

  ## BiDi override for file path.
  const STRUCTURED_TEXT_FILE = 2

  ## BiDi override for email.
  const STRUCTURED_TEXT_EMAIL = 3

  ## BiDi override for lists. Structured text options: list separator `String`.
  const STRUCTURED_TEXT_LIST = 4

  ## BiDi override for GDScript.
  const STRUCTURED_TEXT_GDSCRIPT = 5

  ## User defined structured text BiDi override function.
  const STRUCTURED_TEXT_CUSTOM = 6

  ## Bitmap font is not scaled.
  const FIXED_SIZE_SCALE_DISABLE = 0

  ## Bitmap font is scaled to the closest integer multiple of the font's fixed size. This is the recommended option for pixel art fonts.
  const FIXED_SIZE_SCALE_INTEGER_ONLY = 1

  ## Bitmap font is scaled to an arbitrary (fractional) size. This is the recommended option for non-pixel art fonts.
  const FIXED_SIZE_SCALE_ENABLED = 2
