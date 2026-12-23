## Exposes audio samples from an audio bus in real-time, such that it can be accessed as data.
class AudioEffectCapture extends AudioEffect:

  ## Returns `true` if at least `frames` samples are available to read in the internal ring buffer.
  func can_get_buffer(frames: int) -> bool: pass

  ## Clears the internal ring buffer.
  func clear_buffer() -> void: pass

  ## Gets the next `frames` samples from the internal ring buffer.
  func get_buffer(frames: int) -> PackedVector2Array: pass

  ## Returns the total size of the internal ring buffer in number of samples.
  func get_buffer_length_frames() -> int: pass

  ## Returns the number of samples discarded from the audio bus due to full buffer.
  func get_discarded_frames() -> int: pass

  ## Returns the number of samples available to read using `get_buffer`.
  func get_frames_available() -> int: pass

  ## Returns the number of samples inserted from the audio bus.
  func get_pushed_frames() -> int: pass

  ## Length of the internal ring buffer, in seconds. Higher values keep data around for longer, but require more memory. Value can range from 0.01 to 10.
  var buffer_length: float
