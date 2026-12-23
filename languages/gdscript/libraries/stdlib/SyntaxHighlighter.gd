## Base class for syntax highlighters. Provides syntax highlighting data to a `TextEdit`.
class SyntaxHighlighter extends Resource:

  ## Virtual method which can be overridden to clear any local caches.
  func _clear_highlighting_cache() -> void: pass

  ## Virtual method which can be overridden to return syntax highlighting data.
  func _get_line_syntax_highlighting(line: int) -> Dictionary: pass

  ## Virtual method which can be overridden to update any local caches.
  func _update_cache() -> void: pass

  ## Clears all cached syntax highlighting data.
  func clear_highlighting_cache() -> void: pass

  ## Returns the syntax highlighting data for the line at index `line`. If the line is not cached, calls `_get_line_syntax_highlighting` first to calculate the data.
  func get_line_syntax_highlighting(line: int) -> Dictionary: pass

  ## Returns the associated `TextEdit` node.
  func get_text_edit() -> TextEdit: pass

  ## Clears then updates the `SyntaxHighlighter` caches. Override `_update_cache` for a callback.
  func update_cache() -> void: pass
