## A node used for animation playback.
class AnimationPlayer extends AnimationMixer:

  ## Returns the key of the animation which is queued to play after the `animation_from` animation.
  func animation_get_next(animation_from: StringName) -> StringName: pass

  ## Triggers the `animation_to` animation when the `animation_from` animation completes.
  func animation_set_next(animation_from: StringName, animation_to: StringName) -> void: pass

  ## Clears all queued, unplayed animations.
  func clear_queue() -> void: pass

  ## Returns the blend time (in seconds) between two animations, referenced by their keys.
  func get_blend_time(animation_from: StringName, animation_to: StringName) -> float: pass

  ## Returns the call mode used for "Call Method" tracks.
  func get_method_call_mode() -> int: pass

  ## Returns the actual playing speed of current animation or `0` if not playing. This speed is the `speed_scale` property multiplied by `custom_speed` argument specified when calling the `play` method.
  func get_playing_speed() -> float: pass

  ## Returns the process notification in which to update animations.
  func get_process_callback() -> int: pass

  ## Returns a list of the animation keys that are currently queued to play.
  func get_queue() -> StringName[]: pass

  ## Returns the node which node path references will travel from.
  func get_root() -> NodePath: pass

  ## Returns the end time of the section currently being played.
  func get_section_end_time() -> float: pass

  ## Returns the start time of the section currently being played.
  func get_section_start_time() -> float: pass

  ## Returns `true` if an animation is currently playing with a section.
  func has_section() -> bool: pass

  ## Returns `true` if the an animation is currently active. An animation is active if it was played by calling `play` and was not finished yet, or was stopped by calling `stop`.
  func is_animation_active() -> bool: pass

  ## Returns `true` if an animation is currently playing (even if `speed_scale` and/or `custom_speed` are `0`).
  func is_playing() -> bool: pass

  ## Pauses the currently playing animation. The `current_animation_position` will be kept and calling `play` or `play_backwards` without arguments or with the same animation name as `assigned_animation` will resume the animation.
  func pause() -> void: pass

  ## Plays the animation with key `name`. Custom blend times and speed can be set.
  func play(name: StringName = &"", custom_blend: float = -1, custom_speed: float = 1.0, from_end: bool = false) -> void: pass

  ## Plays the animation with key `name` in reverse.
  func play_backwards(name: StringName = &"", custom_blend: float = -1) -> void: pass

  ## Plays the animation with key `name` and the section starting from `start_time` and ending on `end_time`. See also `play`.
  func play_section(name: StringName = &"", start_time: float = -1, end_time: float = -1, custom_blend: float = -1, custom_speed: float = 1.0, from_end: bool = false) -> void: pass

  ## Plays the animation with key `name` and the section starting from `start_time` and ending on `end_time` in reverse.
  func play_section_backwards(name: StringName = &"", start_time: float = -1, end_time: float = -1, custom_blend: float = -1) -> void: pass

  ## Plays the animation with key `name` and the section starting from `start_marker` and ending on `end_marker`.
  func play_section_with_markers(name: StringName = &"", start_marker: StringName = &"", end_marker: StringName = &"", custom_blend: float = -1, custom_speed: float = 1.0, from_end: bool = false) -> void: pass

  ## Plays the animation with key `name` and the section starting from `start_marker` and ending on `end_marker` in reverse.
  func play_section_with_markers_backwards(name: StringName = &"", start_marker: StringName = &"", end_marker: StringName = &"", custom_blend: float = -1) -> void: pass

  ## See also `AnimationMixer.capture`.
  func play_with_capture(name: StringName = &"", duration: float = -1.0, custom_blend: float = -1, custom_speed: float = 1.0, from_end: bool = false, trans_type: int = 0, ease_type: int = 0) -> void: pass

  ## Queues an animation for playback once the current animation and all previously queued animations are done.
  func queue(name: StringName) -> void: pass

  ## Resets the current section. Does nothing if a section has not been set.
  func reset_section() -> void: pass

  ## Seeks the animation to the `seconds` point in time (in seconds). If `update` is `true`, the animation updates too, otherwise it updates at process time. Events between the current frame and `seconds` are skipped.
  func seek(seconds: float, update: bool = false, update_only: bool = false) -> void: pass

  ## Specifies a blend time (in seconds) between two animations, referenced by their keys.
  func set_blend_time(animation_from: StringName, animation_to: StringName, sec: float) -> void: pass

  ## Sets the call mode used for "Call Method" tracks.
  func set_method_call_mode(mode: int) -> void: pass

  ## Sets the process notification in which to update animations.
  func set_process_callback(mode: int) -> void: pass

  ## Sets the node which node path references will travel from.
  func set_root(path: NodePath) -> void: pass

  ## Changes the start and end times of the section being played. The current playback position will be clamped within the new section. See also `play_section`.
  func set_section(start_time: float = -1, end_time: float = -1) -> void: pass

  ## Changes the start and end markers of the section being played. The current playback position will be clamped within the new section. See also `play_section_with_markers`.
  func set_section_with_markers(start_marker: StringName = &"", end_marker: StringName = &"") -> void: pass

  ## Stops the currently playing animation. The animation position is reset to `0` and the `custom_speed` is reset to `1.0`. See also `pause`.
  func stop(keep_state: bool = false) -> void: pass

  ## Emitted when a queued animation plays after the previous animation finished. See also `AnimationPlayer.queue`.
  signal animation_changed(old_name: StringName, new_name: StringName)

  ## Emitted when `current_animation` changes.
  signal current_animation_changed(anim_name: StringName)

  ## If playing, the current animation's key, otherwise, the animation last played. When set, this changes the animation, but will not play it unless already playing. See also `current_animation`.
  var assigned_animation: StringName

  ## The key of the animation to play when the scene loads.
  var autoplay: StringName

  ## If `true`, the animation track cache is cleared when the animation is stopped or the playback queue becomes empty. If `false`, the track cache is preserved, which can improve performance when animations are frequently started and stopped.
  var clear_cache_on_stop: bool

  ## The key of the currently playing animation. If no animation is playing, the property's value is an empty string. Changing this value does not restart the animation. See `play` for more information on playing animations.
  var current_animation: StringName

  ## The length (in seconds) of the currently playing animation.
  var current_animation_length: float

  ## The position (in seconds) of the currently playing animation.
  var current_animation_position: float

  ## If `true` and the engine is running in Movie Maker mode (see `MovieWriter`), exits the engine with `SceneTree.quit` as soon as an animation is done playing in this `AnimationPlayer`. A message is printed when the engine quits for this reason.
  var movie_quit_on_finish: bool

  ## If `true`, performs `AnimationMixer.capture` before playback automatically. This means just `play_with_capture` is executed with default arguments instead of `play`.
  var playback_auto_capture: bool

  ## See also `play_with_capture` and `AnimationMixer.capture`.
  var playback_auto_capture_duration: float

  ## The ease type of the capture interpolation. See also `Tween.EaseType`.
  var playback_auto_capture_ease_type: int

  ## The transition type of the capture interpolation. See also `Tween.TransitionType`.
  var playback_auto_capture_transition_type: int

  ## The default time in which to blend animations. Ranges from 0 to 4096 with 0.01 precision.
  var playback_default_blend_time: float

  ## The speed scaling ratio. For example, if this value is `1`, then the animation plays at normal speed. If it's `0.5`, then it plays at half speed. If it's `2`, then it plays at double speed.
  var speed_scale: float
  ## Select animation process physics in `AnimationProcessCallback`. Compare against the named constant when interpreting the returned setting.
  const ANIMATION_PROCESS_PHYSICS = 0
  ## Select animation process idle in `AnimationProcessCallback`. Compare against the named constant when interpreting the returned setting.
  const ANIMATION_PROCESS_IDLE = 1
  ## Select animation process manual in `AnimationProcessCallback`. Compare against the named constant when interpreting the returned setting.
  const ANIMATION_PROCESS_MANUAL = 2
  ## Select animation method call deferred in `AnimationMethodCallMode`. Compare against the named constant when interpreting the returned setting.
  const ANIMATION_METHOD_CALL_DEFERRED = 0
  ## Select animation method call immediate in `AnimationMethodCallMode`. Compare against the named constant when interpreting the returned setting.
  const ANIMATION_METHOD_CALL_IMMEDIATE = 1
