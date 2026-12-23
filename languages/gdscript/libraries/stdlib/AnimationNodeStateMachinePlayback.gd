## Provides playback control for an `AnimationNodeStateMachine`.
class AnimationNodeStateMachinePlayback extends Resource:

  ## Returns the current state length.
  func get_current_length() -> float: pass

  ## Returns the currently playing animation state.
  func get_current_node() -> StringName: pass

  ## Returns the playback position within the current animation state.
  func get_current_play_position() -> float: pass

  ## Returns the playback state length of the node from `get_fading_from_node`. Returns `0` if no animation fade is occurring.
  func get_fading_from_length() -> float: pass

  ## Returns the starting state of currently fading animation.
  func get_fading_from_node() -> StringName: pass

  ## Returns the playback position of the node from `get_fading_from_node`. Returns `0` if no animation fade is occurring.
  func get_fading_from_play_position() -> float: pass

  ## Returns the length of the current fade animation. Returns `0` if no animation fade is occurring.
  func get_fading_length() -> float: pass

  ## Returns the playback position of the current fade animation. Returns `0` if no animation fade is occurring.
  func get_fading_position() -> float: pass

  ## Returns the current travel path as computed internally by the A* algorithm.
  func get_travel_path() -> StringName[]: pass

  ## Returns `true` if an animation is playing.
  func is_playing() -> bool: pass

  ## If there is a next path by travel or auto advance, immediately transitions from the current state to the next state.
  func next() -> void: pass

  ## Starts playing the given animation.
  func start(node: StringName, reset: bool = true) -> void: pass

  ## Stops the currently playing animation.
  func stop() -> void: pass

  ## Transitions from the current state to another one, following the shortest path.
  func travel(to_node: StringName, reset_on_teleport: bool = true) -> void: pass

  ## Emitted when the `state` finishes playback. If `state` is a state machine set to grouped mode, its signals are passed through with its name prefixed.
  signal state_finished(state: StringName)

  ## Emitted when the `state` starts playback. If `state` is a state machine set to grouped mode, its signals are passed through with its name prefixed.
  signal state_started(state: StringName)

  ## Overrides `Resource.resource_local_to_scene` on `AnimationNodeStateMachinePlayback`. Defaults to `true`.
  var resource_local_to_scene: bool
