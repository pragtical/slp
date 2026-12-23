## A syntax highlighter intended for code.
class CodeHighlighter extends SyntaxHighlighter:

  ## Adds a color region (such as for comments or strings) from `start_key` to `end_key`. Both keys should be symbols, and `start_key` must not be shared with other delimiters.
  func add_color_region(start_key: String, end_key: String, color: Color, line_only: bool = false) -> void: pass

  ## Sets the color for a keyword.
  func add_keyword_color(keyword: String, color: Color) -> void: pass

  ## Sets the color for a member keyword.
  func add_member_keyword_color(member_keyword: String, color: Color) -> void: pass

  ## Removes all color regions.
  func clear_color_regions() -> void: pass

  ## Removes all keywords.
  func clear_keyword_colors() -> void: pass

  ## Removes all member keywords.
  func clear_member_keyword_colors() -> void: pass

  ## Returns the color for a keyword.
  func get_keyword_color(keyword: String) -> Color: pass

  ## Returns the color for a member keyword.
  func get_member_keyword_color(member_keyword: String) -> Color: pass

  ## Returns `true` if the start key exists, else `false`.
  func has_color_region(start_key: String) -> bool: pass

  ## Returns `true` if the keyword exists, else `false`.
  func has_keyword_color(keyword: String) -> bool: pass

  ## Returns `true` if the member keyword exists, else `false`.
  func has_member_keyword_color(member_keyword: String) -> bool: pass

  ## Removes the color region that uses that start key.
  func remove_color_region(start_key: String) -> void: pass

  ## Removes the keyword.
  func remove_keyword_color(keyword: String) -> void: pass

  ## Removes the member keyword.
  func remove_member_keyword_color(member_keyword: String) -> void: pass

  ## Sets the color regions. All existing regions will be removed. The `Dictionary` key is the region start and end key, separated by a space. The value is the region color.
  var color_regions: Dictionary

  ## Sets color for functions. A function is a non-keyword string followed by a '('.
  var function_color: Color

  ## Sets the keyword colors. All existing keywords will be removed. The `Dictionary` key is the keyword. The value is the keyword color.
  var keyword_colors: Dictionary

  ## Sets the member keyword colors. All existing member keyword will be removed. The `Dictionary` key is the member keyword. The value is the member keyword color.
  var member_keyword_colors: Dictionary

  ## Sets color for member variables. A member variable is non-keyword, non-function string proceeded with a '.'.
  var member_variable_color: Color

  ## Sets the color for numbers.
  var number_color: Color

  ## Sets the color for symbols.
  var symbol_color: Color
