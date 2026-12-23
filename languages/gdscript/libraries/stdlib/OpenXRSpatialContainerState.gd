## An object representing the state of an OpenXR spatial container.
class OpenXRSpatialContainerState extends RefCounted:

  ## Returns the current bounds mode of the spatial container.
  func get_bounds_mode() -> int: pass

  ## Returns the current interactability of the spatial container.
  func is_interactable() -> bool: pass

  ## Returns the current visibility state of the spatial container.
  func is_visible() -> bool: pass

  ## The spatial container is in bounded mode.
  const BOUNDS_MODE_BOUNDED = 0

  ## The spatial container is in immersive mode.
  const BOUNDS_MODE_IMMERSIVE = 1
