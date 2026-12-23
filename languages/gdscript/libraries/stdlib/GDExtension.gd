## A native library for GDExtension.
class GDExtension extends Resource:

  ## Returns the lowest level required for this extension to be properly initialized (see the `InitializationLevel` enum).
  func get_minimum_library_initialization_level() -> int: pass

  ## Returns `true` if this extension's library has been opened.
  func is_library_open() -> bool: pass

  ## The library is initialized at the same time as the core features of the engine.
  const INITIALIZATION_LEVEL_CORE = 0

  ## The library is initialized at the same time as the engine's servers (such as `RenderingServer` or `PhysicsServer3D`).
  const INITIALIZATION_LEVEL_SERVERS = 1

  ## The library is initialized at the same time as the engine's scene-related classes.
  const INITIALIZATION_LEVEL_SCENE = 2

  ## The library is initialized at the same time as the engine's editor classes. Only happens when loading the GDExtension in the editor.
  const INITIALIZATION_LEVEL_EDITOR = 3
