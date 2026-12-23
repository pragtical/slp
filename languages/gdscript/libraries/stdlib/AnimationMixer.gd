## Base class for `AnimationPlayer` and `AnimationTree`.
class AnimationMixer extends Node:

  ## A virtual function for processing after getting a key during playback.
  func _post_process_key_value(animation: Animation, track: int, value: Variant, object_id: int, object_sub_idx: int) -> Variant: pass

  ## Adds `library` to the animation player, under the key `name`.
  func add_animation_library(name: StringName, library: AnimationLibrary) -> int: pass

  ## Manually advance the animations by the specified time (in seconds).
  func advance(delta: float) -> void: pass

  ## If the animation track specified by `name` has an option `Animation.UPDATE_CAPTURE`, stores current values of the objects indicated by the track path as a cache. If there is already a captured cache, the old cache is discarded.
  func capture(name: StringName, duration: float, trans_type: int = 0, ease_type: int = 0) -> void: pass

  ## `AnimationMixer` caches animated nodes. It may not notice if a node disappears; `clear_caches` forces it to update the cache again.
  func clear_caches() -> void: pass

  ## Returns the key of `animation` or an empty `StringName` if not found.
  func find_animation(animation: Animation) -> StringName: pass

  ## Returns the key for the `AnimationLibrary` that contains `animation` or an empty `StringName` if not found.
  func find_animation_library(animation: Animation) -> StringName: pass

  ## Returns the `Animation` with the key `name`. If the animation does not exist, `null` is returned and an error is logged.
  func get_animation(name: StringName) -> Animation: pass

  ## Returns the first `AnimationLibrary` with key `name` or `null` if not found.
  func get_animation_library(name: StringName) -> AnimationLibrary: pass

  ## Returns the list of stored library keys.
  func get_animation_library_list() -> StringName[]: pass

  ## Returns the list of stored animation keys.
  func get_animation_list() -> PackedStringArray: pass

  ## Retrieve the motion delta of position with the `root_motion_track` as a `Vector3` that can be used elsewhere.
  func get_root_motion_position() -> Vector3: pass

  ## Retrieve the blended value of the position tracks with the `root_motion_track` as a `Vector3` that can be used elsewhere.
  func get_root_motion_position_accumulator() -> Vector3: pass

  ## Retrieve the motion delta of rotation with the `root_motion_track` as a `Quaternion` that can be used elsewhere.
  func get_root_motion_rotation() -> Quaternion: pass

  ## Retrieve the blended value of the rotation tracks with the `root_motion_track` as a `Quaternion` that can be used elsewhere.
  func get_root_motion_rotation_accumulator() -> Quaternion: pass

  ## Retrieve the motion delta of scale with the `root_motion_track` as a `Vector3` that can be used elsewhere.
  func get_root_motion_scale() -> Vector3: pass

  ## Retrieve the blended value of the scale tracks with the `root_motion_track` as a `Vector3` that can be used elsewhere.
  func get_root_motion_scale_accumulator() -> Vector3: pass

  ## Returns `true` if the `AnimationMixer` stores an `Animation` with key `name`.
  func has_animation(name: StringName) -> bool: pass

  ## Returns `true` if the `AnimationMixer` stores an `AnimationLibrary` with key `name`.
  func has_animation_library(name: StringName) -> bool: pass

  ## Removes the `AnimationLibrary` associated with the key `name`.
  func remove_animation_library(name: StringName) -> void: pass

  ## Moves the `AnimationLibrary` associated with the key `name` to the key `newname`.
  func rename_animation_library(name: StringName, newname: StringName) -> void: pass

  ## Notifies when an animation finished playing.
  signal animation_finished(anim_name: StringName)

  ## Notifies when the animation libraries have changed.
  signal animation_libraries_updated()

  ## Notifies when an animation list is changed.
  signal animation_list_changed()

  ## Notifies when an animation starts playing.
  signal animation_started(anim_name: StringName)

  ## Notifies when the caches have been cleared, either automatically, or manually via `clear_caches`.
  signal caches_cleared()

  ## Notifies when the blending result related have been applied to the target objects.
  signal mixer_applied()

  ## Notifies when the property related process have been updated.
  signal mixer_updated()

  ## If `true`, the `AnimationMixer` will be processing.
  var active: bool

  ## The number of possible simultaneous sounds for each of the assigned AudioStreamPlayers.
  var audio_max_polyphony: int

  ## Ordinarily, tracks can be set to `Animation.UPDATE_DISCRETE` to update infrequently, usually when using nearest interpolation.
  var callback_mode_discrete: int

  ## The call mode used for "Call Method" tracks.
  var callback_mode_method: int

  ## The process notification in which to update animations.
  var callback_mode_process: int

  ## If `true`, the blending uses the deterministic algorithm. The total weight is not normalized and the result is accumulated with an initial value (`0` or a `"RESET"` animation if present).
  var deterministic: bool

  ## This is used by the editor. If set to `true`, the scene will be saved with the effects of the reset animation (the animation with the key `"RESET"`) applied as if it had been seeked to time 0, with the editor keeping the values that the scene had before saving.
  var reset_on_save: bool

  ## If `true`, `get_root_motion_position` value is extracted as a local translation value before blending. In other words, it is treated like the translation is done after the rotation.
  var root_motion_local: bool

  ## The path to the Animation track used for root motion. Paths must be valid scene-tree paths to a node, and must be specified starting from the parent node of the node that will reproduce the animation. The `root_motion_track` uses the same format as `Animation.track_set_path`, but note that a bone must be specified.
  var root_motion_track: NodePath

  ## The node which node path references will travel from.
  var root_node: NodePath

  ## Process animation during physics frames (see `Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS`). This is especially useful when animating physics bodies.
  const ANIMATION_CALLBACK_MODE_PROCESS_PHYSICS = 0

  ## Process animation during process frames (see `Node.NOTIFICATION_INTERNAL_PROCESS`).
  const ANIMATION_CALLBACK_MODE_PROCESS_IDLE = 1

  ## Do not process animation. Use `advance` to process the animation manually.
  const ANIMATION_CALLBACK_MODE_PROCESS_MANUAL = 2

  ## Batch method calls during the animation process, then do the calls after events are processed. This avoids bugs involving deleting nodes or modifying the AnimationPlayer while playing.
  const ANIMATION_CALLBACK_MODE_METHOD_DEFERRED = 0

  ## Make method calls immediately when reached in the animation.
  const ANIMATION_CALLBACK_MODE_METHOD_IMMEDIATE = 1

  ## An `Animation.UPDATE_DISCRETE` track value takes precedence when blending `Animation.UPDATE_CONTINUOUS` or `Animation.UPDATE_CAPTURE` track values and `Animation.UPDATE_DISCRETE` track values.
  const ANIMATION_CALLBACK_MODE_DISCRETE_DOMINANT = 0

  ## An `Animation.UPDATE_CONTINUOUS` or `Animation.UPDATE_CAPTURE` track value takes precedence when blending the `Animation.UPDATE_CONTINUOUS` or `Animation.UPDATE_CAPTURE` track values and the `Animation.UPDATE_DISCRETE` track values. This is the default behavior for `AnimationPlayer`.
  const ANIMATION_CALLBACK_MODE_DISCRETE_RECESSIVE = 1

  ## Always treat the `Animation.UPDATE_DISCRETE` track value as `Animation.UPDATE_CONTINUOUS` with `Animation.INTERPOLATION_NEAREST`. This is the default behavior for `AnimationTree`.
  const ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS = 2
