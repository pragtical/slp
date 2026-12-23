## Base class for serializable objects.
class Resource extends RefCounted:

  ## Override this method to return a custom `RID` when `get_rid` is called.
  func _get_rid() -> RID: pass

  ## For resources that store state in non-exported properties, such as via `Object._validate_property` or `Object._get_property_list`, this method must be implemented to clear them.
  func _reset_state() -> void: pass

  ## Override this method to execute additional logic after `set_path_cache` is called on this object.
  func _set_path_cache(path: String) -> void: pass

  ## Override this method to customize the newly duplicated resource created from `PackedScene.instantiate`, if the original's `resource_local_to_scene` is set to `true`.
  func _setup_local_to_scene() -> void: pass

  ## Copies the data from `resource` into this resource. Both resources must share the same class.
  func copy_from_resource(resource: Resource) -> int: pass

  ## Duplicates this resource, returning a new resource with its `export`ed or `PROPERTY_USAGE_STORAGE` properties copied from the original.
  func duplicate(deep: bool = false) -> Resource: pass

  ## Duplicates this resource, deeply, like `duplicate` when passing `true`, with extra control over how subresources are handled.
  func duplicate_deep(deep_subresources_mode: int = 1) -> Resource: pass

  ## Emits the `changed` signal. This method is called automatically for some built-in resources.
  func emit_changed() -> void: pass

  ## Generates a unique identifier for a resource to be contained inside a `PackedScene`, based on the current date, time, and a random value. The returned string is only composed of letters (`a` to `y`) and numbers (`0` to `8`). See also `resource_scene_unique_id`.
  static func generate_scene_unique_id() -> String: pass

  ## From the internal cache for scene-unique IDs, returns the ID of this resource for the scene at `path`. If there is no entry, an empty string is returned. Useful to keep scene-unique IDs the same when implementing a VCS-friendly custom resource format by extending `ResourceFormatLoader` and `ResourceFormatSaver`.
  func get_id_for_path(path: String) -> String: pass

  ## If `resource_local_to_scene` is set to `true` and the resource has been loaded from a `PackedScene` instantiation, returns the root `Node` of the scene where this resource is used. Otherwise, returns `null`.
  func get_local_scene() -> Node: pass

  ## Returns the `RID` of this resource (or an empty RID). Many resources (such as `Texture2D`, `Mesh`, and so on) are high-level abstractions of resources stored in a specialized server (`DisplayServer`, `RenderingServer`, etc.), so this function will return the original `RID`.
  func get_rid() -> RID: pass

  ## Returns `true` if the resource is saved on disk as a part of another resource's file.
  func is_built_in() -> bool: pass

  ## Makes the resource clear its non-exported properties. See also `_reset_state`. Useful when implementing a custom resource format by extending `ResourceFormatLoader` and `ResourceFormatSaver`.
  func reset_state() -> void: pass

  ## In the internal cache for scene-unique IDs, sets the ID of this resource to `id` for the scene at `path`. If `id` is empty, the cache entry for `path` is cleared. Useful to keep scene-unique IDs the same when implementing a VCS-friendly custom resource format by extending `ResourceFormatLoader` and `ResourceFormatSaver`.
  func set_id_for_path(path: String, id: String) -> void: pass

  ## Sets the resource's path to `path` without involving the resource cache. Useful for handling `ResourceFormatLoader.CacheMode` values when implementing a custom resource format by extending `ResourceFormatLoader` and `ResourceFormatSaver`.
  func set_path_cache(path: String) -> void: pass

  ## Calls `_setup_local_to_scene`. If `resource_local_to_scene` is set to `true`, this method is automatically called from `PackedScene.instantiate` by the newly duplicated resource within the scene instance.
  func setup_local_to_scene() -> void: pass

  ## Sets the `resource_path` to `path`, potentially overriding an existing cache entry for this path. Further attempts to load an overridden resource by path will instead return this resource.
  func take_over_path(path: String) -> void: pass

  ## Emitted when the resource changes, usually when one of its properties is modified. See also `emit_changed`.
  signal changed()

  ## Emitted by a newly duplicated resource with `resource_local_to_scene` set to `true`.
  signal setup_local_to_scene_requested()

  ## If `true`, the resource is duplicated for each instance of all scenes using it. At run-time, the resource can be modified in one scene without affecting other instances (see `PackedScene.instantiate`).
  var resource_local_to_scene: bool

  ## An optional name for this resource. When defined, its value is displayed to represent the resource in the Inspector dock. For built-in scripts, the name is displayed as part of the tab name in the script editor.
  var resource_name: String

  ## The unique path to this resource. If it has been saved to disk, the value will be its filepath. If the resource is exclusively contained within a scene, the value will be the `PackedScene`'s filepath, followed by a unique identifier.
  var resource_path: String

  ## A unique identifier relative to this resource's scene. If left empty, the ID is automatically generated when this resource is saved inside a `PackedScene`. If the resource is not inside a scene, this property is empty by default.
  var resource_scene_unique_id: String

  ## No subresources at all are duplicated. This is useful even in a deep duplication to have all the arrays and dictionaries duplicated but still pointing to the original resources.
  const DEEP_DUPLICATE_NONE = 0

  ## Only subresources without a path or with a scene-local path will be duplicated.
  const DEEP_DUPLICATE_INTERNAL = 1

  ## Every subresource found will be duplicated, even if it has a non-local path. In other words, even potentially big resources stored separately will be duplicated.
  const DEEP_DUPLICATE_ALL = 2
