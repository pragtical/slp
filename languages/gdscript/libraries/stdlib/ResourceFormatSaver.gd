## Saves a specific resource type to a file.
class ResourceFormatSaver extends RefCounted:

  ## Returns the list of extensions available for saving the resource object, provided it is recognized (see `_recognize`).
  func _get_recognized_extensions(resource: Resource) -> PackedStringArray: pass

  ## Returns whether the given resource object can be saved by this saver.
  func _recognize(resource: Resource) -> bool: pass

  ## Returns `true` if this saver handles a given save path and `false` otherwise.
  func _recognize_path(resource: Resource, path: String) -> bool: pass

  ## Saves the given resource object to a file at the target `path`. `flags` is a bitmask composed with `ResourceSaver.SaverFlags` constants.
  func _save(resource: Resource, path: String, flags: int) -> int: pass

  ## Sets a new UID for the resource at the given `path`. Returns `OK` on success, or an `Error` constant in case of failure.
  func _set_uid(path: String, uid: int) -> int: pass
