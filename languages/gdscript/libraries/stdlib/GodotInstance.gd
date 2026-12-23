## Provides access to an embedded Godot instance.
class GodotInstance extends Object:

  ## Notifies the instance that it is now in focus.
  func focus_in() -> void: pass

  ## Notifies the instance that it is now not in focus.
  func focus_out() -> void: pass

  ## Returns `true` if this instance has been fully started.
  func is_started() -> bool: pass

  ## Runs a single iteration of the main loop. Returns `true` if the engine is attempting to quit.
  func iteration() -> bool: pass

  ## Notifies the instance that it is going to be paused.
  func pause() -> void: pass

  ## Notifies the instance that it is being resumed.
  func resume() -> void: pass

  ## Finishes this instance's startup sequence. Returns `true` on success.
  func start() -> bool: pass
