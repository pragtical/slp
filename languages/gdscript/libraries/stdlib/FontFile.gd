## Holds font source data and prerendered glyph cache, imported from a dynamic or a bitmap font.
class FontFile extends Font:

  ## Removes all font cache entries.
  func clear_cache() -> void: pass

  ## Removes all rendered glyph information from the cache entry.
  func clear_glyphs(cache_index: int, size: Vector2i) -> void: pass

  ## Removes all kerning overrides.
  func clear_kerning_map(cache_index: int, size: int) -> void: pass

  ## Removes all font sizes from the cache entry.
  func clear_size_cache(cache_index: int) -> void: pass

  ## Removes all textures from font cache entry.
  func clear_textures(cache_index: int, size: Vector2i) -> void: pass

  ## Returns the font ascent (number of pixels above the baseline).
  func get_cache_ascent(cache_index: int, size: int) -> float: pass

  ## Returns number of the font cache entries.
  func get_cache_count() -> int: pass

  ## Returns the font descent (number of pixels below the baseline).
  func get_cache_descent(cache_index: int, size: int) -> float: pass

  ## Returns scaling factor of the color bitmap font.
  func get_cache_scale(cache_index: int, size: int) -> float: pass

  ## Returns pixel offset of the underline below the baseline.
  func get_cache_underline_position(cache_index: int, size: int) -> float: pass

  ## Returns thickness of the underline in pixels.
  func get_cache_underline_thickness(cache_index: int, size: int) -> float: pass

  ## Returns character code associated with `glyph_index`, or `0` if `glyph_index` is invalid. See `get_glyph_index`.
  func get_char_from_glyph_index(size: int, glyph_index: int) -> int: pass

  ## Returns embolden strength, if is not equal to zero, emboldens the font outlines. Negative values reduce the outline thickness.
  func get_embolden(cache_index: int) -> float: pass

  ## Returns extra baseline offset (as a fraction of font height).
  func get_extra_baseline_offset(cache_index: int) -> float: pass

  ## Returns spacing for `spacing` in pixels (not relative to the font size).
  func get_extra_spacing(cache_index: int, spacing: int) -> int: pass

  ## Returns an active face index in the TrueType / OpenType collection.
  func get_face_index(cache_index: int) -> int: pass

  ## Returns glyph advance (offset of the next glyph).
  func get_glyph_advance(cache_index: int, size: int, glyph: int) -> Vector2: pass

  ## Returns the glyph index of a `char`, optionally modified by the `variation_selector`.
  func get_glyph_index(size: int, char: int, variation_selector: int) -> int: pass

  ## Returns list of rendered glyphs in the cache entry.
  func get_glyph_list(cache_index: int, size: Vector2i) -> PackedInt32Array: pass

  ## Returns glyph offset from the baseline.
  func get_glyph_offset(cache_index: int, size: Vector2i, glyph: int) -> Vector2: pass

  ## Returns glyph size.
  func get_glyph_size(cache_index: int, size: Vector2i, glyph: int) -> Vector2: pass

  ## Returns index of the cache texture containing the glyph.
  func get_glyph_texture_idx(cache_index: int, size: Vector2i, glyph: int) -> int: pass

  ## Returns rectangle in the cache texture containing the glyph.
  func get_glyph_uv_rect(cache_index: int, size: Vector2i, glyph: int) -> Rect2: pass

  ## Returns kerning for the pair of glyphs.
  func get_kerning(cache_index: int, size: int, glyph_pair: Vector2i) -> Vector2: pass

  ## Returns list of the kerning overrides.
  func get_kerning_list(cache_index: int, size: int) -> Vector2i[]: pass

  ## Returns `true` if support override is enabled for the `language`.
  func get_language_support_override(language: String) -> bool: pass

  ## Returns list of language support overrides.
  func get_language_support_overrides() -> PackedStringArray: pass

  ## Returns `true` if support override is enabled for the `script`.
  func get_script_support_override(script: String) -> bool: pass

  ## Returns list of script support overrides.
  func get_script_support_overrides() -> PackedStringArray: pass

  ## Returns list of the font sizes in the cache. Each size is `Vector2i` with font size and outline size.
  func get_size_cache_list(cache_index: int) -> Vector2i[]: pass

  ## Returns number of textures used by font cache entry.
  func get_texture_count(cache_index: int, size: Vector2i) -> int: pass

  ## Returns a copy of the font cache texture image.
  func get_texture_image(cache_index: int, size: Vector2i, texture_index: int) -> Image: pass

  ## Returns a copy of the array containing glyph packing data.
  func get_texture_offsets(cache_index: int, size: Vector2i, texture_index: int) -> PackedInt32Array: pass

  ## Returns 2D transform, applied to the font outlines, can be used for slanting, flipping and rotating glyphs.
  func get_transform(cache_index: int) -> Transform2D: pass

  ## Returns variation coordinates for the specified font cache entry. See `Font.get_supported_variation_list` for more info.
  func get_variation_coordinates(cache_index: int) -> Dictionary: pass

  ## Loads an AngelCode BMFont (.fnt, .font) bitmap font from file `path`.
  func load_bitmap_font(path: String) -> int: pass

  ## Loads a TrueType (.ttf), OpenType (.otf), WOFF (.woff), WOFF2 (.woff2) or Type 1 (.pfb, .pfm) dynamic font from file `path`.
  func load_dynamic_font(path: String) -> int: pass

  ## Removes specified font cache entry.
  func remove_cache(cache_index: int) -> void: pass

  ## Removes specified rendered glyph information from the cache entry.
  func remove_glyph(cache_index: int, size: Vector2i, glyph: int) -> void: pass

  ## Removes kerning override for the pair of glyphs.
  func remove_kerning(cache_index: int, size: int, glyph_pair: Vector2i) -> void: pass

  ## Remove language support override.
  func remove_language_support_override(language: String) -> void: pass

  ## Removes script support override.
  func remove_script_support_override(script: String) -> void: pass

  ## Removes specified font size from the cache entry.
  func remove_size_cache(cache_index: int, size: Vector2i) -> void: pass

  ## Removes specified texture from the cache entry.
  func remove_texture(cache_index: int, size: Vector2i, texture_index: int) -> void: pass

  ## Renders specified glyph to the font cache texture.
  func render_glyph(cache_index: int, size: Vector2i, index: int) -> void: pass

  ## Renders the range of characters to the font cache texture.
  func render_range(cache_index: int, size: Vector2i, start: int, end: int) -> void: pass

  ## Sets the font ascent (number of pixels above the baseline).
  func set_cache_ascent(cache_index: int, size: int, ascent: float) -> void: pass

  ## Sets the font descent (number of pixels below the baseline).
  func set_cache_descent(cache_index: int, size: int, descent: float) -> void: pass

  ## Sets scaling factor of the color bitmap font.
  func set_cache_scale(cache_index: int, size: int, scale: float) -> void: pass

  ## Sets pixel offset of the underline below the baseline.
  func set_cache_underline_position(cache_index: int, size: int, underline_position: float) -> void: pass

  ## Sets thickness of the underline in pixels.
  func set_cache_underline_thickness(cache_index: int, size: int, underline_thickness: float) -> void: pass

  ## Sets embolden strength, if is not equal to zero, emboldens the font outlines. Negative values reduce the outline thickness.
  func set_embolden(cache_index: int, strength: float) -> void: pass

  ## Sets extra baseline offset (as a fraction of font height).
  func set_extra_baseline_offset(cache_index: int, baseline_offset: float) -> void: pass

  ## Sets the spacing for `spacing` to `value` in pixels (not relative to the font size).
  func set_extra_spacing(cache_index: int, spacing: int, value: int) -> void: pass

  ## Sets an active face index in the TrueType / OpenType collection.
  func set_face_index(cache_index: int, face_index: int) -> void: pass

  ## Sets glyph advance (offset of the next glyph).
  func set_glyph_advance(cache_index: int, size: int, glyph: int, advance: Vector2) -> void: pass

  ## Sets glyph offset from the baseline.
  func set_glyph_offset(cache_index: int, size: Vector2i, glyph: int, offset: Vector2) -> void: pass

  ## Sets glyph size.
  func set_glyph_size(cache_index: int, size: Vector2i, glyph: int, gl_size: Vector2) -> void: pass

  ## Sets index of the cache texture containing the glyph.
  func set_glyph_texture_idx(cache_index: int, size: Vector2i, glyph: int, texture_idx: int) -> void: pass

  ## Sets rectangle in the cache texture containing the glyph.
  func set_glyph_uv_rect(cache_index: int, size: Vector2i, glyph: int, uv_rect: Rect2) -> void: pass

  ## Sets kerning for the pair of glyphs.
  func set_kerning(cache_index: int, size: int, glyph_pair: Vector2i, kerning: Vector2) -> void: pass

  ## Adds override for `Font.is_language_supported`.
  func set_language_support_override(language: String, supported: bool) -> void: pass

  ## Adds override for `Font.is_script_supported`.
  func set_script_support_override(script: String, supported: bool) -> void: pass

  ## Sets font cache texture image.
  func set_texture_image(cache_index: int, size: Vector2i, texture_index: int, image: Image) -> void: pass

  ## Sets array containing glyph packing data.
  func set_texture_offsets(cache_index: int, size: Vector2i, texture_index: int, offset: PackedInt32Array) -> void: pass

  ## Sets 2D transform, applied to the font outlines, can be used for slanting, flipping, and rotating glyphs.
  func set_transform(cache_index: int, transform: Transform2D) -> void: pass

  ## Sets variation coordinates for the specified font cache entry. See `Font.get_supported_variation_list` for more info.
  func set_variation_coordinates(cache_index: int, variation_coordinates: Dictionary) -> void: pass

  ## If set to `true`, system fonts can be automatically used as fallbacks.
  var allow_system_fallback: bool

  ## Font anti-aliasing mode.
  var antialiasing: int

  ## Contents of the dynamic font source file.
  var data: PackedByteArray

  ## If set to `true`, embedded font bitmap loading is disabled (bitmap-only and color fonts ignore this property).
  var disable_embedded_bitmaps: bool

  ## Font size, used only for the bitmap fonts.
  var fixed_size: int

  ## Scaling mode, used only for the bitmap fonts with `fixed_size` greater than zero.
  var fixed_size_scale_mode: int

  ## Font family name.
  var font_name: String

  ## Font stretch amount, compared to a normal width. A percentage value between `50%` and `200%`.
  var font_stretch: int

  ## Font style flags.
  var font_style: int

  ## Weight (boldness) of the font. A value in the `100...999` range, normal font weight is `400`, bold font weight is `700`.
  var font_weight: int

  ## If set to `true`, auto-hinting is supported and preferred over font built-in hinting. Used by dynamic fonts only (MSDF fonts don't support hinting).
  var force_autohinter: bool

  ## If set to `true`, generate mipmaps for the font textures.
  var generate_mipmaps: bool

  ## Font hinting mode. Used by dynamic fonts only.
  var hinting: int

  ## If set to `true`, when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
  var keep_rounding_remainders: bool

  ## If set to `true`, color modulation is applied when drawing colored glyphs, otherwise it's applied to the monochrome glyphs only.
  var modulate_color_glyphs: bool

  ## The width of the range around the shape between the minimum and maximum representable signed distance. If using font outlines, `msdf_pixel_range` must be set to at least twice the size of the largest font outline. The default `msdf_pixel_range` value of `16` allows outline sizes up to `8` to look correct.
  var msdf_pixel_range: int

  ## Source font size used to generate MSDF textures. Higher values allow for more precision, but are slower to render and require more memory. Only increase this value if you notice a visible lack of precision in glyph rendering.
  var msdf_size: int

  ## If set to `true`, glyphs of all sizes are rendered using single multichannel signed distance field (MSDF) generated from the dynamic font vector data. Since this approach does not rely on rasterizing the font every time its size changes, this allows for resizing the font in real-time without any performance penalty. Text will also not look grainy for `Control`s that are scaled down (or for `Label3D`s viewed from a long distance). As a downside, font hinting is not available with MSDF. The lack of font hinting may result in less crisp and less readable fonts at small sizes.
  var multichannel_signed_distance_field: bool

  ## Font OpenType feature set override.
  var opentype_feature_overrides: Dictionary

  ## If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See `Viewport.oversampling`. This value doesn't override the [code skip-lint]oversampling[/code] parameter of [code skip-lint]draw_*[/code] methods.
  var oversampling: float

  ## Font style name.
  var style_name: String

  ## Font glyph subpixel positioning mode. Subpixel positioning provides shaper text and better kerning for smaller font sizes, at the cost of higher memory usage and lower font rasterization speed. Use `TextServer.SUBPIXEL_POSITIONING_AUTO` to automatically enable it based on the font size.
  var subpixel_positioning: int

  ## If set to `true`, font uses a built-in `.notdef` glyph to substitute missing glyphs, otherwise a hex code box is used.
  var use_missing_glyph: bool
