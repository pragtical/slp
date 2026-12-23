## A singleton for loading resource files.
class ResourceLoader extends Object:

  ## Registers a new `ResourceFormatLoader`. The ResourceLoader will use the ResourceFormatLoader as described in `load`.
  func add_resource_format_loader(format_loader: ResourceFormatLoader, at_front: bool = false) -> void: pass

  ## Returns whether a recognized resource exists for the given `path`.
  func exists(path: String, type_hint: String = "") -> bool: pass

  ## Returns the cached resource reference for the given `path`.
  func get_cached_ref(path: String) -> Resource: pass

  ## Returns the dependencies for the resource at the given `path`.
  func get_dependencies(path: String) -> PackedStringArray: pass

  ## Returns the list of recognized extensions for a resource type.
  func get_recognized_extensions_for_type(type: String) -> PackedStringArray: pass

  ## Returns the resource type associated with a given resource path.
  func get_resource_type(path: String) -> String: pass

  ## Returns the ID associated with a given resource path, or `-1` when no such ID exists.
  func get_resource_uid(path: String) -> int: pass

  ## Returns whether a cached resource is available for the given `path`.
  func has_cached(path: String) -> bool: pass

  ## Lists a directory, returning all resources and subdirectories contained within. The resource files have the original file names as visible in the editor before exporting. The directories have `"/"` appended.
  func list_directory(directory_path: String) -> PackedStringArray: pass

  ## Loads a resource at the given `path`, caching the result for further access.
  func load(path: String, type_hint: String = "", cache_mode: int = 1) -> Resource: pass

  ## Returns the resource loaded by `load_threaded_request`.
  func load_threaded_get(path: String) -> Resource: pass

  ## Returns the status of a threaded loading operation started with `load_threaded_request` for the resource at `path`.
  func load_threaded_get_status(path: String, progress: Array = []) -> int: pass

  ## Loads the resource using threads. If `use_sub_threads` is `true`, multiple threads will be used to load the resource, which makes loading faster, but may affect the main thread (and thus cause game slowdowns).
  func load_threaded_request(path: String, type_hint: String = "", use_sub_threads: bool = false, cache_mode: int = 1) -> int: pass

  ## Unregisters the given `ResourceFormatLoader`.
  func remove_resource_format_loader(format_loader: ResourceFormatLoader) -> void: pass

  ## Changes the behavior on missing sub-resources. The default behavior is to abort loading.
  func set_abort_on_missing_resources(abort: bool) -> void: pass

  ## The resource is invalid, or has not been loaded with `load_threaded_request`.
  const THREAD_LOAD_INVALID_RESOURCE = 0

  ## The resource is still being loaded.
  const THREAD_LOAD_IN_PROGRESS = 1

  ## Some error occurred during loading and it failed.
  const THREAD_LOAD_FAILED = 2

  ## The resource was loaded successfully and can be accessed via `load_threaded_get`.
  const THREAD_LOAD_LOADED = 3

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
