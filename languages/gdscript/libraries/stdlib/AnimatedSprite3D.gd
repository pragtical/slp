## 2D sprite node in 3D world, that can use multiple 2D textures for animation.
class AnimatedSprite3D extends SpriteBase3D:

  ## Returns the actual playing speed of current animation or `0` if not playing. This speed is the `speed_scale` property multiplied by `custom_speed` argument specified when calling the `play` method.
  func get_playing_speed() -> float: pass

  ## Returns `true` if an animation is currently playing (even if `speed_scale` and/or `custom_speed` are `0`).
  func is_playing() -> bool: pass

  ## Pauses the currently playing animation. The `frame` and `frame_progress` will be kept and calling `play` or `play_backwards` without arguments will resume the animation from the current playback position.
  func pause() -> void: pass

  ## Plays the animation with key `name`. If `custom_speed` is negative and `from_end` is `true`, the animation will play backwards (which is equivalent to calling `play_backwards`).
  func play(name: StringName = &"", custom_speed: float = 1.0, from_end: bool = false) -> void: pass

  ## Plays the animation with key `name` in reverse.
  func play_backwards(name: StringName = &"") -> void: pass

  ## Sets `frame` and `frame_progress` to the given values. Unlike setting `frame`, this method does not reset the `frame_progress` to `0.0` implicitly.
  func set_frame_and_progress(frame: int, progress: float) -> void: pass

  ## Stops the currently playing animation. The animation position is reset to `0` and the `custom_speed` is reset to `1.0`. See also `pause`.
  func stop() -> void: pass

  ## Emitted when `animation` changes.
  signal animation_changed()

  ## Emitted when the animation reaches the end, or the start if it is played in reverse. When the animation finishes, it pauses the playback.
  signal animation_finished()

  ## Emitted when the animation loops.
  signal animation_looped()

  ## Emitted when `frame` changes.
  signal frame_changed()

  ## Emitted when `sprite_frames` changes.
  signal sprite_frames_changed()

  ## The current animation from the `sprite_frames` resource. If this value is changed, the `frame` counter and the `frame_progress` are reset.
  var animation: StringName

  ## The key of the animation to play when the scene loads.
  var autoplay: String

  ## The displayed animation frame's index. Setting this property also resets `frame_progress`. If this is not desired, use `set_frame_and_progress`.
  var frame: int

  ## The progress value between `0.0` and `1.0` until the current frame transitions to the next frame. If the animation is playing backwards, the value transitions from `1.0` to `0.0`.
  var frame_progress: float

  ## The speed scaling ratio. For example, if this value is `1`, then the animation plays at normal speed. If it's `0.5`, then it plays at half speed. If it's `2`, then it plays at double speed.
  var speed_scale: float

  ## The `SpriteFrames` resource containing the animation(s). Allows you the option to load, edit, clear, make unique and save the states of the `SpriteFrames` resource.
  var sprite_frames: SpriteFrames
