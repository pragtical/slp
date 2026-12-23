## Loads a specific resource type from a file.
class ResourceFormatLoader extends RefCounted:
  ## Report whether this backend exists when Godot queries `ResourceFormatLoader`.
  func _exists(path: String) -> bool: pass
  ## Return the classes used requested by Godot from this `ResourceFormatLoader` implementation.
  func _get_classes_used(path: String) -> PackedStringArray: pass

  ## Should return the dependencies for the resource at the given `path`. Each dependency is a string composed of one to three sections separated by `::`, with trailing empty sections omitted:
  func _get_dependencies(path: String, add_types: bool) -> PackedStringArray: pass

  ## Gets the list of extensions for files this loader is able to read.
  func _get_recognized_extensions() -> PackedStringArray: pass

  ## Returns the script class name associated with the `Resource` under the given `path`. If the resource has no script or the script isn't a named class, it should return `""`.
  func _get_resource_script_class(path: String) -> String: pass

  ## Gets the class name of the resource associated with the given path. If the loader cannot handle it, it should return `""`.
  func _get_resource_type(path: String) -> String: pass

  ## Should return the unique ID for the resource associated with the given path. If this method is not overridden, a `.uid` file is generated along with the resource file, containing the unique ID.
  func _get_resource_uid(path: String) -> int: pass

  ## Tells which resource class this loader can load.
  func _handles_type(type: StringName) -> bool: pass

  ## Loads a resource when the engine finds this loader to be compatible. If the loaded resource is the result of an import, `original_path` will target the source file. Returns a `Resource` object on success, or an `Error` constant in case of failure.
  func _load(path: String, original_path: String, use_sub_threads: bool, cache_mode: int) -> Variant: pass

  ## Tells whether or not this loader should load a resource from its resource path for a given type.
  func _recognize_path(path: String, type: StringName) -> bool: pass

  ## If implemented, renames dependencies within the given resource and saves it. `renames` is a dictionary `{ String => String }` mapping old dependency paths to new paths.
  func _rename_dependencies(path: String, renames: Dictionary) -> int: pass

  ## Neither the main resource (the one requested to be loaded) nor any of its subresources are retrieved from cache nor stored into it. Dependencies (external resources) are loaded with `CACHE_MODE_REUSE`.
  const CACHE_MODE_IGNORE = 0

  ## The main resource (the one requested to be loaded), its subresources, and its dependencies (external resources) are retrieved from cache if present, instead of loaded. Those not cached are loaded and then stored into the cache. The same rules are propagated recursively down the tree of dependencies (external resources).
  const CACHE_MODE_REUSE = 1

  ## Like `CACHE_MODE_REUSE`, but the cache is checked for the main resource (the one requested to be loaded) as well as for each of its subresources. Those already in the cache, as long as the loaded and cached types match, have their data refreshed from storage into the already existing instances. Otherwise, they are recreated as completely new objects.
  const CACHE_MODE_REPLACE = 2

  ## Like `CACHE_MODE_IGNORE`, but propagated recursively down the tree of dependencies (external resources).
  const CACHE_MODE_IGNORE_DEEP = 3

  ## Like `CACHE_MODE_REPLACE`, but propagated recursively down the tree of dependencies (external resources).
  const CACHE_MODE_REPLACE_DEEP = 4
