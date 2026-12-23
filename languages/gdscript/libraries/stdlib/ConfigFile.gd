## Helper class to handle INI-style files.
class ConfigFile extends RefCounted:

  ## Removes the entire contents of the config.
  func clear() -> void: pass

  ## Obtain the text version of this config file (the same text that would be written to a file).
  func encode_to_text() -> String: pass

  ## Deletes the specified section along with all the key-value pairs inside. Raises an error if the section does not exist.
  func erase_section(section: String) -> void: pass

  ## Deletes the specified key in a section. Raises an error if either the section or the key do not exist.
  func erase_section_key(section: String, key: String) -> void: pass

  ## Returns an array of all defined key identifiers in the specified section. Raises an error and returns an empty array if the section does not exist.
  func get_section_keys(section: String) -> PackedStringArray: pass

  ## Returns an array of all defined section identifiers.
  func get_sections() -> PackedStringArray: pass

  ## Returns the current value for the specified section and key. If either the section or the key do not exist, the method returns the fallback `default` value. If `default` is not specified or set to `null`, an error is also raised.
  func get_value(section: String, key: String, default: Variant = null) -> Variant: pass

  ## Returns `true` if the specified section exists.
  func has_section(section: String) -> bool: pass

  ## Returns `true` if the specified section-key pair exists.
  func has_section_key(section: String, key: String) -> bool: pass

  ## Loads the config file specified as a parameter. The file's contents are parsed and loaded in the `ConfigFile` object which the method was called on.
  func load(path: String) -> int: pass

  ## Loads the encrypted config file specified as a parameter, using the provided `key` to decrypt it. The file's contents are parsed and loaded in the `ConfigFile` object which the method was called on.
  func load_encrypted(path: String, key: PackedByteArray) -> int: pass

  ## Loads the encrypted config file specified as a parameter, using the provided `password` to decrypt it. The file's contents are parsed and loaded in the `ConfigFile` object which the method was called on.
  func load_encrypted_pass(path: String, password: String) -> int: pass

  ## Parses the passed string as the contents of a config file. The string is parsed and loaded in the ConfigFile object which the method was called on.
  func parse(data: String) -> int: pass

  ## Saves the contents of the `ConfigFile` object to the file specified as a parameter. The output file uses an INI-style structure.
  func save(path: String) -> int: pass

  ## Saves the contents of the `ConfigFile` object to the AES-256 encrypted file specified as a parameter, using the provided `key` to encrypt it. The output file uses an INI-style structure.
  func save_encrypted(path: String, key: PackedByteArray) -> int: pass

  ## Saves the contents of the `ConfigFile` object to the AES-256 encrypted file specified as a parameter, using the provided `password` to encrypt it. The output file uses an INI-style structure.
  func save_encrypted_pass(path: String, password: String) -> int: pass

  ## Assigns a value to the specified key of the specified section. If either the section or the key do not exist, they are created. Passing a `null` value deletes the specified key if it exists, and deletes the section if it ends up empty once the key has been removed.
  func set_value(section: String, key: String, value: Variant) -> void: pass
