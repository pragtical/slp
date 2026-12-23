## A control for displaying text that can contain different font styles, images, and basic formatting.
class RichTextLabel extends Control:

  ## Adds a horizontal rule that can be used to separate content.
  func add_hr(width: int = 90, height: int = 2, color: Color = Color(1, 1, 1, 1), alignment: int = 1, width_in_percent: bool = true, height_in_percent: bool = false) -> void: pass

  ## Adds an image's opening and closing tags to the tag stack, optionally providing a `width` and `height` to resize the image, a `color` to tint the image and a `region` to only use parts of the image.
  func add_image(image: Texture2D, width: float = 0, height: float = 0, color: Color = Color(1, 1, 1, 1), inline_align: int = 5, region: Rect2 = Rect2(0, 0, 0, 0), key: Variant = null, pad: bool = false, tooltip: String = "", width_unit: int = 0, height_unit: int = 0, alt_text: String = "") -> void: pass

  ## Adds raw non-BBCode-parsed text to the tag stack.
  func add_text(text: String) -> void: pass

  ## Parses `bbcode` and adds tags to the tag stack as needed.
  func append_text(bbcode: String) -> void: pass

  ## Clears the tag stack, causing the label to display nothing.
  func clear() -> void: pass

  ## Clears the current selection.
  func deselect() -> void: pass

  ## Returns the line number of the character position provided. Line and character numbers are both zero-indexed.
  func get_character_line(character: int) -> int: pass

  ## Returns the paragraph number of the character position provided. Paragraph and character numbers are both zero-indexed.
  func get_character_paragraph(character: int) -> int: pass

  ## Returns the height of the content.
  func get_content_height() -> int: pass

  ## Returns the width of the content.
  func get_content_width() -> int: pass

  ## Returns the total number of lines in the text. Wrapped text is counted as multiple lines.
  func get_line_count() -> int: pass

  ## Returns the height of the line found at the provided index.
  func get_line_height(line: int) -> int: pass

  ## Returns the vertical offset of the line found at the provided index.
  func get_line_offset(line: int) -> float: pass

  ## Returns the indexes of the first and last visible characters for the given `line`, as a `Vector2i`.
  func get_line_range(line: int) -> Vector2i: pass

  ## Returns the width of the line found at the provided index.
  func get_line_width(line: int) -> int: pass

  ## Returns the `PopupMenu` of this `RichTextLabel`. By default, this menu is displayed when right-clicking on the `RichTextLabel`.
  func get_menu() -> PopupMenu: pass

  ## Returns the total number of paragraphs (newlines or `p` tags in the tag stack's text tags). Considers wrapped text as one paragraph.
  func get_paragraph_count() -> int: pass

  ## Returns the vertical offset of the paragraph found at the provided index.
  func get_paragraph_offset(paragraph: int) -> float: pass

  ## Returns the text without BBCode mark-up.
  func get_parsed_text() -> String: pass

  ## Returns the font size that is currently used for rendering. When `resize_font_to_fit` is enabled, this returns the automatically calculated font size. Otherwise, it returns the theme font size.
  func get_rendered_font_size() -> int: pass

  ## Returns the current selection text. Does not include BBCodes.
  func get_selected_text() -> String: pass

  ## Returns the current selection's first character index if a selection is active, `-1` otherwise. Does not include BBCodes.
  func get_selection_from() -> int: pass

  ## Returns the current selection's vertical line offset if a selection is active, `-1.0` otherwise.
  func get_selection_line_offset() -> float: pass

  ## Returns the current selection's last character index if a selection is active, `-1` otherwise. Does not include BBCodes.
  func get_selection_to() -> int: pass

  ## Returns the total number of characters from text tags. Does not include BBCodes.
  func get_total_character_count() -> int: pass

  ## Returns the vertical scrollbar.
  func get_v_scroll_bar() -> VScrollBar: pass

  ## Returns the bounding rectangle of the visible content.
  func get_visible_content_rect() -> Rect2i: pass

  ## Returns the number of visible lines.
  func get_visible_line_count() -> int: pass

  ## Returns the number of visible paragraphs. A paragraph is considered visible if at least one of its lines is visible.
  func get_visible_paragraph_count() -> int: pass

  ## Installs a custom effect. This can also be done in the Inspector through the `custom_effects` property. `effect` should be a valid `RichTextEffect`.
  func install_effect(effect: Variant) -> void: pass

  ## Invalidates `paragraph` and all subsequent paragraphs cache.
  func invalidate_paragraph(paragraph: int) -> bool: pass

  ## If `threaded` is enabled, returns `true` if the background thread has finished text processing, otherwise always returns `true`.
  func is_finished() -> bool: pass

  ## Returns whether the menu is visible. Use this instead of `get_menu().visible` to improve performance (so the creation of the menu is avoided).
  func is_menu_visible() -> bool: pass

  ## If `threaded` is enabled, returns `true` if the background thread has finished text processing, otherwise always returns `true`.
  func is_ready() -> bool: pass

  ## Executes a given action as defined in the `MenuItems` enum.
  func menu_option(option: int) -> void: pass

  ## Adds a newline tag to the tag stack.
  func newline() -> void: pass

  ## The assignment version of `append_text`. Clears the tag stack and inserts the new content.
  func parse_bbcode(bbcode: String) -> void: pass

  ## Parses BBCode parameter `expressions` into a dictionary.
  func parse_expressions_for_values(expressions: PackedStringArray) -> Dictionary: pass

  ## Terminates the current tag. Use after `push_*` methods to close BBCodes manually. Does not need to follow `add_*` methods.
  func pop() -> void: pass

  ## Terminates all tags opened by `push_*` methods.
  func pop_all() -> void: pass

  ## Terminates tags opened after the last `push_context` call (including context marker), or all tags if there's no context marker on the stack.
  func pop_context() -> void: pass

  ## Adds a [code skip-lint]`bgcolor`[/code] tag to the tag stack.
  func push_bgcolor(bgcolor: Color) -> void: pass

  ## Adds a [code skip-lint]`font`[/code] tag with a bold font to the tag stack. This is the same as adding a [code skip-lint][/code] tag if not currently in a [code skip-lint][/code] tag.
  func push_bold() -> void: pass

  ## Adds a [code skip-lint]`font`[/code] tag with a bold italics font to the tag stack.
  func push_bold_italics() -> void: pass

  ## Adds a [code skip-lint]`cell`[/code] tag to the tag stack. Must be inside a [code skip-lint]`table`[/code] tag. See `push_table` for details. Use `set_table_column_expand` to set column expansion ratio, `set_cell_border_color` to set cell border, `set_cell_row_background_color` to set cell background, `set_cell_size_override` to override cell size, and `set_cell_padding` to set padding.
  func push_cell() -> void: pass

  ## Adds a [code skip-lint]`color`[/code] tag to the tag stack.
  func push_color(color: Color) -> void: pass

  ## Adds a context marker to the tag stack. See `pop_context`.
  func push_context() -> void: pass

  ## Adds a custom effect tag to the tag stack. The effect does not need to be in `custom_effects`. The environment is directly passed to the effect.
  func push_customfx(effect: RichTextEffect, env: Dictionary) -> void: pass

  ## Adds a [code skip-lint]`dropcap`[/code] tag to the tag stack. Drop cap (dropped capital) is a decorative element at the beginning of a paragraph that is larger than the rest of the text.
  func push_dropcap(string: String, font: Font, size: int, dropcap_margins: Rect2 = Rect2(0, 0, 0, 0), color: Color = Color(1, 1, 1, 1), outline_size: int = 0, outline_color: Color = Color(0, 0, 0, 0)) -> void: pass

  ## Adds a [code skip-lint]`fgcolor`[/code] tag to the tag stack.
  func push_fgcolor(fgcolor: Color) -> void: pass

  ## Adds a [code skip-lint]`font`[/code] tag to the tag stack. Overrides default fonts for its duration.
  func push_font(font: Font, font_size: int = 0) -> void: pass

  ## Adds a [code skip-lint]`font_size`[/code] tag to the tag stack. Overrides default font size for its duration.
  func push_font_size(font_size: int) -> void: pass

  ## Adds a [code skip-lint]`hint`[/code] tag to the tag stack. Same as BBCode [code skip-lint][hint=something]{text}[/hint][/code].
  func push_hint(description: String) -> void: pass

  ## Adds an [code skip-lint]`indent`[/code] tag to the tag stack. Multiplies `level` by current `tab_size` to determine new margin length.
  func push_indent(level: int) -> void: pass

  ## Adds a [code skip-lint]`font`[/code] tag with an italics font to the tag stack. This is the same as adding an [code skip-lint][/code] tag if not currently in a [code skip-lint][/code] tag.
  func push_italics() -> void: pass

  ## Adds language code used for text shaping algorithm and Open-Type font features.
  func push_language(language: String) -> void: pass

  ## Adds [code skip-lint]`ol`[/code] or [code skip-lint]`ul`[/code] tag to the tag stack. Multiplies `level` by current `tab_size` to determine new margin length.
  func push_list(level: int, type: int, capitalize: bool, bullet: String = "•") -> void: pass

  ## Adds a meta tag to the tag stack. Similar to the BBCode [code skip-lint][url=something]{text}[/url][/code], but supports non-`String` metadata types.
  func push_meta(data: Variant, underline_mode: int = 1, tooltip: String = "") -> void: pass

  ## Adds a [code skip-lint]`font`[/code] tag with a monospace font to the tag stack.
  func push_mono() -> void: pass

  ## Adds a [code skip-lint]`font`[/code] tag with a normal font to the tag stack.
  func push_normal() -> void: pass

  ## Adds a [code skip-lint]`outline_color`[/code] tag to the tag stack. Adds text outline for its duration.
  func push_outline_color(color: Color) -> void: pass

  ## Adds a [code skip-lint]`outline_size`[/code] tag to the tag stack. Overrides default text outline size for its duration.
  func push_outline_size(outline_size: int) -> void: pass

  ## Adds a [code skip-lint]`p`[/code] tag to the tag stack.
  func push_paragraph(alignment: int, base_direction: int = 0, language: String = "", st_parser: int = 0, justification_flags: int = 163, tab_stops: PackedFloat32Array = PackedFloat32Array()) -> void: pass

  ## Adds a [code skip-lint]`s`[/code] tag to the tag stack. If `color`'s alpha value is `0.0`, the current font's color with its alpha multiplied by [theme_item strikethrough_alpha] is used.
  func push_strikethrough(color: Color = Color(0, 0, 0, 0)) -> void: pass

  ## Adds a [code skip-lint][table=columns,inline_align][/code] tag to the tag stack. Use `set_table_column_expand` to set column expansion ratio. Use `push_cell` to add cells. `name` is used as the table name for assistive apps.
  func push_table(columns: int, inline_align: int = 0, align_to_row: int = -1, name: String = "") -> void: pass

  ## Adds a [code skip-lint][/code] tag to the tag stack. If `color`'s alpha value is `0.0`, the current font's color with its alpha multiplied by [theme_item underline_alpha] is used.
  func push_underline(color: Color = Color(0, 0, 0, 0)) -> void: pass

  ## Reloads custom effects. Useful when `custom_effects` is modified manually.
  func reload_effects() -> void: pass

  ## Removes a paragraph of content from the label. Returns `true` if the paragraph exists.
  func remove_paragraph(paragraph: int, no_invalidate: bool = false) -> bool: pass

  ## Scrolls the window's top line to match `line`.
  func scroll_to_line(line: int) -> void: pass

  ## Scrolls the window's top line to match the first line of the `paragraph`.
  func scroll_to_paragraph(paragraph: int) -> void: pass

  ## Scrolls to the beginning of the current selection.
  func scroll_to_selection() -> void: pass

  ## Selects all the text.
  func select_all() -> void: pass

  ## Sets the color of a table cell's border.
  func set_cell_border_color(color: Color) -> void: pass

  ## Sets inner padding of a table cell.
  func set_cell_padding(padding: Rect2) -> void: pass

  ## Sets the color of a table cell. Separate colors for alternating rows can be specified.
  func set_cell_row_background_color(odd_row_bg: Color, even_row_bg: Color) -> void: pass

  ## Sets minimum and maximum size overrides for a table cell.
  func set_cell_size_override(min_size: Vector2, max_size: Vector2) -> void: pass

  ## Edits the selected column's expansion options. If `expand` is `true`, the column expands in proportion to its expansion ratio versus the other columns' ratios.
  func set_table_column_expand(column: int, expand: bool, ratio: int = 1, shrink: bool = true) -> void: pass

  ## Sets table column name for assistive apps.
  func set_table_column_name(column: int, name: String) -> void: pass

  ## Updates the existing images with the key `key`. Only properties specified by `mask` bits are updated. See `add_image`.
  func update_image(key: Variant, mask: int, image: Texture2D, width: float = 0, height: float = 0, color: Color = Color(1, 1, 1, 1), inline_align: int = 5, region: Rect2 = Rect2(0, 0, 0, 0), pad: bool = false, tooltip: String = "", width_unit: int = 0, height_unit: int = 0) -> void: pass

  ## Triggered when the document is fully loaded.
  signal finished()

  ## Triggered when the user clicks on content between meta (URL) tags. If the meta is defined in BBCode, e.g. [code skip-lint][url={"key": "value"}]Text[/url][/code], then the parameter for this signal will always be a `String` type. If a particular type or an object is desired, the `push_meta` method must be used to manually insert the data into the tag stack. Alternatively, you can convert the `String` input to the desired type based on its contents (such as calling `JSON.parse` on it).
  signal meta_clicked(meta: Variant)

  ## Triggers when the mouse exits a meta tag.
  signal meta_hover_ended(meta: Variant)

  ## Triggers when the mouse enters a meta tag.
  signal meta_hover_started(meta: Variant)

  ## If set to something other than `TextServer.AUTOWRAP_OFF`, the text gets wrapped inside the node's bounding rectangle.
  var autowrap_mode: int

  ## Autowrap space trimming flags. See `TextServer.BREAK_TRIM_START_EDGE_SPACES` and `TextServer.BREAK_TRIM_END_EDGE_SPACES` for more info.
  var autowrap_trim_flags: int

  ## If `true`, the label uses BBCode formatting.
  var bbcode_enabled: bool

  ## Overrides `Control.clip_contents` on `RichTextLabel`. Defaults to `true`.
  var clip_contents: bool

  ## If `true`, a right-click displays the context menu.
  var context_menu_enabled: bool

  ## The currently installed custom effects. This is an array of `RichTextEffect`s.
  var custom_effects: Array

  ## If `true`, the selected text will be deselected when focus is lost.
  var deselect_on_focus_loss_enabled: bool

  ## If `true`, allow drag and drop of selected text.
  var drag_and_drop_selection_enabled: bool

  ## If `true`, the label's minimum size will be automatically updated to fit its content, matching the behavior of `Label`.
  var fit_content: bool

  ## Overrides `Control.focus_mode` on `RichTextLabel`. Defaults to `3`.
  var focus_mode: int

  ## If `true`, the label underlines hint tags such as [code skip-lint][hint=description]{text}[/hint][/code].
  var hint_underlined: bool

  ## Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
  var horizontal_alignment: int

  ## Line fill alignment rules.
  var justification_flags: int

  ## Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## The maximum font size used when `resize_font_to_fit` is enabled. If `minimum_font_size` is greater than `maximum_font_size`, the minimum font size takes precedence.
  var maximum_font_size: int

  ## If `true`, the label underlines meta tags such as [code skip-lint]`url`{text}[/url][/code]. These tags can call a function when clicked if `meta_clicked` is connected to a function.
  var meta_underlined: bool

  ## The minimum font size used when `resize_font_to_fit` is enabled. Also determines the minimum vertical size of this `RichTextLabel`, potentially used by a parent `Container`. If `minimum_font_size` is greater than `maximum_font_size`, the minimum font size takes precedence.
  var minimum_font_size: int

  ## The delay after which the loading progress bar is displayed, in milliseconds. Set to `-1` to disable the progress bar entirely.
  var progress_bar_delay: int

  ## If `true`, the text size will automatically shrink or grow to fit within the node's bounding rectangle. It will pick the largest font size between `minimum_font_size` and `maximum_font_size` that doesn't cause the text to be truncated.
  var resize_font_to_fit: bool

  ## The set of locations BBCode is allowed to load resource files from.
  var resource_access_flags: int

  ## If `true`, the scrollbar is visible. Setting this to `false` does not block scrolling completely. See `scroll_to_line`.
  var scroll_active: bool

  ## If `true`, the window scrolls down to display new content automatically.
  var scroll_following: bool

  ## If `true`, the window scrolls to display the last visible line when `visible_characters` or `visible_ratio` is changed.
  var scroll_following_visible_characters: bool

  ## If `true`, the label allows text selection.
  var selection_enabled: bool

  ## If `true`, shortcut keys for context menu items are enabled, even if the context menu is disabled.
  var shortcut_keys_enabled: bool

  ## Set BiDi algorithm override for the structured text.
  var structured_text_bidi_override: int

  ## Set additional options for BiDi override.
  var structured_text_bidi_override_options: Array

  ## The number of spaces associated with a single tab length. Does not affect `\t` in text tags, only indent tags.
  var tab_size: int

  ## Aligns text to the given tab-stops.
  var tab_stops: PackedFloat32Array

  ## The label's text in BBCode format. Is not representative of manual modifications to the internal tag stack. Erases changes made by other methods when edited.
  var text: String

  ## Base text writing direction.
  var text_direction: int

  ## If `true`, text processing is done in a background thread.
  var threaded: bool

  ## Controls the text's vertical alignment. Supports top, center, bottom, and fill.
  var vertical_alignment: int

  ## The number of characters to display. If set to `-1`, all characters are displayed. This can be useful when animating the text appearing in a dialog box.
  var visible_characters: int

  ## The clipping behavior when `visible_characters` or `visible_ratio` is set.
  var visible_characters_behavior: int

  ## The fraction of characters to display, relative to the total number of characters (see `get_total_character_count`). If set to `1.0`, all characters are displayed. If set to `0.5`, only half of the characters are displayed. This can be useful when animating the text appearing in a dialog box.
  var visible_ratio: float

  ## Each list item has a number marker.
  const LIST_NUMBERS = 0

  ## Each list item has a letter marker.
  const LIST_LETTERS = 1

  ## Each list item has a Roman numeral marker.
  const LIST_ROMAN = 2

  ## Each list item has a filled circle marker.
  const LIST_DOTS = 3

  ## Copies the selected text.
  const MENU_COPY = 0

  ## Selects the whole `RichTextLabel` text.
  const MENU_SELECT_ALL = 1

  ## Represents the size of the `MenuItems` enum.
  const MENU_MAX = 2

  ## The meta tag does not display an underline, even if `meta_underlined` is `true`.
  const META_UNDERLINE_NEVER = 0

  ## If `meta_underlined` is `true`, the meta tag always displays an underline.
  const META_UNDERLINE_ALWAYS = 1

  ## If `meta_underlined` is `true`, the meta tag displays an underline when hovered by the mouse cursor.
  const META_UNDERLINE_ON_HOVER = 2

  ## If this bit is set, `update_image` changes image texture.
  const UPDATE_TEXTURE = 1

  ## If this bit is set, `update_image` changes image size.
  const UPDATE_SIZE = 2

  ## If this bit is set, `update_image` changes image color.
  const UPDATE_COLOR = 4

  ## If this bit is set, `update_image` changes image inline alignment.
  const UPDATE_ALIGNMENT = 8

  ## If this bit is set, `update_image` changes image texture region.
  const UPDATE_REGION = 16

  ## If this bit is set, `update_image` changes image padding.
  const UPDATE_PAD = 32

  ## If this bit is set, `update_image` changes image tooltip.
  const UPDATE_TOOLTIP = 64

  ## If this bit is set, `update_image` changes the units used to calculate image size.
  const UPDATE_WIDTH_UNIT = 128

  ## Allows accessing files under the `Resource` path (`res://`).
  const RESOURCE_ACCESS_RESOURCES = 1

  ## Allows accessing files under the user data path (`user://`).
  const RESOURCE_ACCESS_USERDATA = 2

  ## Allows accessing files on the whole local file system.
  const RESOURCE_ACCESS_FILESYSTEM = 4

  ## Allows accessing named pipes (`pipe://`).
  const RESOURCE_ACCESS_PIPE = 8

  ## Allows accessing files on network shares.
  const RESOURCE_ACCESS_NETWORK = 16

  ## Image size is given in pixels.
  const IMAGE_UNIT_PIXEL = 0

  ## Image size is given as a percentage of the `RichTextLabel`'s width.
  const IMAGE_UNIT_PERCENT = 1

  ## Image size is given as a multiplier of the surrounding font size.
  const IMAGE_UNIT_EM = 2
