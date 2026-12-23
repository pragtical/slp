## Contains the results of a `RegEx` search.
class RegExMatch extends RefCounted:

  ## Returns the end position of the match within the source string. The end position of capturing groups can be retrieved by providing its group number as an integer or its string name (if it's a named group). The default value of 0 refers to the whole pattern.
  func get_end(name: Variant = 0) -> int: pass

  ## Returns the number of capturing groups.
  func get_group_count() -> int: pass

  ## Returns the starting position of the match within the source string. The starting position of capturing groups can be retrieved by providing its group number as an integer or its string name (if it's a named group). The default value of 0 refers to the whole pattern.
  func get_start(name: Variant = 0) -> int: pass

  ## Returns the substring of the match from the source string. Capturing groups can be retrieved by providing its group number as an integer or its string name (if it's a named group). The default value of 0 refers to the whole pattern.
  func get_string(name: Variant = 0) -> String: pass

  ## A dictionary of named groups and its corresponding group number. Only groups that were matched are included. If multiple groups have the same name, that name would refer to the first matching one.
  var names: Dictionary

  ## An `Array` of the match and its capturing groups.
  var strings: PackedStringArray

  ## The source string used with the search pattern to find this matching result.
  var subject: String
