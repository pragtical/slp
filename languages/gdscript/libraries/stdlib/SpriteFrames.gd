## Sprite frame library for AnimatedSprite2D and AnimatedSprite3D.
class SpriteFrames extends Resource:

  ## Adds a new `anim` animation to the library.
  func add_animation(anim: StringName) -> void: pass

  ## Adds a frame to the `anim` animation. If `at_position` is `-1`, the frame will be added to the end of the animation. `duration` specifies the relative duration, see `get_frame_duration` for details.
  func add_frame(anim: StringName, texture: Texture2D, duration: float = 1.0, at_position: int = -1) -> void: pass

  ## Removes all frames from the `anim` animation.
  func clear(anim: StringName) -> void: pass

  ## Removes all animations. An empty `default` animation will be created.
  func clear_all() -> void: pass

  ## Duplicates the animation `anim_from` to a new animation named `anim_to`. Fails if `anim_to` already exists, or if `anim_from` does not exist.
  func duplicate_animation(anim_from: StringName, anim_to: StringName) -> void: pass

  ## Returns `true` if `get_animation_loop_mode(anim) == LOOP_LINEAR`. Otherwise, returns `false`.
  func get_animation_loop(anim: StringName) -> bool: pass

  ## Returns the loop mode for the `anim` animation.
  func get_animation_loop_mode(anim: StringName) -> int: pass

  ## Returns an array containing the names associated to each animation. Values are placed in alphabetical order.
  func get_animation_names() -> PackedStringArray: pass

  ## Returns the speed in frames per second for the `anim` animation.
  func get_animation_speed(anim: StringName) -> float: pass

  ## Returns the number of frames for the `anim` animation.
  func get_frame_count(anim: StringName) -> int: pass

  ## Returns a relative duration of the frame `idx` in the `anim` animation (defaults to `1.0`). For example, a frame with a duration of `2.0` is displayed twice as long as a frame with a duration of `1.0`. You can calculate the absolute duration (in seconds) of a frame using the following formula:
  func get_frame_duration(anim: StringName, idx: int) -> float: pass

  ## Returns the texture of the frame `idx` in the `anim` animation.
  func get_frame_texture(anim: StringName, idx: int) -> Texture2D: pass

  ## Returns `true` if the `anim` animation exists.
  func has_animation(anim: StringName) -> bool: pass

  ## Removes the `anim` animation.
  func remove_animation(anim: StringName) -> void: pass

  ## Removes the `anim` animation's frame `idx`.
  func remove_frame(anim: StringName, idx: int) -> void: pass

  ## Changes the `anim` animation's name to `newname`.
  func rename_animation(anim: StringName, newname: StringName) -> void: pass

  ## If `loop` is `false` equivalent to `set_animation_loop_mode(LOOP_NONE)`.
  func set_animation_loop(anim: StringName, loop: bool) -> void: pass

  ## Sets the `loop_mode` for the `anim` animation.
  func set_animation_loop_mode(anim: StringName, loop_mode: int) -> void: pass

  ## Sets the speed for the `anim` animation in frames per second.
  func set_animation_speed(anim: StringName, fps: float) -> void: pass

  ## Sets the `texture` and the `duration` of the frame `idx` in the `anim` animation. `duration` specifies the relative duration, see `get_frame_duration` for details.
  func set_frame(anim: StringName, idx: int, texture: Texture2D, duration: float = 1.0) -> void: pass

  ## The animation plays once and stops when it reaches the end, or the start if played in reverse.
  const LOOP_NONE = 0

  ## The animation restarts from the beginning when it reaches the end, or from the end if played in reverse, repeating continuously.
  const LOOP_LINEAR = 1

  ## The animation alternates direction each time it reaches the end or start, playing forward and then in reverse repeatedly.
  const LOOP_PINGPONG = 2
