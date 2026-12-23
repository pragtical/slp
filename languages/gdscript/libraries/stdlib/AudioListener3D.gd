## Overrides the location sounds are heard from.
class AudioListener3D extends Node3D:

  ## Disables the listener to use the current camera's listener instead.
  func clear_current() -> void: pass

  ## Returns the listener's global orthonormalized `Transform3D`.
  func get_listener_transform() -> Transform3D: pass

  ## Returns `true` if the listener was made current using `make_current`, `false` otherwise.
  func is_current() -> bool: pass

  ## Enables the listener. This will override the current camera's listener.
  func make_current() -> void: pass

  ## If not `DOPPLER_TRACKING_DISABLED`, this listener will simulate the [url=https://en.wikipedia.org/wiki/Doppler_effect]Doppler effect[/url] for objects changed in particular `_process` methods.
  var doppler_tracking: int

  ## Disables [url=https://en.wikipedia.org/wiki/Doppler_effect]Doppler effect[/url] simulation (default).
  const DOPPLER_TRACKING_DISABLED = 0

  ## Simulate [url=https://en.wikipedia.org/wiki/Doppler_effect]Doppler effect[/url] by tracking positions of objects that are changed in `_process`. Changes in the relative velocity of this listener compared to those objects affect how audio is perceived (changing the audio's `AudioStreamPlayer3D.pitch_scale`).
  const DOPPLER_TRACKING_IDLE_STEP = 1

  ## Simulate [url=https://en.wikipedia.org/wiki/Doppler_effect]Doppler effect[/url] by tracking positions of objects that are changed in `_physics_process`. Changes in the relative velocity of this listener compared to those objects affect how audio is perceived (changing the audio's `AudioStreamPlayer3D.pitch_scale`).
  const DOPPLER_TRACKING_PHYSICS_STEP = 2
