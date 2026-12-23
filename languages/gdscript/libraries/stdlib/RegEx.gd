## Class for searching text for patterns using regular expressions.
class RegEx extends RefCounted:

  ## This method resets the state of the object, as if it was freshly created. Namely, it unassigns the regular expression of this object.
  func clear() -> void: pass

  ## Compiles and assign the search pattern to use. Returns `OK` if the compilation is successful. If compilation fails, returns `FAILED` and when `show_error` is `true`, details are printed to standard output.
  func compile(pattern: String, show_error: bool = true) -> int: pass

  ## Creates and compiles a new `RegEx` object. See also `compile`.
  static func create_from_string(pattern: String, show_error: bool = true) -> RegEx: pass

  ## Returns the number of capturing groups in compiled pattern.
  func get_group_count() -> int: pass

  ## Returns an array of names of named capturing groups in the compiled pattern. They are ordered by appearance.
  func get_names() -> PackedStringArray: pass

  ## Returns the original search pattern that was compiled.
  func get_pattern() -> String: pass

  ## Returns whether this object has a valid search pattern assigned.
  func is_valid() -> bool: pass

  ## Searches the text for the compiled pattern. Returns a `RegExMatch` container of the first matching result if found, otherwise `null`.
  func search(subject: String, offset: int = 0, end: int = -1) -> RegExMatch: pass

  ## Searches the text for the compiled pattern. Returns an array of `RegExMatch` containers for each non-overlapping result. If no results were found, an empty array is returned instead.
  func search_all(subject: String, offset: int = 0, end: int = -1) -> RegExMatch[]: pass

  ## Searches the text for the compiled pattern and replaces it with the specified string. Escapes and backreferences such as `$1` and `$name` are expanded and resolved. By default, only the first instance is replaced, but it can be changed for all instances (global replacement).
  func sub(subject: String, replacement: String, all: bool = false, offset: int = 0, end: int = -1) -> String: pass
