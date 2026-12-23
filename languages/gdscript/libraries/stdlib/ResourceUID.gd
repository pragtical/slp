## A singleton that manages the unique identifiers of all resources within a project.
class ResourceUID extends Object:

  ## Adds a new UID value which is mapped to the given resource path.
  func add_id(id: int, path: String) -> void: pass

  ## Generates a random resource UID which is guaranteed to be unique within the list of currently loaded UIDs.
  func create_id() -> int: pass

  ## Like `create_id`, but the UID is seeded with the provided `path` and project name. UIDs generated for that path will be always the same within the current project.
  func create_id_for_path(path: String) -> int: pass

  ## Returns a path, converting `path_or_uid` if necessary. Fails and returns an empty string if an invalid UID is provided.
  static func ensure_path(path_or_uid: String) -> String: pass

  ## Returns the path that the given UID value refers to.
  func get_id_path(id: int) -> String: pass

  ## Returns whether the given UID value is known to the cache.
  func has_id(id: int) -> bool: pass

  ## Converts the given UID to a `uid://` string value.
  func id_to_text(id: int) -> String: pass

  ## Converts the provided resource `path` to a UID. Returns the unchanged path if it has no associated UID.
  static func path_to_uid(path: String) -> String: pass

  ## Removes a loaded UID value from the cache.
  func remove_id(id: int) -> void: pass

  ## Updates the resource path of an existing UID.
  func set_id(id: int, path: String) -> void: pass

  ## Extracts the UID value from the given `uid://` string.
  func text_to_id(text_id: String) -> int: pass

  ## Converts the provided `uid` to a path. Prints an error if the UID is invalid.
  static func uid_to_path(uid: String) -> String: pass

  ## The value to use for an invalid UID, for example if the resource could not be loaded.
  const INVALID_ID = -1
