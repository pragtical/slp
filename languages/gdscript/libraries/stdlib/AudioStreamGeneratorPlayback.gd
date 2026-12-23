## Plays back audio generated using `AudioStreamGenerator`.
class AudioStreamGeneratorPlayback extends AudioStreamPlaybackResampled:

  ## Returns `true` if a buffer of the size `amount` can be pushed to the audio sample data buffer without overflowing it, `false` otherwise.
  func can_push_buffer(amount: int) -> bool: pass

  ## Clears the audio sample data buffer.
  func clear_buffer() -> void: pass

  ## Returns the number of frames that can be pushed to the audio sample data buffer without overflowing it. If the result is `0`, the buffer is full.
  func get_frames_available() -> int: pass

  ## Returns the number of times the playback skipped due to a buffer underrun in the audio sample data. This value is reset at the start of the playback.
  func get_skips() -> int: pass

  ## Pushes several audio data frames to the buffer. This is usually more efficient than `push_frame` in C# and compiled languages via GDExtension, but `push_buffer` may be less efficient in GDScript.
  func push_buffer(frames: PackedVector2Array) -> bool: pass

  ## Pushes a single audio data frame to the buffer. This is usually less efficient than `push_buffer` in C# and compiled languages via GDExtension, but `push_frame` may be more efficient in GDScript.
  func push_frame(frame: Vector2) -> bool: pass
