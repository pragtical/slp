## Internal database of built in shader include files.
class ShaderIncludeDB extends Object:

  ## Returns the code for the built-in shader fragment. You can also access this in your shader code through `#include "filename"`.
  static func get_built_in_include_file(filename: String) -> String: pass

  ## Returns `true` if an include file with this name exists.
  static func has_built_in_include_file(filename: String) -> bool: pass

  ## Returns a list of built-in include files that are currently registered.
  static func list_built_in_include_files() -> PackedStringArray: pass
