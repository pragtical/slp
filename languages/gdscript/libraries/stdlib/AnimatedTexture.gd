## Proxy texture for simple frame-based animations.
class AnimatedTexture extends Texture2D:

  ## Returns the given `frame`'s duration, in seconds.
  func get_frame_duration(frame: int) -> float: pass

  ## Returns the given frame's `Texture2D`.
  func get_frame_texture(frame: int) -> Texture2D: pass

  ## Sets the duration of any given `frame`. The final duration is affected by the `speed_scale`. If set to `0`, the frame is skipped during playback.
  func set_frame_duration(frame: int, duration: float) -> void: pass

  ## Assigns a `Texture2D` to the given frame. Frame IDs start at 0, so the first frame has ID 0, and the last frame of the animation has ID `frames` - 1.
  func set_frame_texture(frame: int, texture: Texture2D) -> void: pass

  ## Sets the currently visible frame of the texture. Setting this frame while playing resets the current frame time, so the newly selected frame plays for its whole configured frame duration.
  var current_frame: int

  ## Number of frames to use in the animation. While you can create the frames independently with `set_frame_texture`, you need to set this value for the animation to take new frames into account. The maximum number of frames is `MAX_FRAMES`.
  var frames: int

  ## If `true`, the animation will only play once and will not loop back to the first frame after reaching the end. Note that reaching the end will not set `pause` to `true`.
  var one_shot: bool

  ## If `true`, the animation will pause where it currently is (i.e. at `current_frame`). The animation will continue from where it was paused when changing this property to `false`.
  var pause: bool

  ## Overrides `Resource.resource_local_to_scene` on `AnimatedTexture`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## The animation speed is multiplied by this value. If set to a negative value, the animation is played in reverse.
  var speed_scale: float

  ## The maximum number of frames supported by `AnimatedTexture`. If you need more frames in your animation, use `AnimationPlayer` or `AnimatedSprite2D`.
  const MAX_FRAMES = 256
