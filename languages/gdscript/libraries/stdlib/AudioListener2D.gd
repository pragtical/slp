## Overrides the location sounds are heard from.
class AudioListener2D extends Node2D:

  ## Disables the `AudioListener2D`. If it's not set as current, this method will have no effect.
  func clear_current() -> void: pass

  ## Returns `true` if this `AudioListener2D` is currently active.
  func is_current() -> bool: pass

  ## Makes the `AudioListener2D` active, setting it as the hearing point for the sounds. If there is already another active `AudioListener2D`, it will be disabled.
  func make_current() -> void: pass
