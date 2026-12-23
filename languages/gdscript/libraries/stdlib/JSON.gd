## Helper class for creating and parsing JSON data.
class JSON extends Resource:

  ## Converts a native engine type to a JSON-compliant value.
  static func from_native(variant: Variant, full_objects: bool = false) -> Variant: pass

  ## Returns `0` if the last call to `parse` was successful, or the line number where the parse failed.
  func get_error_line() -> int: pass

  ## Returns an empty string if the last call to `parse` was successful, or the error message if it failed.
  func get_error_message() -> String: pass

  ## Return the text parsed by `parse` (requires passing `keep_text` to `parse`).
  func get_parsed_text() -> String: pass

  ## Attempts to parse the `json_text` provided.
  func parse(json_text: String, keep_text: bool = false) -> int: pass

  ## Attempts to parse the `json_string` provided and returns the parsed data. Returns `null` if parse failed.
  static func parse_string(json_string: String) -> Variant: pass

  ## Converts a `Variant` var to JSON text and returns the result. Useful for serializing data to store or send over the network.
  static func stringify(data: Variant, indent: String = "", sort_keys: bool = true, full_precision: bool = false) -> String: pass

  ## Converts a JSON-compliant value that was created with `from_native` back to native engine types.
  static func to_native(json: Variant, allow_objects: bool = false) -> Variant: pass

  ## Contains the parsed JSON data in `Variant` form.
  var data: Variant
