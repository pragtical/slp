## A multiline text editor designed for editing code.
class CodeEdit extends TextEdit:

  ## Override this method to define how the selected entry should be inserted. If `replace` is `true`, any existing text should be replaced.
  func _confirm_code_completion(replace: bool) -> void: pass

  ## Override this method to define what items in `candidates` should be displayed.
  func _filter_code_completion_candidates(candidates: Dictionary[]) -> Dictionary[]: pass

  ## Override this method to define what happens when the user requests code completion. If `force` is `true`, any checks should be bypassed.
  func _request_code_completion(force: bool) -> void: pass

  ## Adds a brace pair.
  func add_auto_brace_completion_pair(start_key: String, end_key: String) -> void: pass

  ## Submits an item to the queue of potential candidates for the autocomplete menu. Call `update_code_completion_options` to update the list.
  func add_code_completion_option(type: int, display_text: String, insert_text: String, text_color: Color = Color(1, 1, 1, 1), icon: Resource = null, value: Variant = null, location: int = 1024) -> void: pass

  ## Adds a comment delimiter from `start_key` to `end_key`. Both keys should be symbols, and `start_key` must not be shared with other delimiters.
  func add_comment_delimiter(start_key: String, end_key: String, line_only: bool = false) -> void: pass

  ## Defines a string delimiter from `start_key` to `end_key`. Both keys should be symbols, and `start_key` must not be shared with other delimiters.
  func add_string_delimiter(start_key: String, end_key: String, line_only: bool = false) -> void: pass

  ## Returns `true` if the given line is foldable. A line is foldable if it is the start of a valid code region (see `get_code_region_start_tag`), if it is the start of a comment or string block, or if the next non-empty line is more indented (see `TextEdit.get_indent_level`).
  func can_fold_line(line: int) -> bool: pass

  ## Cancels the autocomplete menu.
  func cancel_code_completion() -> void: pass

  ## Clears all bookmarked lines.
  func clear_bookmarked_lines() -> void: pass

  ## Clears all breakpointed lines.
  func clear_breakpointed_lines() -> void: pass

  ## Removes all comment delimiters.
  func clear_comment_delimiters() -> void: pass

  ## Clears all executed lines.
  func clear_executing_lines() -> void: pass

  ## Removes all string delimiters.
  func clear_string_delimiters() -> void: pass

  ## Inserts the selected entry into the text. If `replace` is `true`, any existing text is replaced rather than merged.
  func confirm_code_completion(replace: bool = false) -> void: pass

  ## Converts the indents of lines between `from_line` and `to_line` to tabs or spaces as set by `indent_use_spaces`.
  func convert_indent(from_line: int = -1, to_line: int = -1) -> void: pass

  ## Creates a new code region with the selection. At least one single line comment delimiter have to be defined (see `add_comment_delimiter`).
  func create_code_region() -> void: pass

  ## Deletes all lines that are selected or have a caret on them.
  func delete_lines() -> void: pass

  ## If there is no selection, indentation is inserted at the caret. Otherwise, the selected lines are indented like `indent_lines`. Equivalent to the [member ProjectSettings.input/ui_text_indent] action. The indentation characters used depend on `indent_use_spaces` and `indent_size`.
  func do_indent() -> void: pass

  ## Duplicates all lines currently selected with any caret. Duplicates the entire line beneath the current one no matter where the caret is within the line.
  func duplicate_lines() -> void: pass

  ## Duplicates all selected text and duplicates all lines with a caret on them.
  func duplicate_selection() -> void: pass

  ## Folds all lines that are possible to be folded (see `can_fold_line`).
  func fold_all_lines() -> void: pass

  ## Folds the given line, if possible (see `can_fold_line`).
  func fold_line(line: int) -> void: pass

  ## Gets the matching auto brace close key for `open_key`.
  func get_auto_brace_completion_close_key(open_key: String) -> String: pass

  ## Gets all bookmarked lines.
  func get_bookmarked_lines() -> PackedInt32Array: pass

  ## Gets all breakpointed lines.
  func get_breakpointed_lines() -> PackedInt32Array: pass

  ## Gets the completion option at `index`. The return `Dictionary` has the following key-values:
  func get_code_completion_option(index: int) -> Dictionary: pass

  ## Gets all completion options, see `get_code_completion_option` for return content.
  func get_code_completion_options() -> Dictionary[]: pass

  ## Gets the index of the current selected completion option.
  func get_code_completion_selected_index() -> int: pass

  ## Returns the code region end tag (without comment delimiter).
  func get_code_region_end_tag() -> String: pass

  ## Returns the code region start tag (without comment delimiter).
  func get_code_region_start_tag() -> String: pass

  ## Gets the end key for a string or comment region index.
  func get_delimiter_end_key(delimiter_index: int) -> String: pass

  ## If `line` `column` is in a string or comment, returns the end position of the region. If not or no end could be found, both `Vector2` values will be `-1`.
  func get_delimiter_end_position(line: int, column: int) -> Vector2: pass

  ## Gets the start key for a string or comment region index.
  func get_delimiter_start_key(delimiter_index: int) -> String: pass

  ## If `line` `column` is in a string or comment, returns the start position of the region. If not or no start could be found, both `Vector2` values will be `-1`.
  func get_delimiter_start_position(line: int, column: int) -> Vector2: pass

  ## Gets all executing lines.
  func get_executing_lines() -> PackedInt32Array: pass

  ## Returns all lines that are currently folded.
  func get_folded_lines() -> int[]: pass

  ## Returns the full text with char `0xFFFF` at the caret location.
  func get_text_for_code_completion() -> String: pass

  ## Returns the full text with char `0xFFFF` at the cursor location.
  func get_text_for_symbol_lookup() -> String: pass

  ## Returns the full text with char `0xFFFF` at the specified location.
  func get_text_with_cursor_char(line: int, column: int) -> String: pass

  ## Returns `true` if close key `close_key` exists.
  func has_auto_brace_completion_close_key(close_key: String) -> bool: pass

  ## Returns `true` if open key `open_key` exists.
  func has_auto_brace_completion_open_key(open_key: String) -> bool: pass

  ## Returns `true` if comment `start_key` exists.
  func has_comment_delimiter(start_key: String) -> bool: pass

  ## Returns `true` if string `start_key` exists.
  func has_string_delimiter(start_key: String) -> bool: pass

  ## Indents all lines that are selected or have a caret on them. Uses spaces or a tab depending on `indent_use_spaces`. See `unindent_lines`.
  func indent_lines() -> void: pass

  ## Returns delimiter index if `line` `column` is in a comment. If `column` is not provided, will return delimiter index if the entire `line` is a comment. Otherwise `-1`.
  func is_in_comment(line: int, column: int = -1) -> int: pass

  ## Returns the delimiter index if `line` `column` is in a string. If `column` is not provided, will return the delimiter index if the entire `line` is a string. Otherwise `-1`.
  func is_in_string(line: int, column: int = -1) -> int: pass

  ## Returns `true` if the given line is bookmarked. See `set_line_as_bookmarked`.
  func is_line_bookmarked(line: int) -> bool: pass

  ## Returns `true` if the given line is breakpointed. See `set_line_as_breakpoint`.
  func is_line_breakpointed(line: int) -> bool: pass

  ## Returns `true` if the given line is a code region end. See `set_code_region_tags`.
  func is_line_code_region_end(line: int) -> bool: pass

  ## Returns `true` if the given line is a code region start. See `set_code_region_tags`.
  func is_line_code_region_start(line: int) -> bool: pass

  ## Returns `true` if the given line is marked as executing. See `set_line_as_executing`.
  func is_line_executing(line: int) -> bool: pass

  ## Returns `true` if the given line is folded. See `fold_line`.
  func is_line_folded(line: int) -> bool: pass

  ## Joins all selected lines or lines containing a caret with their next line. Whitespace in between will be removed. If the next line has content, the `line_ending` will be inserted in between.
  func join_lines(line_ending: String = " ") -> void: pass

  ## Moves all lines down that are selected or have a caret on them.
  func move_lines_down() -> void: pass

  ## Moves all lines up that are selected or have a caret on them.
  func move_lines_up() -> void: pass

  ## Removes the comment delimiter with `start_key`.
  func remove_comment_delimiter(start_key: String) -> void: pass

  ## Removes the string delimiter with `start_key`.
  func remove_string_delimiter(start_key: String) -> void: pass

  ## Emits `code_completion_requested`, if `force` is `true` will bypass all checks. Otherwise will check that the caret is in a word or in front of a prefix. Will ignore the request if all current options are of type file path, node path, or signal.
  func request_code_completion(force: bool = false) -> void: pass

  ## Sets the current selected completion option.
  func set_code_completion_selected_index(index: int) -> void: pass

  ## Sets the code hint text. Pass an empty string to clear.
  func set_code_hint(code_hint: String) -> void: pass

  ## If `true`, the code hint will draw below the main caret. If `false`, the code hint will draw above the main caret. See `set_code_hint`.
  func set_code_hint_draw_below(draw_below: bool) -> void: pass

  ## Sets the code region start and end tags (without comment delimiter).
  func set_code_region_tags(start: String = "region", end: String = "endregion") -> void: pass

  ## Sets the given line as bookmarked. If `true` and `gutters_draw_bookmarks` is `true`, draws the [theme_item bookmark] icon in the gutter for this line. See `get_bookmarked_lines` and `is_line_bookmarked`.
  func set_line_as_bookmarked(line: int, bookmarked: bool) -> void: pass

  ## Sets the given line as a breakpoint. If `true` and `gutters_draw_breakpoints_gutter` is `true`, draws the [theme_item breakpoint] icon in the gutter for this line. See `get_breakpointed_lines` and `is_line_breakpointed`.
  func set_line_as_breakpoint(line: int, breakpointed: bool) -> void: pass

  ## Sets the given line as executing. If `true` and `gutters_draw_executing_lines` is `true`, draws the [theme_item executing_line] icon in the gutter for this line. See `get_executing_lines` and `is_line_executing`.
  func set_line_as_executing(line: int, executing: bool) -> void: pass

  ## Sets the symbol emitted by `symbol_validate` as a valid lookup.
  func set_symbol_lookup_word_as_valid(valid: bool) -> void: pass

  ## Toggle the folding of the code block at the given line.
  func toggle_foldable_line(line: int) -> void: pass

  ## Toggle the folding of the code block on all lines with a caret on them.
  func toggle_foldable_lines_at_carets() -> void: pass

  ## Unfolds all lines that are folded.
  func unfold_all_lines() -> void: pass

  ## Unfolds the given line if it is folded or if it is hidden under a folded line.
  func unfold_line(line: int) -> void: pass

  ## Unindents all lines that are selected or have a caret on them. Uses spaces or a tab depending on `indent_use_spaces`. Equivalent to the [member ProjectSettings.input/ui_text_dedent] action. See `indent_lines`.
  func unindent_lines() -> void: pass

  ## Submits all completion options added with `add_code_completion_option`. Will try to force the autocomplete menu to popup, if `force` is `true`.
  func update_code_completion_options(force: bool) -> void: pass

  ## Emitted when a breakpoint is added or removed from a line. If the line is removed via backspace, a signal is emitted at the old line.
  signal breakpoint_toggled(line: int)

  ## Emitted when the user requests code completion. This signal will not be sent if `_request_code_completion` is overridden or `code_completion_enabled` is `false`.
  signal code_completion_requested()

  ## Emitted when the user hovers over a symbol. Unlike `Control.mouse_entered`, this signal is not emitted immediately, but when the cursor is over the symbol for [member ProjectSettings.gui/timers/tooltip_delay_sec] seconds.
  signal symbol_hovered(symbol: String, line: int, column: int)

  ## Emitted when the user has clicked on a valid symbol.
  signal symbol_lookup(symbol: String, line: int, column: int)

  ## Emitted when the user hovers over a symbol. The symbol should be validated and responded to, by calling `set_symbol_lookup_word_as_valid`.
  signal symbol_validate(symbol: String)

  ## If `true`, uses `auto_brace_completion_pairs` to automatically insert the closing brace when the opening brace is inserted by typing or autocompletion. Also automatically removes the closing brace when using backspace on the opening brace.
  var auto_brace_completion_enabled: bool

  ## If `true`, highlights brace pairs when the caret is on either one, using `auto_brace_completion_pairs`. If matching, the pairs will be underlined. If a brace is unmatched, it is colored with [theme_item brace_mismatch_color].
  var auto_brace_completion_highlight_matching: bool

  ## Sets the brace pairs to be autocompleted. For each entry in the dictionary, the key is the opening brace and the value is the closing brace that matches it. A brace is a `String` made of symbols. See `auto_brace_completion_enabled` and `auto_brace_completion_highlight_matching`.
  var auto_brace_completion_pairs: Dictionary

  ## If `true`, the [member ProjectSettings.input/ui_text_completion_query] action requests code completion. To handle it, see `_request_code_completion` or `code_completion_requested`.
  var code_completion_enabled: bool

  ## Sets prefixes that will trigger code completion.
  var code_completion_prefixes: String[]

  ## Sets the comment delimiters. All existing comment delimiters will be removed.
  var delimiter_comments: String[]

  ## Sets the string delimiters. All existing string delimiters will be removed.
  var delimiter_strings: String[]

  ## If `true`, bookmarks are drawn in the gutter. This gutter is shared with breakpoints and executing lines. See `set_line_as_bookmarked`.
  var gutters_draw_bookmarks: bool

  ## If `true`, breakpoints are drawn in the gutter. This gutter is shared with bookmarks and executing lines. Clicking the gutter will toggle the breakpoint for the line, see `set_line_as_breakpoint`.
  var gutters_draw_breakpoints_gutter: bool

  ## If `true`, executing lines are marked in the gutter. This gutter is shared with breakpoints and bookmarks. See `set_line_as_executing`.
  var gutters_draw_executing_lines: bool

  ## If `true`, the fold gutter is drawn. In this gutter, the [theme_item can_fold_code_region] icon is drawn for each foldable line (see `can_fold_line`) and the [theme_item folded_code_region] icon is drawn for each folded line (see `is_line_folded`). These icons can be clicked to toggle the fold state, see `toggle_foldable_line`. `line_folding` must be `true` to show icons.
  var gutters_draw_fold_gutter: bool

  ## If `true`, the line number gutter is drawn. Line numbers start at `1` and are incremented for each line of text. Clicking and dragging in the line number gutter will select entire lines of text.
  var gutters_draw_line_numbers: bool

  ## The minimum width in digits reserved for the line number gutter.
  var gutters_line_numbers_min_digits: int

  ## If `true`, line numbers drawn in the gutter are zero padded based on the total line count. Requires `gutters_draw_line_numbers` to be set to `true`.
  var gutters_zero_pad_line_numbers: bool

  ## If `true`, an extra indent is automatically inserted when a new line is added and a prefix in `indent_automatic_prefixes` is found. If a brace pair opening key is found, the matching closing brace will be moved to another new line (see `auto_brace_completion_pairs`).
  var indent_automatic: bool

  ## Prefixes to trigger an automatic indent. Used when `indent_automatic` is set to `true`.
  var indent_automatic_prefixes: String[]

  ## Size of the tabulation indent (one `kbd`Tab[/kbd] press) in characters. If `indent_use_spaces` is enabled the number of spaces to use.
  var indent_size: int

  ## Use spaces instead of tabs for indentation.
  var indent_use_spaces: bool

  ## Overrides `Control.layout_direction` on `CodeEdit`. Defaults to `2`.
  var layout_direction: int

  ## If `true`, lines can be folded. Otherwise, line folding methods like `fold_line` will not work and `can_fold_line` will always return `false`. See `gutters_draw_fold_gutter`.
  var line_folding: bool

  ## Draws vertical lines at the provided columns. The first entry is considered a main hard guideline and is drawn more prominently.
  var line_length_guidelines: int[]

  ## Set when a validated word from `symbol_validate` is clicked, the `symbol_lookup` should be emitted.
  var symbol_lookup_on_click: bool

  ## If `true`, the `symbol_hovered` signal is emitted when hovering over a word.
  var symbol_tooltip_on_hover: bool

  ## Overrides `TextEdit.text_direction` on `CodeEdit`. Defaults to `1`.
  var text_direction: int

  ## Marks the option as a class.
  const KIND_CLASS = 0

  ## Marks the option as a function.
  const KIND_FUNCTION = 1

  ## Marks the option as a Godot signal.
  const KIND_SIGNAL = 2

  ## Marks the option as a variable.
  const KIND_VARIABLE = 3

  ## Marks the option as a member.
  const KIND_MEMBER = 4

  ## Marks the option as an enum entry.
  const KIND_ENUM = 5

  ## Marks the option as a constant.
  const KIND_CONSTANT = 6

  ## Marks the option as a Godot node path.
  const KIND_NODE_PATH = 7

  ## Marks the option as a file path.
  const KIND_FILE_PATH = 8

  ## Marks the option as unclassified or plain text.
  const KIND_PLAIN_TEXT = 9

  ## Marks the option as a keyword.
  const KIND_KEYWORD = 10

  ## The option is local to the location of the code completion query - e.g. a local variable. Subsequent value of location represent options from the outer class, the exact value represent how far they are (in terms of inner classes).
  const LOCATION_LOCAL = 0

  ## The option is from the containing class or a parent class, relative to the location of the code completion query. Perform a bitwise OR with the class depth (e.g. `0` for the local class, `1` for the parent, `2` for the grandparent, etc.) to store the depth of an option in the class or a parent class.
  const LOCATION_PARENT_MASK = 256

  ## The option is from user code which is not local and not in a derived class (e.g. Autoload Singletons).
  const LOCATION_OTHER_USER_CODE = 512

  ## The option is from other engine code, not covered by the other enum constants - e.g. built-in classes.
  const LOCATION_OTHER = 1024
