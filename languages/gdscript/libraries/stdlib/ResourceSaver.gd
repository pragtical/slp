## A singleton for saving `Resource`s to the filesystem.
class ResourceSaver extends Object:

  ## Registers a new `ResourceFormatSaver`. The ResourceSaver will use the ResourceFormatSaver as described in `save`.
  func add_resource_format_saver(format_saver: ResourceFormatSaver, at_front: bool = false) -> void: pass

  ## Returns the list of extensions available for saving a resource of a given type.
  func get_recognized_extensions(type: Resource) -> PackedStringArray: pass

  ## Returns the resource ID for the given path. If `generate` is `true`, a new resource ID will be generated if one for the path is not found. If `generate` is `false` and the path is not found, `ResourceUID.INVALID_ID` is returned.
  func get_resource_id_for_path(path: String, generate: bool = false) -> int: pass

  ## Unregisters the given `ResourceFormatSaver`.
  func remove_resource_format_saver(format_saver: ResourceFormatSaver) -> void: pass

  ## Saves a resource to disk to the given path, using a `ResourceFormatSaver` that recognizes the resource object. If `path` is empty, `ResourceSaver` will try to use `Resource.resource_path`.
  func save(resource: Resource, path: String = "", flags: int = 0) -> int: pass

  ## Sets the UID of the given `resource` path to `uid`. You can generate a new UID using `ResourceUID.create_id`.
  func set_uid(resource: String, uid: int) -> int: pass

  ## No resource saving option.
  const FLAG_NONE = 0

  ## Save the resource with a path relative to the scene which uses it.
  const FLAG_RELATIVE_PATHS = 1

  ## Bundles external resources.
  const FLAG_BUNDLE_RESOURCES = 2

  ## Changes the `Resource.resource_path` of the saved resource to match its new location.
  const FLAG_CHANGE_PATH = 4

  ## Do not save editor-specific metadata (identified by their `__editor` prefix).
  const FLAG_OMIT_EDITOR_PROPERTIES = 8

  ## Save as big endian (see `FileAccess.big_endian`).
  const FLAG_SAVE_BIG_ENDIAN = 16

  ## Compress the resource on save using `FileAccess.COMPRESSION_ZSTD`. Only available for binary resource types.
  const FLAG_COMPRESS = 32

  ## Take over the paths of the saved subresources (see `Resource.take_over_path`).
  const FLAG_REPLACE_SUBRESOURCE_PATHS = 64
