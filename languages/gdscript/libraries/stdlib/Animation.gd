## Holds data that can be used to animate anything in the engine.
class Animation extends Resource:

  ## Adds a marker to this Animation.
  func add_marker(name: StringName, time: float) -> void: pass

  ## Adds a track to the Animation.
  func add_track(type: int, at_position: int = -1) -> int: pass

  ## Returns the animation name at the key identified by `key_idx`. The `track_idx` must be the index of an Animation Track.
  func animation_track_get_key_animation(track_idx: int, key_idx: int) -> StringName: pass

  ## Inserts a key with value `animation` at the given `time` (in seconds). The `track_idx` must be the index of an Animation Track.
  func animation_track_insert_key(track_idx: int, time: float, animation: StringName) -> int: pass

  ## Sets the key identified by `key_idx` to value `animation`. The `track_idx` must be the index of an Animation Track.
  func animation_track_set_key_animation(track_idx: int, key_idx: int, animation: StringName) -> void: pass

  ## Returns the end offset of the key identified by `key_idx`. The `track_idx` must be the index of an Audio Track.
  func audio_track_get_key_end_offset(track_idx: int, key_idx: int) -> float: pass

  ## Returns the start offset of the key identified by `key_idx`. The `track_idx` must be the index of an Audio Track.
  func audio_track_get_key_start_offset(track_idx: int, key_idx: int) -> float: pass

  ## Returns the audio stream of the key identified by `key_idx`. The `track_idx` must be the index of an Audio Track.
  func audio_track_get_key_stream(track_idx: int, key_idx: int) -> Resource: pass

  ## Inserts an Audio Track key at the given `time` in seconds. The `track_idx` must be the index of an Audio Track.
  func audio_track_insert_key(track_idx: int, time: float, stream: Resource, start_offset: float = 0, end_offset: float = 0) -> int: pass

  ## Returns `true` if the track at `track_idx` will be blended with other animations.
  func audio_track_is_use_blend(track_idx: int) -> bool: pass

  ## Sets the end offset of the key identified by `key_idx` to value `offset`. The `track_idx` must be the index of an Audio Track.
  func audio_track_set_key_end_offset(track_idx: int, key_idx: int, offset: float) -> void: pass

  ## Sets the start offset of the key identified by `key_idx` to value `offset`. The `track_idx` must be the index of an Audio Track.
  func audio_track_set_key_start_offset(track_idx: int, key_idx: int, offset: float) -> void: pass

  ## Sets the stream of the key identified by `key_idx` to value `stream`. The `track_idx` must be the index of an Audio Track.
  func audio_track_set_key_stream(track_idx: int, key_idx: int, stream: Resource) -> void: pass

  ## Sets whether the track will be blended with other animations. If `true`, the audio playback volume changes depending on the blend value.
  func audio_track_set_use_blend(track_idx: int, enable: bool) -> void: pass

  ## Returns the in handle of the key identified by `key_idx`. The `track_idx` must be the index of a Bezier Track.
  func bezier_track_get_key_in_handle(track_idx: int, key_idx: int) -> Vector2: pass

  ## Returns the out handle of the key identified by `key_idx`. The `track_idx` must be the index of a Bezier Track.
  func bezier_track_get_key_out_handle(track_idx: int, key_idx: int) -> Vector2: pass

  ## Returns the value of the key identified by `key_idx`. The `track_idx` must be the index of a Bezier Track.
  func bezier_track_get_key_value(track_idx: int, key_idx: int) -> float: pass

  ## Inserts a Bezier Track key at the given `time` in seconds. The `track_idx` must be the index of a Bezier Track.
  func bezier_track_insert_key(track_idx: int, time: float, value: float, in_handle: Vector2 = Vector2(0, 0), out_handle: Vector2 = Vector2(0, 0)) -> int: pass

  ## Returns the interpolated value at the given `time` (in seconds). The `track_idx` must be the index of a Bezier Track.
  func bezier_track_interpolate(track_idx: int, time: float) -> float: pass

  ## Sets the in handle of the key identified by `key_idx` to value `in_handle`. The `track_idx` must be the index of a Bezier Track.
  func bezier_track_set_key_in_handle(track_idx: int, key_idx: int, in_handle: Vector2, balanced_value_time_ratio: float = 1.0) -> void: pass

  ## Sets the out handle of the key identified by `key_idx` to value `out_handle`. The `track_idx` must be the index of a Bezier Track.
  func bezier_track_set_key_out_handle(track_idx: int, key_idx: int, out_handle: Vector2, balanced_value_time_ratio: float = 1.0) -> void: pass

  ## Sets the value of the key identified by `key_idx` to the given value. The `track_idx` must be the index of a Bezier Track.
  func bezier_track_set_key_value(track_idx: int, key_idx: int, value: float) -> void: pass

  ## Inserts a key in a given blend shape track. Returns the key index.
  func blend_shape_track_insert_key(track_idx: int, time: float, amount: float) -> int: pass

  ## Returns the interpolated blend shape value at the given time (in seconds). The `track_idx` must be the index of a blend shape track.
  func blend_shape_track_interpolate(track_idx: int, time_sec: float, backward: bool = false) -> float: pass

  ## Clear the animation (clear all tracks and reset all).
  func clear() -> void: pass

  ## Compress the animation and all its tracks in-place. This will make `track_is_compressed` return `true` once called on this `Animation`. Compressed tracks require less memory to be played, and are designed to be used for complex 3D animations (such as cutscenes) imported from external 3D software. Compression is lossy, but the difference is usually not noticeable in real world conditions.
  func compress(page_size: int = 8192, fps: int = 120, split_tolerance: float = 4.0) -> void: pass

  ## Adds a new track to `to_animation` that is a copy of the given track from this animation.
  func copy_track(track_idx: int, to_animation: Animation) -> void: pass

  ## Returns the index of the specified track. If the track is not found, return -1.
  func find_track(path: NodePath, type: int) -> int: pass

  ## Returns the name of the marker located at the given time.
  func get_marker_at_time(time: float) -> StringName: pass

  ## Returns the given marker's color.
  func get_marker_color(name: StringName) -> Color: pass

  ## Returns every marker in this Animation, sorted ascending by time.
  func get_marker_names() -> PackedStringArray: pass

  ## Returns the given marker's time.
  func get_marker_time(name: StringName) -> float: pass

  ## Returns the closest marker that comes after the given time. If no such marker exists, an empty string is returned.
  func get_next_marker(time: float) -> StringName: pass

  ## Returns the closest marker that comes before the given time. If no such marker exists, an empty string is returned.
  func get_prev_marker(time: float) -> StringName: pass

  ## Returns the amount of tracks in the animation.
  func get_track_count() -> int: pass

  ## Returns `true` if this Animation contains a marker with the given name.
  func has_marker(name: StringName) -> bool: pass

  ## Returns the method name of a method track.
  func method_track_get_name(track_idx: int, key_idx: int) -> StringName: pass

  ## Returns the arguments values to be called on a method track for a given key in a given track.
  func method_track_get_params(track_idx: int, key_idx: int) -> Array: pass

  ## Optimize the animation and all its tracks in-place. This will preserve only as many keys as are necessary to keep the animation within the specified bounds.
  func optimize(allowed_velocity_err: float = 0.01, allowed_angular_err: float = 0.01, precision: int = 3) -> void: pass

  ## Inserts a key in a given 3D position track. Returns the key index.
  func position_track_insert_key(track_idx: int, time: float, position: Vector3) -> int: pass

  ## Returns the interpolated position value at the given time (in seconds). The `track_idx` must be the index of a 3D position track.
  func position_track_interpolate(track_idx: int, time_sec: float, backward: bool = false) -> Vector3: pass

  ## Removes the marker with the given name from this Animation.
  func remove_marker(name: StringName) -> void: pass

  ## Removes a track by specifying the track index.
  func remove_track(track_idx: int) -> void: pass

  ## Inserts a key in a given 3D rotation track. Returns the key index.
  func rotation_track_insert_key(track_idx: int, time: float, rotation: Quaternion) -> int: pass

  ## Returns the interpolated rotation value at the given time (in seconds). The `track_idx` must be the index of a 3D rotation track.
  func rotation_track_interpolate(track_idx: int, time_sec: float, backward: bool = false) -> Quaternion: pass

  ## Inserts a key in a given 3D scale track. Returns the key index.
  func scale_track_insert_key(track_idx: int, time: float, scale: Vector3) -> int: pass

  ## Returns the interpolated scale value at the given time (in seconds). The `track_idx` must be the index of a 3D scale track.
  func scale_track_interpolate(track_idx: int, time_sec: float, backward: bool = false) -> Vector3: pass

  ## Sets the given marker's color.
  func set_marker_color(name: StringName, color: Color) -> void: pass

  ## Finds the key index by time in a given track. Optionally, only find it if the approx/exact time is given.
  func track_find_key(track_idx: int, time: float, find_mode: int = 0, limit: bool = false, backward: bool = false) -> int: pass

  ## Returns `true` if the track at `track_idx` wraps the interpolation loop. New tracks wrap the interpolation loop by default.
  func track_get_interpolation_loop_wrap(track_idx: int) -> bool: pass

  ## Returns the interpolation type of a given track.
  func track_get_interpolation_type(track_idx: int) -> int: pass

  ## Returns the number of keys in a given track.
  func track_get_key_count(track_idx: int) -> int: pass

  ## Returns the time at which the key is located.
  func track_get_key_time(track_idx: int, key_idx: int) -> float: pass

  ## Returns the transition curve (easing) for a specific key (see the built-in math function [method @GlobalScope.ease]).
  func track_get_key_transition(track_idx: int, key_idx: int) -> float: pass

  ## Returns the value of a given key in a given track.
  func track_get_key_value(track_idx: int, key_idx: int) -> Variant: pass

  ## Gets the path of a track. For more information on the path format, see `track_set_path`.
  func track_get_path(track_idx: int) -> NodePath: pass

  ## Gets the type of a track.
  func track_get_type(track_idx: int) -> int: pass

  ## Inserts a generic key in a given track. Returns the key index.
  func track_insert_key(track_idx: int, time: float, key: Variant, transition: float = 1) -> int: pass

  ## Returns `true` if the track is compressed, `false` otherwise. See also `compress`.
  func track_is_compressed(track_idx: int) -> bool: pass

  ## Returns `true` if the track at index `track_idx` is enabled.
  func track_is_enabled(track_idx: int) -> bool: pass

  ## Returns `true` if the given track is imported. Else, return `false`.
  func track_is_imported(track_idx: int) -> bool: pass

  ## Moves a track down.
  func track_move_down(track_idx: int) -> void: pass

  ## Changes the index position of track `track_idx` to the one defined in `to_idx`.
  func track_move_to(track_idx: int, to_idx: int) -> void: pass

  ## Moves a track up.
  func track_move_up(track_idx: int) -> void: pass

  ## Removes a key by index in a given track.
  func track_remove_key(track_idx: int, key_idx: int) -> void: pass

  ## Removes a key at `time` in a given track.
  func track_remove_key_at_time(track_idx: int, time: float) -> void: pass

  ## Enables/disables the given track. Tracks are enabled by default.
  func track_set_enabled(track_idx: int, enabled: bool) -> void: pass

  ## Sets the given track as imported or not.
  func track_set_imported(track_idx: int, imported: bool) -> void: pass

  ## If `true`, the track at `track_idx` wraps the interpolation loop.
  func track_set_interpolation_loop_wrap(track_idx: int, interpolation: bool) -> void: pass

  ## Sets the interpolation type of a given track.
  func track_set_interpolation_type(track_idx: int, interpolation: int) -> void: pass

  ## Sets the time of an existing key.
  func track_set_key_time(track_idx: int, key_idx: int, time: float) -> void: pass

  ## Sets the transition curve (easing) for a specific key (see the built-in math function [method @GlobalScope.ease]).
  func track_set_key_transition(track_idx: int, key_idx: int, transition: float) -> void: pass

  ## Sets the value of an existing key.
  func track_set_key_value(track_idx: int, key: int, value: Variant) -> void: pass

  ## Sets the path of a track. Paths must be valid scene-tree paths to a node and must be specified starting from the `AnimationMixer.root_node` that will reproduce the animation. Tracks that control properties or bones must append their name after the path, separated by `":"`.
  func track_set_path(track_idx: int, path: NodePath) -> void: pass

  ## Swaps the track `track_idx`'s index position with the track `with_idx`.
  func track_swap(track_idx: int, with_idx: int) -> void: pass

  ## Returns the update mode of a value track.
  func value_track_get_update_mode(track_idx: int) -> int: pass

  ## Returns the interpolated value at the given time (in seconds). The `track_idx` must be the index of a value track.
  func value_track_interpolate(track_idx: int, time_sec: float, backward: bool = false) -> Variant: pass

  ## Sets the update mode of a value track.
  func value_track_set_update_mode(track_idx: int, mode: int) -> void: pass

  ## Returns `true` if the capture track is included. This is a cached readonly value for performance.
  var capture_included: bool

  ## The total length of the animation (in seconds).
  var length: float

  ## Determines the behavior of both ends of the animation timeline during animation playback. This indicates whether and how the animation should be restarted, and is also used to correctly interpolate animation cycles.
  var loop_mode: int

  ## The animation step value.
  var step: float

  ## Value tracks set values in node properties, but only those which can be interpolated. For 3D position/rotation/scale, using the dedicated `TYPE_POSITION_3D`, `TYPE_ROTATION_3D` and `TYPE_SCALE_3D` track types instead of `TYPE_VALUE` is recommended for performance reasons.
  const TYPE_VALUE = 0

  ## 3D position track (values are stored in `Vector3`s).
  const TYPE_POSITION_3D = 1

  ## 3D rotation track (values are stored in `Quaternion`s).
  const TYPE_ROTATION_3D = 2

  ## 3D scale track (values are stored in `Vector3`s).
  const TYPE_SCALE_3D = 3

  ## Blend shape track.
  const TYPE_BLEND_SHAPE = 4

  ## Method tracks call functions with given arguments per key.
  const TYPE_METHOD = 5

  ## Bezier tracks are used to interpolate a value using custom curves. They can also be used to animate sub-properties of vectors and colors (e.g. alpha value of a `Color`).
  const TYPE_BEZIER = 6

  ## Audio tracks are used to play an audio stream with either type of `AudioStreamPlayer`. The stream can be trimmed and previewed in the animation.
  const TYPE_AUDIO = 7

  ## Animation tracks play animations in other `AnimationPlayer` nodes.
  const TYPE_ANIMATION = 8

  ## No interpolation (nearest value).
  const INTERPOLATION_NEAREST = 0

  ## Linear interpolation.
  const INTERPOLATION_LINEAR = 1

  ## Cubic interpolation. This looks smoother than linear interpolation, but is more expensive to interpolate. Stick to `INTERPOLATION_LINEAR` for complex 3D animations imported from external software, even if it requires using a higher animation framerate in return.
  const INTERPOLATION_CUBIC = 2

  ## Linear interpolation with shortest path rotation.
  const INTERPOLATION_LINEAR_ANGLE = 3

  ## Cubic interpolation with shortest path rotation.
  const INTERPOLATION_CUBIC_ANGLE = 4

  ## Modified Akima interpolation. Like `INTERPOLATION_CUBIC`, this produces a smooth curve through the keys, but it overshoots less and stays flat where three or more adjacent keys have the same value. It uses two keys on each side of the current segment, so it is slightly more expensive than cubic interpolation.
  const INTERPOLATION_MAKIMA = 5

  ## Modified Akima interpolation with shortest path rotation.
  const INTERPOLATION_MAKIMA_ANGLE = 6

  ## Update between keyframes and hold the value.
  const UPDATE_CONTINUOUS = 0

  ## Update at the keyframes.
  const UPDATE_DISCRETE = 1

  ## Same as `UPDATE_CONTINUOUS` but works as a flag to capture the value of the current object and perform interpolation in some methods. See also `AnimationMixer.capture`, `AnimationPlayer.playback_auto_capture`, and `AnimationPlayer.play_with_capture`.
  const UPDATE_CAPTURE = 2

  ## At both ends of the animation, the animation will stop playing.
  const LOOP_NONE = 0

  ## At both ends of the animation, the animation will be repeated without changing the playback direction.
  const LOOP_LINEAR = 1

  ## Repeats playback and reverse playback at both ends of the animation.
  const LOOP_PINGPONG = 2

  ## This flag indicates that the animation proceeds without any looping.
  const LOOPED_FLAG_NONE = 0

  ## This flag indicates that the animation has reached the end of the animation and just after loop processed.
  const LOOPED_FLAG_END = 1

  ## This flag indicates that the animation has reached the start of the animation and just after loop processed.
  const LOOPED_FLAG_START = 2

  ## Finds the nearest time key.
  const FIND_MODE_NEAREST = 0

  ## Finds only the key with approximating the time.
  const FIND_MODE_APPROX = 1

  ## Finds only the key with matching the time.
  const FIND_MODE_EXACT = 2
