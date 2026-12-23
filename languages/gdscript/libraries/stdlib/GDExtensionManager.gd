## Provides access to GDExtension functionality.
class GDExtensionManager extends Object:

  ## Returns the `GDExtension` at the given file `path`, or `null` if it has not been loaded or does not exist.
  func get_extension(path: String) -> GDExtension: pass

  ## Returns the file paths of all currently loaded extensions.
  func get_loaded_extensions() -> PackedStringArray: pass

  ## Returns `true` if the extension at the given file `path` has already been loaded successfully. See also `get_loaded_extensions`.
  func is_extension_loaded(path: String) -> bool: pass

  ## Loads an extension by absolute file path. The `path` needs to point to a valid `GDExtension`. Returns `LOAD_STATUS_OK` if successful.
  func load_extension(path: String) -> int: pass

  ## Loads the extension already in address space via the given path and initialization function. The `path` needs to be unique and start with `"libgodot://"`. Returns `LOAD_STATUS_OK` if successful.
  func load_extension_from_function(path: String, init_func: const GDExtensionInitializationFunction*) -> int: pass

  ## Reloads the extension at the given file path. The `path` needs to point to a valid `GDExtension`, otherwise this method may return either `LOAD_STATUS_NOT_LOADED` or `LOAD_STATUS_FAILED`.
  func reload_extension(path: String) -> int: pass

  ## Unloads an extension by file path. The `path` needs to point to an already loaded `GDExtension`, otherwise this method returns `LOAD_STATUS_NOT_LOADED`.
  func unload_extension(path: String) -> int: pass

  ## Emitted after the editor has finished loading a new extension.
  signal extension_loaded(extension: GDExtension)

  ## Emitted before the editor starts unloading an extension.
  signal extension_unloading(extension: GDExtension)

  ## Emitted after the editor has finished reloading one or more extensions.
  signal extensions_reloaded()

  ## The extension has loaded successfully.
  const LOAD_STATUS_OK = 0

  ## The extension has failed to load, possibly because it does not exist or has missing dependencies.
  const LOAD_STATUS_FAILED = 1

  ## The extension has already been loaded.
  const LOAD_STATUS_ALREADY_LOADED = 2

  ## The extension has not been loaded.
  const LOAD_STATUS_NOT_LOADED = 3

  ## The extension requires the application to restart to fully load.
  const LOAD_STATUS_NEEDS_RESTART = 4
